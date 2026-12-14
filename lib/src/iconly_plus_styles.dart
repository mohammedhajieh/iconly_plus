import 'package:flutter/widgets.dart';

import 'iconly_bold.dart';
import 'iconly_broken.dart';
import 'iconly_light.dart';

/// Convenience access to each signature style.
/// Prefer the existing static constants for const widgets.
abstract final class IconlyPlus {
  /// Light outline icons.
  static IconlyLightStyle light() => const IconlyLightStyle._();

  /// Bold filled icons.
  static IconlyBoldStyle bold() => const IconlyBoldStyle._();

  /// Broken outline icons.
  static IconlyBrokenStyle broken() => const IconlyBrokenStyle._();
}

/// Typed light icon accessors.
final class IconlyLightStyle {
  const IconlyLightStyle._();

  /// The activity icon.
  IconData get activity => IconlyLight.activity;

  /// The add user icon.
  IconData get addUser => IconlyLight.addUser;

  /// The arrow down icon.
  IconData get arrowDown => IconlyLight.arrowDown;

  /// The arrow down2 icon.
  IconData get arrowDown2 => IconlyLight.arrowDown2;

  /// The arrow down3 icon.
  IconData get arrowDown3 => IconlyLight.arrowDown3;

  /// The arrow down circle icon.
  IconData get arrowDownCircle => IconlyLight.arrowDownCircle;

  /// The arrow down square icon.
  IconData get arrowDownSquare => IconlyLight.arrowDownSquare;

  /// The arrow left icon.
  IconData get arrowLeft => IconlyLight.arrowLeft;

  /// The arrow left2 icon.
  IconData get arrowLeft2 => IconlyLight.arrowLeft2;

  /// The arrow left3 icon.
  IconData get arrowLeft3 => IconlyLight.arrowLeft3;

  /// The arrow left circle icon.
  IconData get arrowLeftCircle => IconlyLight.arrowLeftCircle;

  /// The arrow left square icon.
  IconData get arrowLeftSquare => IconlyLight.arrowLeftSquare;

  /// The arrow right icon.
  IconData get arrowRight => IconlyLight.arrowRight;

  /// The arrow right2 icon.
  IconData get arrowRight2 => IconlyLight.arrowRight2;

  /// The arrow right3 icon.
  IconData get arrowRight3 => IconlyLight.arrowRight3;

  /// The arrow right circle icon.
  IconData get arrowRightCircle => IconlyLight.arrowRightCircle;

  /// The arrow right square icon.
  IconData get arrowRightSquare => IconlyLight.arrowRightSquare;

  /// The arrow up icon.
  IconData get arrowUp => IconlyLight.arrowUp;

  /// The arrow up2 icon.
  IconData get arrowUp2 => IconlyLight.arrowUp2;

  /// The arrow up3 icon.
  IconData get arrowUp3 => IconlyLight.arrowUp3;

  /// The arrow up circle icon.
  IconData get arrowUpCircle => IconlyLight.arrowUpCircle;

  /// The arrow up square icon.
  IconData get arrowUpSquare => IconlyLight.arrowUpSquare;

  /// The bag icon.
  IconData get bag => IconlyLight.bag;

  /// The bag2 icon.
  IconData get bag2 => IconlyLight.bag2;

  /// The bookmark icon.
  IconData get bookmark => IconlyLight.bookmark;

  /// The buy icon.
  IconData get buy => IconlyLight.buy;

  /// The calendar icon.
  IconData get calendar => IconlyLight.calendar;

  /// The call icon.
  IconData get call => IconlyLight.call;

  /// The call missed icon.
  IconData get callMissed => IconlyLight.callMissed;

  /// The call silent icon.
  IconData get callSilent => IconlyLight.callSilent;

  /// The calling icon.
  IconData get calling => IconlyLight.calling;

  /// The camera icon.
  IconData get camera => IconlyLight.camera;

  /// The category icon.
  IconData get category => IconlyLight.category;

  /// The chart icon.
  IconData get chart => IconlyLight.chart;

  /// The chat icon.
  IconData get chat => IconlyLight.chat;

  /// The close square icon.
  IconData get closeSquare => IconlyLight.closeSquare;

  /// The danger icon.
  IconData get danger => IconlyLight.danger;

  /// The delete icon.
  IconData get delete => IconlyLight.delete;

  /// The discount icon.
  IconData get discount => IconlyLight.discount;

  /// The discovery icon.
  IconData get discovery => IconlyLight.discovery;

  /// The document icon.
  IconData get document => IconlyLight.document;

  /// The download icon.
  IconData get download => IconlyLight.download;

  /// The edit icon.
  IconData get edit => IconlyLight.edit;

  /// The edit square icon.
  IconData get editSquare => IconlyLight.editSquare;

  /// The filter icon.
  IconData get filter => IconlyLight.filter;

  /// The filter2 icon.
  IconData get filter2 => IconlyLight.filter2;

  /// The folder icon.
  IconData get folder => IconlyLight.folder;

  /// The game icon.
  IconData get game => IconlyLight.game;

