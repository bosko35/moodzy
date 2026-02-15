import os

def fix_files(directory):
    replacements = {
        'EdgeInsetsGeometry.symmetric': 'EdgeInsets.symmetric',
        'EdgeInsetsGeometry.only': 'EdgeInsets.only',
        'EdgeInsetsGeometry.all': 'EdgeInsets.all',
        'EdgeInsetsGeometry.fromLTRB': 'EdgeInsets.fromLTRB',
        'EdgeInsetsGeometry.zero': 'EdgeInsets.zero',
        'AlignmentGeometry.bottomCenter': 'Alignment.bottomCenter',
        'AlignmentGeometry.center': 'Alignment.center',
        'AlignmentGeometry.centerLeft': 'Alignment.centerLeft',
        'AlignmentGeometry.centerRight': 'Alignment.centerRight',
        'AlignmentGeometry.topCenter': 'Alignment.topCenter',
        'AlignmentGeometry.topLeft': 'Alignment.topLeft',
        'AlignmentGeometry.topRight': 'Alignment.topRight',
        'AlignmentGeometry.bottomLeft': 'Alignment.bottomLeft',
        'AlignmentGeometry.bottomRight': 'Alignment.bottomRight',
    }
    
    count = 0
    for root, dirs, files in os.walk(directory):
        for file in files:
            if file.endswith(".dart"):
                path = os.path.join(root, file)
                try:
                    with open(path, 'r', encoding='utf-8') as f:
                        content = f.read()
                    
                    new_content = content
                    modified = False
                    for old, new in replacements.items():
                        if old in new_content:
                            new_content = new_content.replace(old, new)
                            modified = True
                    
                    if modified:
                        print(f"Fixing {path}")
                        with open(path, 'w', encoding='utf-8') as f:
                            f.write(new_content)
                        count += 1
                except Exception as e:
                    print(f"Error processing {path}: {e}")

    print(f"Finished fixing Geometry types in {count} files.")

fix_files('cine_reel/lib')
