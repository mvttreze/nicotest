path = r'C:\Users\ARNEL C. CRISOSTOMO\Desktop\Projects-VSC\nico-project\index.html'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

# Replace password toggle button - inline SVG eye icon, no data-icon
old_pw = '''                <button
                    id="authPasswordToggle"
                    class="auth-password-toggle"
                    type="button"
                    aria-label="Show password"
                    aria-pressed="false"
                    title="Show password"
                    data-icon="eye"
                ></button>'''
new_pw = '''                <button
                    id="authPasswordToggle"
                    class="auth-password-toggle"
                    type="button"
                    aria-label="Show password"
                    aria-pressed="false"
                    title="Show password"
                >
                    <svg class="provider-mark" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M1.5 8s2.4-4 6.5-4 6.5 4 6.5 4-2.4 4-6.5 4-6.5-4-6.5-4z"/><circle cx="8" cy="8" r="1.8"/></svg>
                </button>'''

# Replace Google button - inline SVG G icon, no data-icon
old_google = '''        <button class="auth-provider-btn" id="authGoogleBtn" type="button">
            <span class="provider-mark google" data-icon="google"></span>
            Continue with Google
        </button>'''
new_google = '''        <button class="auth-provider-btn" id="authGoogleBtn" type="button">
            <svg class="provider-mark google" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 2A6 6 0 0 0 2 8A6 6 0 0 0 14 8M12 8H6"/></svg>
            Continue with Google
        </button>'''

# Replace Apple button - inline SVG apple icon, no data-icon
old_apple = '''        <button class="auth-provider-btn" id="authAppleBtn" type="button">
            <span class="provider-mark apple" data-icon="apple"></span>
            Continue with Apple
        </button>'''
new_apple = '''        <button class="auth-provider-btn" id="authAppleBtn" type="button">
            <svg class="provider-mark apple" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 2C7 2 6 4 6 6C6 8 8 10 10 10C12 10 12 6 11 4C12 2 9 2 8 2Z"/></svg>
            Continue with Apple
        </button>'''

changed = False
for old, new in [(old_pw, new_pw), (old_google, new_google), (old_apple, new_apple)]:
    if old not in content:
        print(f'NOT FOUND: {old[:60]}...')
    else:
        content = content.replace(old, new, 1)
        changed = True
        print(f'Replaced: {old[:60]}...')

if changed:
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print('index.html updated - all auth buttons now use inline SVGs')
else:
    print('No changes made')