  /// The graph icon.
  IconData get graph => IconlyLight.graph;

  /// The heart icon.
  IconData get heart => IconlyLight.heart;

  /// The hide icon.
  IconData get hide => IconlyLight.hide;

  /// The home icon.
  IconData get home => IconlyLight.home;

  /// The image icon.
  IconData get image => IconlyLight.image;

  /// The image2 icon.
  IconData get image2 => IconlyLight.image2;

  /// The info circle icon.
  IconData get infoCircle => IconlyLight.infoCircle;

  /// The info square icon.
  IconData get infoSquare => IconlyLight.infoSquare;

  /// The location icon.
  IconData get location => IconlyLight.location;

  /// The lock icon.
  IconData get lock => IconlyLight.lock;

  /// The login icon.
  IconData get login => IconlyLight.login;

  /// The logout icon.
  IconData get logout => IconlyLight.logout;

  /// The message icon.
  IconData get message => IconlyLight.message;

  /// The more circle icon.
  IconData get moreCircle => IconlyLight.moreCircle;

  /// The more square icon.
  IconData get moreSquare => IconlyLight.moreSquare;

  /// The notification icon.
  IconData get notification => IconlyLight.notification;

  /// The paper icon.
  IconData get paper => IconlyLight.paper;

  /// The paper download icon.
  IconData get paperDownload => IconlyLight.paperDownload;

  /// The paper fail icon.
  IconData get paperFail => IconlyLight.paperFail;

  /// The paper negative icon.
  IconData get paperNegative => IconlyLight.paperNegative;

  /// The paper plus icon.
  IconData get paperPlus => IconlyLight.paperPlus;

  /// The paper upload icon.
  IconData get paperUpload => IconlyLight.paperUpload;

  /// The password icon.
  IconData get password => IconlyLight.password;

  /// The play icon.
  IconData get play => IconlyLight.play;

  /// The plus icon.
  IconData get plus => IconlyLight.plus;

  /// The profile icon.
  IconData get profile => IconlyLight.profile;

  /// The scan icon.
  IconData get scan => IconlyLight.scan;

  /// The search icon.
  IconData get search => IconlyLight.search;

  /// The send icon.
  IconData get send => IconlyLight.send;

  /// The setting icon.
  IconData get setting => IconlyLight.setting;

  /// The shield done icon.
  IconData get shieldDone => IconlyLight.shieldDone;

  /// The shield fail icon.
  IconData get shieldFail => IconlyLight.shieldFail;

  /// The show icon.
  IconData get show => IconlyLight.show;

  /// The star icon.
  IconData get star => IconlyLight.star;

  /// The swap icon.
  IconData get swap => IconlyLight.swap;

  /// The tick square icon.
  IconData get tickSquare => IconlyLight.tickSquare;

  /// The ticket icon.
  IconData get ticket => IconlyLight.ticket;

  /// The ticket star icon.
  IconData get ticketStar => IconlyLight.ticketStar;

  /// The time circle icon.
  IconData get timeCircle => IconlyLight.timeCircle;

  /// The time square icon.
  IconData get timeSquare => IconlyLight.timeSquare;

  /// The unlock icon.
  IconData get unlock => IconlyLight.unlock;

  /// The upload icon.
  IconData get upload => IconlyLight.upload;

  /// The user icon.
  IconData get user => IconlyLight.user;

  /// The user1 icon.
  IconData get user1 => IconlyLight.user1;

  /// The video icon.
  IconData get video => IconlyLight.video;

  /// The voice icon.
  IconData get voice => IconlyLight.voice;

  /// The voice2 icon.
  IconData get voice2 => IconlyLight.voice2;

  /// The volume down icon.
  IconData get volumeDown => IconlyLight.volumeDown;

  /// The volume off icon.
  IconData get volumeOff => IconlyLight.volumeOff;

  /// The volume up icon.
  IconData get volumeUp => IconlyLight.volumeUp;

  /// The wallet icon.
  IconData get wallet => IconlyLight.wallet;

  /// The work icon.
  IconData get work => IconlyLight.work;

  /// The menu icon.
  IconData get menu => IconlyLight.menu;

  /// The close icon.
  IconData get close => IconlyLight.close;

  /// The minus icon.
  IconData get minus => IconlyLight.minus;

  /// The check icon.
  IconData get check => IconlyLight.check;

  /// The refresh icon.
  IconData get refresh => IconlyLight.refresh;

  /// The copy icon.
  IconData get copy => IconlyLight.copy;

  /// The share icon.
  IconData get share => IconlyLight.share;

  /// The link icon.
  IconData get link => IconlyLight.link;

  /// The language icon.
  IconData get language => IconlyLight.language;

  /// The more vertical icon.
  IconData get moreVertical => IconlyLight.moreVertical;

  /// The wifi icon.
  IconData get wifi => IconlyLight.wifi;

  /// The wifi off icon.
  IconData get wifiOff => IconlyLight.wifiOff;

  /// The bluetooth icon.
  IconData get bluetooth => IconlyLight.bluetooth;

