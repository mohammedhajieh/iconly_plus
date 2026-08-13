import os
import re

# Find all dart files
dart_files = []
for root, _, files in os.walk('.'):
    if '.dart_tool' in root or 'build' in root:
        continue
    for f in files:
        if f.endswith('.dart'):
            dart_files.append(os.path.join(root, f))

# First pass: find all snake_case icon constants
icon_names = set()
icon_decl_pattern = re.compile(r'static const IconData ([a-z0-9_]+) =')
for file in dart_files:
    with open(file, 'r', encoding='utf-8') as f:
        content = f.read()
        matches = icon_decl_pattern.findall(content)
        for match in matches:
            if '_' in match:
                icon_names.add(match)

# Also check for usage in example/ or other files just in case it was already renamed in lib but not in example
usage_pattern = re.compile(r'Iconly(?:Bold|Light|Broken)\.([a-z0-9_]+)')
for file in dart_files:
    with open(file, 'r', encoding='utf-8') as f:
        content = f.read()
        matches = usage_pattern.findall(content)
        for match in matches:
            if '_' in match:
                icon_names.add(match)

def to_camel_case(snake_str):
    components = snake_str.split('_')
    return components[0] + ''.join(x.title() for x in components[1:])

print(f"Found {len(icon_names)} icons to rename:")
for name in sorted(icon_names):
    print(f"  {name} -> {to_camel_case(name)}")

# Second pass: replace in all dart files
for file in dart_files:
    with open(file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    new_content = content
    for name in icon_names:
        camel_name = to_camel_case(name)
        # Use regex with word boundaries
        new_content = re.sub(r'\b' + name + r'\b', camel_name, new_content)
    
    if new_content != content:
        with open(file, 'w', encoding='utf-8') as f:
            f.write(new_content)
        print(f"Updated {file}")

