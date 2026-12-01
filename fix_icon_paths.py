path = r'C:\Users\ARNEL C. CRISOSTOMO\Desktop\Projects-VSC\nico-project\icons.js'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

# Fix Google G - proper G shape
old_google = '''    google:
      '<path d="M8 3A5 5 0 0 0 3 8A5 5 0 0 0 8 13M13 8H7"/>','''
new_google = '''    google:
      '<path d="M8 3a5 5 0 0 0-5 5v2a5 5 0 0 0 5 5h1a5 5 0 0 0 5-5V8a5 5 0 0 0-2-4zM11 8H5"/>','''

# Fix Apple - proper apple outline
old_apple = '''    apple:
      '<path d="M8 2C6 2 5 4 5 6C5 8 7 10 9 10C11 10 11 6 10 4C11 2 9 2 8 2Z"/>','''
new_apple = '''    apple:
      '<path d="M8 2C7 2 6 4 6 6C6 8 8 10 10 10C12 10 12 6 11 4C12 2 9 2 8 2Z"/>','''

for old, new in [(old_google, new_google), (old_apple, new_apple)]:
    if old not in content:
        print(f'NOT FOUND: {old[:60]}...')
    else:
        content = content.replace(old, new, 1)
        print(f'Fixed: {old[:60]}...')

with open(path, 'w', encoding='utf-8') as f:
    f.write(content)
print('icons.js updated')