  /// The qr code icon.
  IconData get qrCode => IconlyLight.qrCode;

  /// The fingerprint icon.
  IconData get fingerprint => IconlyLight.fingerprint;

  /// The mobile icon.
  IconData get mobile => IconlyLight.mobile;

  /// The laptop icon.
  IconData get laptop => IconlyLight.laptop;

  /// The battery icon.
  IconData get battery => IconlyLight.battery;

  /// The cloud icon.
  IconData get cloud => IconlyLight.cloud;

  /// The code icon.
  IconData get code => IconlyLight.code;

  /// The credit card icon.
  IconData get creditCard => IconlyLight.creditCard;

  /// The cash icon.
  IconData get cash => IconlyLight.cash;

  /// The delivery icon.
  IconData get delivery => IconlyLight.delivery;

  /// The package icon.
  IconData get package => IconlyLight.package;

  /// The store icon.
  IconData get store => IconlyLight.store;

  /// The receipt icon.
  IconData get receipt => IconlyLight.receipt;

  /// The gift icon.
  IconData get gift => IconlyLight.gift;

  /// The barcode icon.
  IconData get barcode => IconlyLight.barcode;

  /// The cart add icon.
  IconData get cartAdd => IconlyLight.cartAdd;

  /// The coins icon.
  IconData get coins => IconlyLight.coins;

  /// The map icon.
  IconData get map => IconlyLight.map;

  /// The navigation icon.
  IconData get navigation => IconlyLight.navigation;

  /// The gps icon.
  IconData get gps => IconlyLight.gps;

  /// The car icon.
  IconData get car => IconlyLight.car;

  /// The airplane icon.
  IconData get airplane => IconlyLight.airplane;

  /// The bus icon.
  IconData get bus => IconlyLight.bus;

  /// The bicycle icon.
  IconData get bicycle => IconlyLight.bicycle;

  /// The fuel icon.
  IconData get fuel => IconlyLight.fuel;

  /// The route icon.
  IconData get route => IconlyLight.route;

  /// The compass icon.
  IconData get compass => IconlyLight.compass;

  /// The sun icon.
  IconData get sun => IconlyLight.sun;

  /// The moon icon.
  IconData get moon => IconlyLight.moon;

  /// The support icon.
  IconData get support => IconlyLight.support;

  /// The robot icon.
  IconData get robot => IconlyLight.robot;

  /// The ai icon.
  IconData get ai => IconlyLight.ai;

  /// The trophy icon.
  IconData get trophy => IconlyLight.trophy;

  /// The medal icon.
  IconData get medal => IconlyLight.medal;

  /// The ball icon.
  IconData get ball => IconlyLight.ball;

  /// The building icon.
  IconData get building => IconlyLight.building;

  /// The users icon.
  IconData get users => IconlyLight.users;

  /// The instagram icon.
  IconData get instagram => IconlyLight.instagram;

  /// The facebook icon.
  IconData get facebook => IconlyLight.facebook;

  /// The x icon.
  IconData get x => IconlyLight.x;

  /// The snapchat icon.
  IconData get snapchat => IconlyLight.snapchat;

  /// The youtube icon.
  IconData get youtube => IconlyLight.youtube;

  /// The tiktok icon.
  IconData get tiktok => IconlyLight.tiktok;

  /// The whatsapp icon.
  IconData get whatsapp => IconlyLight.whatsapp;

  /// The telegram icon.
  IconData get telegram => IconlyLight.telegram;

  /// The linkedin icon.
  IconData get linkedin => IconlyLight.linkedin;

  /// The discord icon.
  IconData get discord => IconlyLight.discord;

  /// The face recognition icon.
  IconData get faceId => IconlyLight.faceId;
}

/// Typed bold icon accessors.
final class IconlyBoldStyle {
  const IconlyBoldStyle._();

  /// The activity icon.
  IconData get activity => IconlyBold.activity;

  /// The add user icon.
  IconData get addUser => IconlyBold.addUser;

  /// The arrow down icon.
  IconData get arrowDown => IconlyBold.arrowDown;

  /// The arrow down2 icon.
  IconData get arrowDown2 => IconlyBold.arrowDown2;

  /// The arrow down3 icon.
  IconData get arrowDown3 => IconlyBold.arrowDown3;

  /// The arrow down circle icon.
  IconData get arrowDownCircle => IconlyBold.arrowDownCircle;

  /// The arrow down square icon.
  IconData get arrowDownSquare => IconlyBold.arrowDownSquare;

  /// The arrow left icon.
  IconData get arrowLeft => IconlyBold.arrowLeft;

  /// The arrow left2 icon.
  IconData get arrowLeft2 => IconlyBold.arrowLeft2;

  /// The arrow left3 icon.
  IconData get arrowLeft3 => IconlyBold.arrowLeft3;

  /// The arrow left circle icon.
  IconData get arrowLeftCircle => IconlyBold.arrowLeftCircle;

  /// The arrow left square icon.
  IconData get arrowLeftSquare => IconlyBold.arrowLeftSquare;

