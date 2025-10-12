# Publishing to NPM

## Prerequisites

1. **Create an NPM account** (if you don't have one)
   - Go to https://www.npmjs.com/signup
   - Create your account

2. **Login to NPM from CLI**
   ```bash
   npm login
   ```
   Enter your username, password, and email.

## Before Publishing

### 1. Check if package name is available
```bash
npm search killit
```

If "killit" is taken, update the name in `package.json` to something like:
- `@yourusername/killit`
- `killit-cli`
- `port-killit`

### 2. Update repository URLs in package.json
Replace `yourusername` with your actual GitHub username:
```json
"repository": {
  "type": "git",
  "url": "https://github.com/yourusername/killit.git"
},
"bugs": {
  "url": "https://github.com/yourusername/killit/issues"
},
"homepage": "https://github.com/yourusername/killit#readme"
```

### 3. Initialize Git repository (if not already)
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/yourusername/killit.git
git push -u origin main
```

## Publishing Steps

### 1. Build the project
```bash
npm run build
```

### 2. Test locally
```bash
npm link
killit 3000  # Test it works
npm unlink   # Unlink when done testing
```

### 3. Check what will be published
```bash
npm pack --dry-run
```

This shows exactly what files will be included in the package.

### 4. Publish to NPM
```bash
npm publish
```

If using a scoped package (e.g., `@yourusername/killit`):
```bash
npm publish --access public
```

## After Publishing

### Test the published package
```bash
npx killit 3000
```

### Update package
When you make changes:
1. Update version in `package.json` (follow [semver](https://semver.org/))
   ```bash
   npm version patch  # 1.0.0 -> 1.0.1
   npm version minor  # 1.0.0 -> 1.1.0
   npm version major  # 1.0.0 -> 2.0.0
   ```
2. Publish again
   ```bash
   npm publish
   ```

## Troubleshooting

### Name already taken
If "killit" is taken, use a scoped package:
```json
{
  "name": "@yourusername/killit"
}
```

### Permission denied
Make sure you're logged in:
```bash
npm whoami
npm login
```

### Two-factor authentication
If you have 2FA enabled, you'll need to append the OTP code:
```bash
npm publish --otp=123456
```

## Quick Publish Checklist

- [ ] Build passes (`npm run build`)
- [ ] Package name is available or scoped
- [ ] Repository URLs updated
- [ ] README.md is complete
- [ ] LICENSE file exists
- [ ] Logged into npm (`npm whoami`)
- [ ] Version number is correct
- [ ] Run `npm publish`

## Done!

Your package is now live at: `https://www.npmjs.com/package/killit`

Users can install it with:
```bash
npx killit 3000
npm install -g killit
```
