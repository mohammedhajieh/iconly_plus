// Rebuild the extension from the original fonts; Node.js, no npm packages.
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs';
import {execFileSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
const root=fileURLToPath(new URL('../../',import.meta.url));
const base='c4847f7dba8603a8ea4c00b8db0bed8ef9164967';
function buildExtension(original, designs, style){
 const pi=Math.PI, TAU=2*pi, dist=(a,b)=>Math.hypot(a[0]-b[0],a[1]-b[1]), lerp=(a,b,t)=>[a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t];
 const area=p=>p.reduce((s,a,i)=>{let b=p[(i+1)%p.length];return s+a[0]*b[1]-b[0]*a[1]},0)/2;
 const orient=(p,sign)=>area(p)*sign<0?p.slice().reverse():p;
 const clean=(p,closed=false)=>{let a=[];for(let q of p)if(!a.length||dist(a[a.length-1],q)>0.00001)a.push(q);if(closed&&a.length>1&&dist(a[0],a.at(-1))<0.00001)a.pop();return a};
 function parse(s){
  let kind="";if("+!*".includes(s[0])){kind=s[0];s=s.slice(1)}
  let t=s.match(/[A-Z]|-?\d+(?:\.\d+)?/g),p=[],closed=false,i=0;
  const num=()=>{let n=Number(t[i++]);if(!Number.isFinite(n))throw Error("bad path "+s);return n},pt=()=>[num(),num()];
  while(i<t.length){let k=t[i++];if(k==="M"||k==="L"){p.push(pt())}
   else if(k==="Q"){let a=p.at(-1),b=pt(),c=pt(),n=Math.max(4,Math.ceil((dist(a,b)+dist(b,c))/1.15));for(let j=1;j<=n;j++){let u=j/n;p.push(lerp(lerp(a,b,u),lerp(b,c,u),u))}}
   else if(k==="C"){let a=p.at(-1),b=pt(),c=pt(),d=pt(),n=Math.max(6,Math.ceil((dist(a,b)+dist(b,c)+dist(c,d))/1.15));for(let j=1;j<=n;j++){let u=j/n;p.push(lerp(lerp(lerp(a,b,u),lerp(b,c,u),u),lerp(lerp(b,c,u),lerp(c,d,u),u),u))}}
   else if(k==="O"){let [x,y]=pt(),[rx,ry]=pt();for(let j=0;j<36;j++){let a=TAU*j/36;p.push([x+rx*Math.cos(a),y+ry*Math.sin(a)])}closed=true}
   else if(k==="R"){let [x,y]=pt(),[w,h]=pt(),r=num();for(let [cx,cy,a] of [[x+w-r,y+r,-pi/2],[x+w-r,y+h-r,0],[x+r,y+h-r,pi/2],[x+r,y+r,pi]])for(let j=0;j<=7;j++){let u=a+j*pi/14;p.push([cx+r*Math.cos(u),cy+r*Math.sin(u)])}closed=true}
   else if(k==="Z")closed=true;else throw Error("unknown command "+k+" "+s)
  }
  return {kind,p:clean(p,closed),closed};
 }
 function stroke(p,closed,w,sign){
  p=clean(p,closed);if(p.length<2)return [];
  const r=w/2,n=p.length,unit=(a,b)=>{let l=dist(a,b);return [(b[0]-a[0])/l,(b[1]-a[1])/l]};
  function side(s){
   let out=[];
   for(let i=0;i<n;i++){
    let a=p[i],prev=i>0?unit(p[i-1],a):closed?unit(p[n-1],a):unit(a,p[1]),next=i<n-1?unit(a,p[i+1]):closed?unit(a,p[0]):prev;
    let n1=[-prev[1]*s,prev[0]*s],n2=[-next[1]*s,next[0]*s],cross=prev[0]*next[1]-prev[1]*next[0],dot=n1[0]*n2[0]+n1[1]*n2[1];
    if(cross*s< -0.001){let a1=Math.atan2(n1[1],n1[0]),a2=Math.atan2(n2[1],n2[0]),delta=a2-a1;while(delta>pi)delta-=TAU;while(delta< -pi)delta+=TAU;let steps=Math.max(2,Math.ceil(Math.abs(delta)/(pi/10)));for(let j=0;j<=steps;j++){let q=a1+delta*j/steps;out.push([a[0]+r*Math.cos(q),a[1]+r*Math.sin(q)])}}
    else if(dot< -0.90){out.push([a[0]+r*n1[0],a[1]+r*n1[1]],[a[0]+r*n2[0],a[1]+r*n2[1]])}
    else{let scale=Math.min(r/(1+dot),r*2.2);out.push([a[0]+scale*(n1[0]+n2[0]),a[1]+scale*(n1[1]+n2[1])])}
   }return out
  }
  let l=side(1),rr=side(-1);
  if(closed){let outer=area(p)>0?rr:l,inner=area(p)>0?l:rr;return [orient(clean(outer,true),sign),orient(clean(inner,true),-sign)]}
  function cap(center,start){let out=[];for(let i=1;i<10;i++){let a=start-i*pi/10;out.push([center[0]+r*Math.cos(a),center[1]+r*Math.sin(a)])}return out}
  let end=unit(p[n-2],p[n-1]),start=unit(p[0],p[1]);let poly=l.concat(cap(p[n-1],Math.atan2(end[0],-end[1])),rr.reverse(),cap(p[0],Math.atan2(-start[0],start[1])));
  return [orient(clean(poly,true),sign)]
 }
 function splitPath(p,closed){
  let q=closed?p.concat([p[0]]):p,acc=[0];for(let i=1;i<q.length;i++)acc.push(acc.at(-1)+dist(q[i-1],q[i]));let len=acc.at(-1);
  let gap=Math.min(3.8,len*0.24),mid=len*(closed?0.61:0.64),a=mid-gap/2,b=mid+gap/2;
  function at(t){let i=1;while(i<acc.length-1&&acc[i]<t)i++;return lerp(q[i-1],q[i],(t-acc[i-1])/(acc[i]-acc[i-1]))}
  let left=[q[0]],right=[at(b)];for(let i=1;i<q.length;i++){if(acc[i]<a)left.push(q[i]);if(acc[i]>b)right.push(q[i])}left.push(at(a));
  return closed?[clean(right.concat(left))]:[clean(left),clean(right)]
 }
 function contours(paths){
  let parsed=paths.map(parse),result=[],target=-1,best=0;
  if(style==="Broken")for(let i=0;i<parsed.length;i++){let {p,closed,kind}=parsed[i];if(kind==="*")continue;let len=p.reduce((a,b,j)=>j?a+dist(p[j-1],b):a,0)+(closed?dist(p[0],p.at(-1)):0);if(len>best&&len>=7){best=len;target=i}}
  for(let i=0;i<parsed.length;i++){
   let {p,closed,kind}=parsed[i];
   if(kind==="*"||(style==="Bold"&&closed&&(kind==="+"||kind==="!"))){result.push(orient(p,kind==="!"?-1:1));continue}
   let width=style==="Bold"?(kind==="!"?1.55:2.5):1.55, sign=style==="Bold"&&kind==="!"?-1:1;
   if(i===target){for(let piece of splitPath(p,closed))result.push(...stroke(piece,false,width,sign))}
   else result.push(...stroke(p,closed,width,sign));
  }
  return result.filter(p=>p.length>=3&&Math.abs(area(p))>0.0001)
 }
 function glyph(polys){
  let cs=polys.map(p=>clean(p.map(([x,y])=>[Math.round(x*42.6666667),Math.round(960-y*42.6666667)]),true)).filter(p=>p.length>=3);
  let ps=cs.flat(),xs=ps.map(p=>p[0]),ys=ps.map(p=>p[1]),b=[Math.min(...xs),Math.min(...ys),Math.max(...xs),Math.max(...ys)];
  if(!ps.length||b[0]<-100||b[2]>1124||b[1]<-160||b[3]>1024)throw Error("glyph out of bounds "+b);
  // Encode TrueType short-vector, same-coordinate and repeat flags losslessly.
  let flags=[],xb=[],yb=[],px=0,py=0;
  function delta(v,bytes,shortBit,sameBit){
   if(v===0)return sameBit;
   if(Math.abs(v)<=255){bytes.push(Math.abs(v));return shortBit|(v>0?sameBit:0)}
   bytes.push((v>>8)&255,v&255);return 0
  }
  for(let i=0;i<ps.length;i++){
   let [x,y]=ps[i];let f=1|(i===0?0x40:0);
   f|=delta(x-px,xb,0x02,0x10);f|=delta(y-py,yb,0x04,0x20);
   flags.push(f);px=x;py=y
  }
  let packed=[];for(let i=0;i<flags.length;){let j=i+1;while(j<flags.length&&flags[j]===flags[i]&&j-i<256)j++;if(j-i>2)packed.push(flags[i]|0x08,j-i-1);else for(let k=i;k<j;k++)packed.push(flags[k]);i=j}
  let off=12+2*cs.length,len=off+packed.length+xb.length+yb.length,buf=new Uint8Array((len+1)&~1),d=new DataView(buf.buffer);
  d.setInt16(0,cs.length);b.forEach((v,i)=>d.setInt16(2+2*i,v));let end=-1;cs.forEach((p,i)=>{end+=p.length;d.setUint16(10+2*i,end)});
  buf.set(packed,off);buf.set(xb,off+packed.length);buf.set(yb,off+packed.length+xb.length);
  return {buf,b,points:ps.length,contours:cs.length}
 }
 const d=new DataView(original.buffer,original.byteOffset,original.byteLength),tables={};for(let i=0;i<d.getUint16(4);i++){let p=12+16*i,tag=String.fromCharCode(...original.slice(p,p+4)),o=d.getUint32(p+8),l=d.getUint32(p+12);tables[tag]=original.slice(o,o+l)}
 const dv=a=>new DataView(a.buffer,a.byteOffset,a.byteLength),head=dv(tables.head),hhea=dv(tables.hhea),maxp=dv(tables.maxp),loca=dv(tables.loca),cmap=dv(tables.cmap);
 let oldN=maxp.getUint16(4),short=head.getInt16(50)===0,oldLoc=[];for(let i=0;i<=oldN;i++)oldLoc.push(short?loca.getUint16(i*2)*2:loca.getUint32(i*4));
 if(head.getUint16(18)!==1024||hhea.getUint16(34)!==oldN||oldLoc.at(-1)>tables.glyf.length)throw Error("unexpected base font structure");
 let mapping=new Map(),records=[],has12=false;
 for(let i=0;i<cmap.getUint16(2);i++){let p=4+8*i,platform=cmap.getUint16(p),encoding=cmap.getUint16(p+2),off=cmap.getUint32(p+4),fmt=cmap.getUint16(off);records.push({platform,encoding,fmt});if(fmt===12)has12=true;else if(fmt!==4)throw Error("unsupported cmap "+fmt);if(fmt===4){let n=cmap.getUint16(off+6)/2;for(let j=0;j<n;j++){let end=cmap.getUint16(off+14+2*j),start=cmap.getUint16(off+16+2*n+2*j),delta=cmap.getInt16(off+16+4*n+2*j),pos=off+16+6*n+2*j,ro=cmap.getUint16(pos);for(let cp=start;cp<=end&&cp!==65535;cp++){let gid=ro?cmap.getUint16(pos+ro+2*(cp-start)):cp;if(ro&&gid===0)continue;gid=(gid+delta)&65535;if(gid)mapping.set(cp,gid)}}}}
 if(has12)for(let i=0;i<cmap.getUint16(2);i++){let off=cmap.getUint32(8+8*i);if(cmap.getUint16(off)!==12)continue;for(let j=0;j<cmap.getUint32(off+12);j++){let p=off+16+12*j,start=cmap.getUint32(p),end=cmap.getUint32(p+4),gid=cmap.getUint32(p+8);for(let cp=start;cp<=end;cp++){if(cp===65535)continue;let g=gid+cp-start;if(g&&mapping.has(cp)&&mapping.get(cp)!==g)throw Error("old cmap formats disagree "+cp);if(g)mapping.set(cp,g)}}}
 let previous=new Map(mapping),svgs={},glyphs=[],names=Object.keys(designs);
 // The original Light SVG names U+1F405 arrow_up_square; restore the missing Dart alias.
 if(style==='Light'&&!mapping.has(0xe915)&&mapping.has(0x1f405))mapping.set(0xe915,mapping.get(0x1f405));
 for(let [i,name] of names.entries()){let cp=0xe964+i;if(mapping.has(cp))throw Error("existing codepoint "+cp);let polys=contours(designs[name]),g=glyph(polys);glyphs.push(g);mapping.set(cp,oldN+i);svgs[name]=polys.map(p=>"M"+p.map(q=>q.map(x=>Number(x.toFixed(3))).join(" ")).join("L")+"Z").join("")}
 let total=oldLoc.at(-1)+glyphs.reduce((a,g)=>a+g.buf.length,0),newGlyf=new Uint8Array(total);newGlyf.set(tables.glyf.slice(0,oldLoc.at(-1)));let locations=oldLoc.slice(),offset=oldLoc.at(-1);for(let g of glyphs){newGlyf.set(g.buf,offset);offset+=g.buf.length;locations.push(offset)}
 tables.glyf=newGlyf;let long=total>131070||!short,newLoca=new Uint8Array(locations.length*(long?4:2)),ld=dv(newLoca);locations.forEach((v,i)=>long?ld.setUint32(i*4,v):ld.setUint16(i*2,v/2));tables.loca=newLoca;head.setInt16(50,long?1:0);
 let n=oldN+glyphs.length,hmtx=new Uint8Array(4*n);hmtx.set(tables.hmtx);let md=dv(hmtx);glyphs.forEach((g,i)=>{md.setUint16(4*(oldN+i),1024);md.setInt16(4*(oldN+i)+2,g.b[0])});tables.hmtx=hmtx;maxp.setUint16(4,n);maxp.setUint16(6,Math.max(maxp.getUint16(6),...glyphs.map(g=>g.points)));maxp.setUint16(8,Math.max(maxp.getUint16(8),...glyphs.map(g=>g.contours)));hhea.setUint16(34,n);
 for(let i=0;i<4;i++)head.setInt16(36+2*i,(i<2?Math.min:Math.max)(head.getInt16(36+2*i),...glyphs.map(g=>g.b[i])));
 hhea.setInt16(12,Math.min(hhea.getInt16(12),...glyphs.map(g=>g.b[0])));hhea.setInt16(14,Math.min(hhea.getInt16(14),...glyphs.map(g=>1024-g.b[2])));hhea.setInt16(16,Math.max(hhea.getInt16(16),...glyphs.map(g=>g.b[2])));
 function groups(m){let out=[];for(let [cp,g] of [...m].sort((a,b)=>a[0]-b[0])){let z=out.at(-1);if(z&&z[1]+1===cp&&z[2]+cp-z[0]===g)z[1]=cp;else out.push([cp,cp,g])}return out}
 let gs=groups(new Map([...mapping].filter(([cp])=>cp<65535)));gs.push([65535,65535,0]);let sn=gs.length,fmt4=new Uint8Array(16+8*sn),f4=dv(fmt4),p2=2**Math.floor(Math.log2(sn));f4.setUint16(0,4);f4.setUint16(2,fmt4.length);f4.setUint16(6,2*sn);f4.setUint16(8,2*p2);f4.setUint16(10,Math.log2(p2));f4.setUint16(12,2*sn-2*p2);gs.forEach(([s,e,g],i)=>{f4.setUint16(14+2*i,e);f4.setUint16(16+2*sn+2*i,s);f4.setUint16(16+4*sn+2*i,(g-s)&65535)});
 let gs12=groups(mapping),fmt12=new Uint8Array(16+12*gs12.length),f12=dv(fmt12);f12.setUint16(0,12);f12.setUint32(4,fmt12.length);f12.setUint32(12,gs12.length);gs12.forEach((g,i)=>g.forEach((v,j)=>f12.setUint32(16+i*12+j*4,v)));
 let co=4+8*records.length,newCmap=new Uint8Array(co+fmt4.length+(has12?fmt12.length:0)),cd=dv(newCmap);cd.setUint16(2,records.length);records.forEach((r,i)=>{let p=4+8*i;cd.setUint16(p,r.platform);cd.setUint16(p+2,r.encoding);cd.setUint32(p+4,co+(r.fmt===12?fmt4.length:0))});newCmap.set(fmt4,co);if(has12)newCmap.set(fmt12,co+fmt4.length);tables.cmap=newCmap;
 head.setUint32(8,0);const tags=Object.keys(tables).sort(),nt=tags.length,round=x=>(x+3)&~3,checksum=a=>{let s=0;for(let i=0;i<a.length;i+=4)s=(s+(((a[i]||0)<<24)|((a[i+1]||0)<<16)|((a[i+2]||0)<<8)|(a[i+3]||0)))>>>0;return s};let size=12+16*nt+tags.reduce((sum,k)=>sum+round(tables[k].length),0),out=new Uint8Array(size),od=dv(out),pow=2**Math.floor(Math.log2(nt));od.setUint32(0,0x10000);od.setUint16(4,nt);od.setUint16(6,pow*16);od.setUint16(8,Math.log2(pow));od.setUint16(10,nt*16-pow*16);let off=12+16*nt,headOff=0;tags.forEach((k,i)=>{let p=12+16*i,t=tables[k];for(let j=0;j<4;j++)out[p+j]=k.charCodeAt(j);od.setUint32(p+4,checksum(t));od.setUint32(p+8,off);od.setUint32(p+12,t.length);out.set(t,off);if(k==="head")headOff=off;off+=round(t.length)});od.setUint32(headOff+8,(0xb1b0afba-checksum(out))>>>0);
 if(checksum(out)!==0xb1b0afba)throw Error("checksum mismatch");for(let [cp,gid] of previous)if(mapping.get(cp)!==gid)throw Error("old cmap changed");
 return {bytes:out,svgs,stats:{oldGlyphs:oldN,newGlyphs:n,oldMappings:previous.size,newMappings:mapping.size,bytes:out.length,legacyGlyfBytes:oldLoc.at(-1),maxPoints:maxp.getUint16(6),missingLegacy:[...Array(100)].map((_,i)=>0xe900+i).filter(c=>!previous.has(c)).map(c=>c.toString(16))}}
}
function preview(all,names){const esc=s=>s.replace(/&/g,"&amp;").replace(/</g,"&lt;");let w=1100,h=100+Math.ceil(names.length/5)*94,parts=[`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${w} ${h}" width="${w}" height="${h}"><rect width="100%" height="100%" fill="#fff"/><g font-family="system-ui,sans-serif" fill="#182234"><text x="30" y="35" font-size="24" font-weight="700">Iconly Plus — ${names.length} new icons / ${names.length*3} designs</text><text x="30" y="62" font-size="14" fill="#64748b">Light · Bold · Broken | Vector review sheet — draft</text>`];names.forEach((name,i)=>{let x=25+(i%5)*214,y=82+Math.floor(i/5)*94;parts.push(`<g transform="translate(${x} ${y})"><rect width="202" height="84" rx="9" fill="#f5f7fa"/>`);["Light","Bold","Broken"].forEach((s,j)=>{parts.push(`<g transform="translate(${20+j*60} 8) scale(1.55)"><path d="${all[s][name]}" fill="#182234" fill-rule="nonzero"/></g><text x="${38+j*60}" y="59" font-size="9" text-anchor="middle" fill="#64748b">${s}</text>`)});parts.push(`<text x="101" y="76" text-anchor="middle" font-size="12" font-weight="600">${esc(name)}</text></g>`)});parts.push("</g></svg>");return parts.join("\n")}
const designs=JSON.parse(readFileSync(root+'tool/icons/extended_icons.json','utf8'));
const all={};
for(const style of ['Light','Bold','Broken']){const path='fonts/Iconly'+style+'.ttf';const raw=execFileSync('git',['show',base+':'+path],{cwd:root});const r=buildExtension(new Uint8Array(raw),designs,style);writeFileSync(root+path,r.bytes);all[style]=r.svgs;const dir=root+'tool/icons/svg/'+style.toLowerCase()+'/';mkdirSync(dir,{recursive:true});for(const [name,d] of Object.entries(r.svgs))writeFileSync(dir+name+'.svg','<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path fill="currentColor" fill-rule="nonzero" d="'+d+'"/></svg>\n');console.log(style,r.stats);}
writeFileSync(root+'tool/icons/preview.svg',preview(all,Object.keys(designs)));