  /// The arrow right icon.
  IconData get arrowRight => IconlyBold.arrowRight;

  /// The arrow right2 icon.
  IconData get arrowRight2 => IconlyBold.arrowRight2;

  /// The arrow right3 icon.
  IconData get arrowRight3 => IconlyBold.arrowRight3;

  /// The arrow right circle icon.
  IconData get arrowRightCircle => IconlyBold.arrowRightCircle;

  /// The arrow right square icon.
  IconData get arrowRightSquare => IconlyBold.arrowRightSquare;

  /// The arrow up icon.
  IconData get arrowUp => IconlyBold.arrowUp;

  /// The arrow up2 icon.
  IconData get arrowUp2 => IconlyBold.arrowUp2;

  /// The arrow up3 icon.
  IconData get arrowUp3 => IconlyBold.arrowUp3;

  /// The arrow up circle icon.
  IconData get arrowUpCircle => IconlyBold.arrowUpCircle;

  /// The arrow up square icon.
  IconData get arrowUpSquare => IconlyBold.arrowUpSquare;

  /// The bag icon.
  IconData get bag => IconlyBold.bag;

  /// The bag2 icon.
  IconData get bag2 => IconlyBold.bag2;

  /// The bookmark icon.
  IconData get bookmark => IconlyBold.bookmark;

  /// The buy icon.
  IconData get buy => IconlyBold.buy;

  /// The calendar icon.
  IconData get calendar => IconlyBold.calendar;

  /// The call icon.
  IconData get call => IconlyBold.call;

  /// The call missed icon.
  IconData get callMissed => IconlyBold.callMissed;

  /// The call silent icon.
  IconData get callSilent => IconlyBold.callSilent;

  /// The calling icon.
  IconData get calling => IconlyBold.calling;

  /// The camera icon.
  IconData get camera => IconlyBold.camera;

  /// The category icon.
  IconData get category => IconlyBold.category;

  /// The chart icon.
  IconData get chart => IconlyBold.chart;

  /// The chat icon.
  IconData get chat => IconlyBold.chat;

  /// The close square icon.
  IconData get closeSquare => IconlyBold.closeSquare;

  /// The danger icon.
  IconData get danger => IconlyBold.danger;

  /// The delete icon.
  IconData get delete => IconlyBold.delete;

  /// The discount icon.
  IconData get discount => IconlyBold.discount;

  /// The discovery icon.
  IconData get discovery => IconlyBold.discovery;

  /// The document icon.
  IconData get document => IconlyBold.document;

  /// The download icon.
  IconData get download => IconlyBold.download;

  /// The edit icon.
  IconData get edit => IconlyBold.edit;

  /// The edit square icon.
  IconData get editSquare => IconlyBold.editSquare;

  /// The filter icon.
  IconData get filter => IconlyBold.filter;

  /// The filter2 icon.
  IconData get filter2 => IconlyBold.filter2;

  /// The folder icon.
  IconData get folder => IconlyBold.folder;

  /// The game icon.
  IconData get game => IconlyBold.game;

  /// The graph icon.
  IconData get graph => IconlyBold.graph;

  /// The heart icon.
  IconData get heart => IconlyBold.heart;

  /// The hide icon.
  IconData get hide => IconlyBold.hide;

  /// The home icon.
  IconData get home => IconlyBold.home;

  /// The image icon.
  IconData get image => IconlyBold.image;

  /// The image2 icon.
  IconData get image2 => IconlyBold.image2;

  /// The info circle icon.
  IconData get infoCircle => IconlyBold.infoCircle;

  /// The info square icon.
  IconData get infoSquare => IconlyBold.infoSquare;

  /// The location icon.
  IconData get location => IconlyBold.location;

  /// The lock icon.
  IconData get lock => IconlyBold.lock;

  /// The login icon.
  IconData get login => IconlyBold.login;

  /// The logout icon.
  IconData get logout => IconlyBold.logout;

  /// The message icon.
  IconData get message => IconlyBold.message;

  /// The more circle icon.
  IconData get moreCircle => IconlyBold.moreCircle;

  /// The more square icon.
  IconData get moreSquare => IconlyBold.moreSquare;

  /// The notification icon.
  IconData get notification => IconlyBold.notification;

  /// The paper icon.
  IconData get paper => IconlyBold.paper;

  /// The paper download icon.
  IconData get paperDownload => IconlyBold.paperDownload;

  /// The paper fail icon.
  IconData get paperFail => IconlyBold.paperFail;

  /// The paper negative icon.
  IconData get paperNegative => IconlyBold.paperNegative;

  /// The paper plus icon.
  IconData get paperPlus => IconlyBold.paperPlus;

  /// The paper upload icon.
  IconData get paperUpload => IconlyBold.paperUpload;

  /// The password icon.
  IconData get password => IconlyBold.password;

  /// The play icon.
  IconData get play => IconlyBold.play;

  /// The plus icon.
  IconData get plus => IconlyBold.plus;

  /// The profile icon.
  IconData get profile => IconlyBold.profile;

  /// The scan icon.
  IconData get scan => IconlyBold.scan;

