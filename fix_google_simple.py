path = r'C:\Users\ARNEL C. CRISOSTOMO\Desktop\Projects-VSC\nico-project\icons.js'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

old_google = '''    google:
      '<path d="M8 3a5 5 0 0 0-5 5v2a5 5 0 0 0 5 5h1a5 5 0 0 0 5-5V8a5 5 0 0 0-2-4zM11 8H5"/>','''
new_google = '''    google:
      '<path d="M8 3A5 5 0 0 0 3 8A5 5 0 0 0 8 13M11 8H5"/>','''

if old_google not in content:
    print('NOT FOUND: google')
else:
    content = content.replace(old_google, new_google, 1)
    print('Fixed: google')

with open(path, 'w', encoding='utf-8') as f:
    f.write(content)
print('Done')
