# Available Package Names

The name "killit" is already taken on npm. Here are some alternative options:

## Suggested Names (check availability before using)

### Simple & Direct
- `killport-zero` (zero dependencies)
- `port-kill-ts` (TypeScript port killer)
- `zap-port` (catchy, fast)
- `nuke-port` (powerful)
- `axe-port` (cutting edge)

### Scoped Package (Always Available)
- `@yourusername/killit` (use your npm username)
- `@yourusername/killport`
- `@yourusername/port-kill`

### Creative Names
- `port-reaper` (cool name)
- `port-terminator` (strong name)
- `port-zapper`
- `xport` (short, X marks the spot)
- `freeport` (free up ports)
- `portfree` (make ports free)

## How to Choose

### Option 1: Use Scoped Package (RECOMMENDED)
This is always available and uses your npm username:
```bash
# In package.json, change name to:
"name": "@yourusername/killit"

# Publish with:
npm publish --access public
```

Users will use it as:
```bash
npx @yourusername/killit 3000
```

### Option 2: Choose Different Name
Check availability first:
```bash
npm search "port-reaper"
npm search "zap-port"
```

Then update `name` in package.json.

## Current Package Names Taken
- ✗ killit
- ✗ kill-port
- ✗ killport
- ✗ port-killer
- ✗ port-kill

## Instructions

1. Pick a name from the list above
2. Check if it's available:
   ```bash
   npm search "your-chosen-name"
   ```
3. If nothing shows up or no exact match → it's available!
4. Update `package.json`:
   ```json
   {
     "name": "your-chosen-name"
   }
   ```
5. Follow PUBLISH.md instructions