  /// The search icon.
  IconData get search => IconlyBold.search;

  /// The send icon.
  IconData get send => IconlyBold.send;

  /// The setting icon.
  IconData get setting => IconlyBold.setting;

  /// The shield done icon.
  IconData get shieldDone => IconlyBold.shieldDone;

  /// The shield fail icon.
  IconData get shieldFail => IconlyBold.shieldFail;

  /// The show icon.
  IconData get show => IconlyBold.show;

  /// The star icon.
  IconData get star => IconlyBold.star;

  /// The swap icon.
  IconData get swap => IconlyBold.swap;

  /// The tick square icon.
  IconData get tickSquare => IconlyBold.tickSquare;

  /// The ticket icon.
  IconData get ticket => IconlyBold.ticket;

  /// The ticket star icon.
  IconData get ticketStar => IconlyBold.ticketStar;

  /// The time circle icon.
  IconData get timeCircle => IconlyBold.timeCircle;

  /// The time square icon.
  IconData get timeSquare => IconlyBold.timeSquare;

  /// The unlock icon.
  IconData get unlock => IconlyBold.unlock;

  /// The upload icon.
  IconData get upload => IconlyBold.upload;

  /// The user2 icon.
  IconData get user2 => IconlyBold.user2;

  /// The user3 icon.
  IconData get user3 => IconlyBold.user3;

  /// The video icon.
  IconData get video => IconlyBold.video;

  /// The voice icon.
  IconData get voice => IconlyBold.voice;

  /// The voice2 icon.
  IconData get voice2 => IconlyBold.voice2;

  /// The volume down icon.
  IconData get volumeDown => IconlyBold.volumeDown;

  /// The volume off icon.
  IconData get volumeOff => IconlyBold.volumeOff;

  /// The volume up icon.
  IconData get volumeUp => IconlyBold.volumeUp;

  /// The wallet icon.
  IconData get wallet => IconlyBold.wallet;

  /// The work icon.
  IconData get work => IconlyBold.work;

  /// The menu icon.
  IconData get menu => IconlyBold.menu;

  /// The close icon.
  IconData get close => IconlyBold.close;

  /// The minus icon.
  IconData get minus => IconlyBold.minus;

  /// The check icon.
  IconData get check => IconlyBold.check;

  /// The refresh icon.
  IconData get refresh => IconlyBold.refresh;

  /// The copy icon.
  IconData get copy => IconlyBold.copy;

  /// The share icon.
  IconData get share => IconlyBold.share;

  /// The link icon.
  IconData get link => IconlyBold.link;

  /// The language icon.
  IconData get language => IconlyBold.language;

  /// The more vertical icon.
  IconData get moreVertical => IconlyBold.moreVertical;

  /// The wifi icon.
  IconData get wifi => IconlyBold.wifi;

  /// The wifi off icon.
  IconData get wifiOff => IconlyBold.wifiOff;

  /// The bluetooth icon.
  IconData get bluetooth => IconlyBold.bluetooth;

  /// The qr code icon.
  IconData get qrCode => IconlyBold.qrCode;

  /// The fingerprint icon.
  IconData get fingerprint => IconlyBold.fingerprint;

  /// The mobile icon.
  IconData get mobile => IconlyBold.mobile;

  /// The laptop icon.
  IconData get laptop => IconlyBold.laptop;

  /// The battery icon.
  IconData get battery => IconlyBold.battery;

  /// The cloud icon.
  IconData get cloud => IconlyBold.cloud;

  /// The code icon.
  IconData get code => IconlyBold.code;

  /// The credit card icon.
  IconData get creditCard => IconlyBold.creditCard;

  /// The cash icon.
  IconData get cash => IconlyBold.cash;

  /// The delivery icon.
  IconData get delivery => IconlyBold.delivery;

  /// The package icon.
  IconData get package => IconlyBold.package;

  /// The store icon.
  IconData get store => IconlyBold.store;

  /// The receipt icon.
  IconData get receipt => IconlyBold.receipt;

  /// The gift icon.
  IconData get gift => IconlyBold.gift;

  /// The barcode icon.
  IconData get barcode => IconlyBold.barcode;

  /// The cart add icon.
  IconData get cartAdd => IconlyBold.cartAdd;

  /// The coins icon.
  IconData get coins => IconlyBold.coins;

  /// The map icon.
  IconData get map => IconlyBold.map;

  /// The navigation icon.
  IconData get navigation => IconlyBold.navigation;

  /// The gps icon.
  IconData get gps => IconlyBold.gps;

  /// The car icon.
  IconData get car => IconlyBold.car;

  /// The airplane icon.
  IconData get airplane => IconlyBold.airplane;

  /// The bus icon.
  IconData get bus => IconlyBold.bus;

  /// The bicycle icon.
  IconData get bicycle => IconlyBold.bicycle;

  /// The fuel icon.
  IconData get fuel => IconlyBold.fuel;

  /// The route icon.
  IconData get route => IconlyBold.route;

  /// The compass icon.
  IconData get compass => IconlyBold.compass;

  /// The sun icon.
  IconData get sun => IconlyBold.sun;

  /// The moon icon.
  IconData get moon => IconlyBold.moon;

  /// The support icon.
  IconData get support => IconlyBold.support;

  /// The robot icon.
  IconData get robot => IconlyBold.robot;

  /// The ai icon.
  IconData get ai => IconlyBold.ai;

  /// The trophy icon.
  IconData get trophy => IconlyBold.trophy;

  /// The medal icon.
  IconData get medal => IconlyBold.medal;

  /// The ball icon.
  IconData get ball => IconlyBold.ball;

  /// The building icon.
  IconData get building => IconlyBold.building;

  /// The users icon.
  IconData get users => IconlyBold.users;

  /// The instagram icon.
  IconData get instagram => IconlyBold.instagram;

  /// The facebook icon.
  IconData get facebook => IconlyBold.facebook;

  /// The x icon.
  IconData get x => IconlyBold.x;

  /// The snapchat icon.
  IconData get snapchat => IconlyBold.snapchat;

  /// The youtube icon.
  IconData get youtube => IconlyBold.youtube;

  /// The tiktok icon.
  IconData get tiktok => IconlyBold.tiktok;

  /// The whatsapp icon.
  IconData get whatsapp => IconlyBold.whatsapp;

  /// The telegram icon.
  IconData get telegram => IconlyBold.telegram;

  /// The linkedin icon.
  IconData get linkedin => IconlyBold.linkedin;

  /// The discord icon.
  IconData get discord => IconlyBold.discord;

  /// The face recognition icon.
  IconData get faceId => IconlyBold.faceId;
}

/// Typed broken icon accessors.
final class IconlyBrokenStyle {
  const IconlyBrokenStyle._();

  /// The activity icon.
  IconData get activity => IconlyBroken.activity;

  /// The add user icon.
  IconData get addUser => IconlyBroken.addUser;

  /// The arrow down icon.
  IconData get arrowDown => IconlyBroken.arrowDown;

  /// The arrow down2 icon.
  IconData get arrowDown2 => IconlyBroken.arrowDown2;

  /// The arrow down3 icon.
  IconData get arrowDown3 => IconlyBroken.arrowDown3;

  /// The arrow down circle icon.
  IconData get arrowDownCircle => IconlyBroken.arrowDownCircle;

  /// The arrow down square icon.
  IconData get arrowDownSquare => IconlyBroken.arrowDownSquare;

  /// The arrow left icon.
  IconData get arrowLeft => IconlyBroken.arrowLeft;

  /// The arrow left2 icon.
  IconData get arrowLeft2 => IconlyBroken.arrowLeft2;

  /// The arrow left3 icon.
  IconData get arrowLeft3 => IconlyBroken.arrowLeft3;

  /// The arrow left circle icon.
  IconData get arrowLeftCircle => IconlyBroken.arrowLeftCircle;

  /// The arrow left square icon.
  IconData get arrowLeftSquare => IconlyBroken.arrowLeftSquare;

  /// The arrow right icon.
  IconData get arrowRight => IconlyBroken.arrowRight;

  /// The arrow right2 icon.
  IconData get arrowRight2 => IconlyBroken.arrowRight2;

  /// The arrow right3 icon.
  IconData get arrowRight3 => IconlyBroken.arrowRight3;

  /// The arrow right circle icon.
  IconData get arrowRightCircle => IconlyBroken.arrowRightCircle;

  /// The arrow right square icon.
  IconData get arrowRightSquare => IconlyBroken.arrowRightSquare;

  /// The arrow up icon.
  IconData get arrowUp => IconlyBroken.arrowUp;

  /// The arrow up2 icon.
  IconData get arrowUp2 => IconlyBroken.arrowUp2;

  /// The arrow up3 icon.
  IconData get arrowUp3 => IconlyBroken.arrowUp3;

  /// The arrow up circle icon.
  IconData get arrowUpCircle => IconlyBroken.arrowUpCircle;

  /// The arrow up square icon.
  IconData get arrowUpSquare => IconlyBroken.arrowUpSquare;

  /// The bag icon.
  IconData get bag => IconlyBroken.bag;

  /// The bag2 icon.
  IconData get bag2 => IconlyBroken.bag2;

  /// The bookmark icon.
  IconData get bookmark => IconlyBroken.bookmark;

  /// The buy icon.
  IconData get buy => IconlyBroken.buy;

  /// The calendar icon.
  IconData get calendar => IconlyBroken.calendar;

  /// The call icon.
  IconData get call => IconlyBroken.call;

  /// The call missed icon.
  IconData get callMissed => IconlyBroken.callMissed;

  /// The call silent icon.
  IconData get callSilent => IconlyBroken.callSilent;

  /// The calling icon.
  IconData get calling => IconlyBroken.calling;

  /// The camera icon.
  IconData get camera => IconlyBroken.camera;

  /// The category icon.
  IconData get category => IconlyBroken.category;

  /// The chart icon.
  IconData get chart => IconlyBroken.chart;

  /// The chat icon.
  IconData get chat => IconlyBroken.chat;

  /// The close square icon.
  IconData get closeSquare => IconlyBroken.closeSquare;

  /// The danger icon.
  IconData get danger => IconlyBroken.danger;

  /// The delete icon.
  IconData get delete => IconlyBroken.delete;

  /// The discount icon.
  IconData get discount => IconlyBroken.discount;

  /// The discovery icon.
  IconData get discovery => IconlyBroken.discovery;

  /// The document icon.
  IconData get document => IconlyBroken.document;

  /// The download icon.
  IconData get download => IconlyBroken.download;

  /// The edit icon.
  IconData get edit => IconlyBroken.edit;

  /// The edit square icon.
  IconData get editSquare => IconlyBroken.editSquare;

  /// The filter icon.
  IconData get filter => IconlyBroken.filter;

  /// The filter2 icon.
  IconData get filter2 => IconlyBroken.filter2;

  /// The folder icon.
  IconData get folder => IconlyBroken.folder;

  /// The game icon.
  IconData get game => IconlyBroken.game;

  /// The graph icon.
  IconData get graph => IconlyBroken.graph;

  /// The heart icon.
  IconData get heart => IconlyBroken.heart;

  /// The hide icon.
  IconData get hide => IconlyBroken.hide;

  /// The home icon.
  IconData get home => IconlyBroken.home;

  /// The image icon.
  IconData get image => IconlyBroken.image;

  /// The image2 icon.
  IconData get image2 => IconlyBroken.image2;

  /// The info circle icon.
  IconData get infoCircle => IconlyBroken.infoCircle;

  /// The info square icon.
  IconData get infoSquare => IconlyBroken.infoSquare;

  /// The location icon.
  IconData get location => IconlyBroken.location;

  /// The lock icon.
  IconData get lock => IconlyBroken.lock;

  /// The login icon.
  IconData get login => IconlyBroken.login;

  /// The logout icon.
  IconData get logout => IconlyBroken.logout;

  /// The message icon.
  IconData get message => IconlyBroken.message;

  /// The more circle icon.
  IconData get moreCircle => IconlyBroken.moreCircle;

  /// The more square icon.
  IconData get moreSquare => IconlyBroken.moreSquare;

  /// The notification icon.
  IconData get notification => IconlyBroken.notification;

  /// The paper icon.
  IconData get paper => IconlyBroken.paper;

  /// The paper download icon.
  IconData get paperDownload => IconlyBroken.paperDownload;

  /// The paper fail icon.
  IconData get paperFail => IconlyBroken.paperFail;

  /// The paper negative icon.
  IconData get paperNegative => IconlyBroken.paperNegative;

  /// The paper plus icon.
  IconData get paperPlus => IconlyBroken.paperPlus;

  /// The paper upload icon.
  IconData get paperUpload => IconlyBroken.paperUpload;

  /// The password icon.
  IconData get password => IconlyBroken.password;

  /// The play icon.
  IconData get play => IconlyBroken.play;

  /// The plus icon.
  IconData get plus => IconlyBroken.plus;

  /// The profile icon.
  IconData get profile => IconlyBroken.profile;

  /// The scan icon.
  IconData get scan => IconlyBroken.scan;

  /// The search icon.
  IconData get search => IconlyBroken.search;

  /// The send icon.
  IconData get send => IconlyBroken.send;

  /// The setting icon.
  IconData get setting => IconlyBroken.setting;

  /// The shield done icon.
  IconData get shieldDone => IconlyBroken.shieldDone;

  /// The shield fail icon.
  IconData get shieldFail => IconlyBroken.shieldFail;

  /// The show icon.
  IconData get show => IconlyBroken.show;

  /// The star icon.
  IconData get star => IconlyBroken.star;

  /// The swap icon.
  IconData get swap => IconlyBroken.swap;

  /// The tick square icon.
  IconData get tickSquare => IconlyBroken.tickSquare;

  /// The ticket icon.
  IconData get ticket => IconlyBroken.ticket;

  /// The ticket star icon.
  IconData get ticketStar => IconlyBroken.ticketStar;

  /// The time circle icon.
  IconData get timeCircle => IconlyBroken.timeCircle;

  /// The times quare icon.
  IconData get timesQuare => IconlyBroken.timesQuare;

  /// The unlock icon.
  IconData get unlock => IconlyBroken.unlock;

  /// The upload icon.
  IconData get upload => IconlyBroken.upload;

  /// The user2 icon.
  IconData get user2 => IconlyBroken.user2;

  /// The user3 icon.
  IconData get user3 => IconlyBroken.user3;

  /// The video icon.
  IconData get video => IconlyBroken.video;

  /// The voice icon.
  IconData get voice => IconlyBroken.voice;

  /// The voice2 icon.
  IconData get voice2 => IconlyBroken.voice2;

  /// The volume down icon.
  IconData get volumeDown => IconlyBroken.volumeDown;

  /// The volume off icon.
  IconData get volumeOff => IconlyBroken.volumeOff;

  /// The volume up icon.
  IconData get volumeUp => IconlyBroken.volumeUp;

  /// The wallet icon.
  IconData get wallet => IconlyBroken.wallet;

  /// The work icon.
  IconData get work => IconlyBroken.work;

  /// The menu icon.
  IconData get menu => IconlyBroken.menu;

  /// The close icon.
  IconData get close => IconlyBroken.close;

  /// The minus icon.
  IconData get minus => IconlyBroken.minus;

  /// The check icon.
  IconData get check => IconlyBroken.check;

  /// The refresh icon.
  IconData get refresh => IconlyBroken.refresh;

  /// The copy icon.
  IconData get copy => IconlyBroken.copy;

  /// The share icon.
  IconData get share => IconlyBroken.share;

  /// The link icon.
  IconData get link => IconlyBroken.link;

  /// The language icon.
  IconData get language => IconlyBroken.language;

  /// The more vertical icon.
  IconData get moreVertical => IconlyBroken.moreVertical;

  /// The wifi icon.
  IconData get wifi => IconlyBroken.wifi;

  /// The wifi off icon.
  IconData get wifiOff => IconlyBroken.wifiOff;

  /// The bluetooth icon.
  IconData get bluetooth => IconlyBroken.bluetooth;

  /// The qr code icon.
  IconData get qrCode => IconlyBroken.qrCode;

  /// The fingerprint icon.
  IconData get fingerprint => IconlyBroken.fingerprint;

  /// The mobile icon.
  IconData get mobile => IconlyBroken.mobile;

  /// The laptop icon.
  IconData get laptop => IconlyBroken.laptop;

  /// The battery icon.
  IconData get battery => IconlyBroken.battery;

  /// The cloud icon.
  IconData get cloud => IconlyBroken.cloud;

  /// The code icon.
  IconData get code => IconlyBroken.code;

  /// The credit card icon.
  IconData get creditCard => IconlyBroken.creditCard;

  /// The cash icon.
  IconData get cash => IconlyBroken.cash;

  /// The delivery icon.
  IconData get delivery => IconlyBroken.delivery;

  /// The package icon.
  IconData get package => IconlyBroken.package;

  /// The store icon.
  IconData get store => IconlyBroken.store;

  /// The receipt icon.
  IconData get receipt => IconlyBroken.receipt;

  /// The gift icon.
  IconData get gift => IconlyBroken.gift;

  /// The barcode icon.
  IconData get barcode => IconlyBroken.barcode;

  /// The cart add icon.
  IconData get cartAdd => IconlyBroken.cartAdd;

  /// The coins icon.
  IconData get coins => IconlyBroken.coins;

  /// The map icon.
  IconData get map => IconlyBroken.map;

  /// The navigation icon.
  IconData get navigation => IconlyBroken.navigation;

  /// The gps icon.
  IconData get gps => IconlyBroken.gps;

  /// The car icon.
  IconData get car => IconlyBroken.car;

  /// The airplane icon.
  IconData get airplane => IconlyBroken.airplane;

  /// The bus icon.
  IconData get bus => IconlyBroken.bus;

  /// The bicycle icon.
  IconData get bicycle => IconlyBroken.bicycle;

  /// The fuel icon.
  IconData get fuel => IconlyBroken.fuel;

  /// The route icon.
  IconData get route => IconlyBroken.route;

  /// The compass icon.
  IconData get compass => IconlyBroken.compass;

  /// The sun icon.
  IconData get sun => IconlyBroken.sun;

  /// The moon icon.
  IconData get moon => IconlyBroken.moon;

  /// The support icon.
  IconData get support => IconlyBroken.support;

  /// The robot icon.
  IconData get robot => IconlyBroken.robot;

  /// The ai icon.
  IconData get ai => IconlyBroken.ai;

  /// The trophy icon.
  IconData get trophy => IconlyBroken.trophy;

  /// The medal icon.
  IconData get medal => IconlyBroken.medal;

  /// The ball icon.
  IconData get ball => IconlyBroken.ball;

  /// The building icon.
  IconData get building => IconlyBroken.building;

  /// The users icon.
  IconData get users => IconlyBroken.users;

  /// The instagram icon.
  IconData get instagram => IconlyBroken.instagram;

  /// The facebook icon.
  IconData get facebook => IconlyBroken.facebook;

  /// The x icon.
  IconData get x => IconlyBroken.x;

  /// The snapchat icon.
  IconData get snapchat => IconlyBroken.snapchat;

  /// The youtube icon.
  IconData get youtube => IconlyBroken.youtube;

  /// The tiktok icon.
  IconData get tiktok => IconlyBroken.tiktok;

  /// The whatsapp icon.
  IconData get whatsapp => IconlyBroken.whatsapp;

  /// The telegram icon.
  IconData get telegram => IconlyBroken.telegram;

  /// The linkedin icon.
  IconData get linkedin => IconlyBroken.linkedin;

  /// The discord icon.
  IconData get discord => IconlyBroken.discord;

  /// The face recognition icon.
  IconData get faceId => IconlyBroken.faceId;
}
