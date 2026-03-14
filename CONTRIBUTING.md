# Contributing to NoPixel-3.0-Dump

This is an archived dump of NoPixel 3.0 FiveM resources. While this repository is primarily for reference and learning, contributions that improve code quality, documentation, or organization are welcome.

## Code Quality Standards

### Lua Style Guide

- **Indentation**: 4 spaces for Lua files
- **Line endings**: LF (Unix-style)
- **Naming conventions**:
  - Variables: `camelCase` or `snake_case` (stay consistent within each resource)
  - Constants: `UPPER_CASE`
  - Functions: `CamelCase` or `snake_case`

### Linting

Before submitting changes, run:

```bash
luacheck . --config .luacheckrc
```

Install luacheck: `luarocks install luacheck`

## Project Structure

Each resource folder should contain:
- `fxmanifest.lua` - FiveM resource manifest
- `client/` - Client-side scripts (optional)
- `server/` - Server-side scripts (optional)
- `shared/` - Shared code (optional)
- `html/` or `nui/` - UI files (optional)
- `README.md` - Documentation for the resource (recommended)

## Submitting Changes

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature-name`
3. Make your changes
4. Test thoroughly (if applicable)
5. Commit with clear messages: `git commit -m "feat: add XYZ"`
6. Push to your fork: `git push origin feature/your-feature-name`
7. Open a Pull Request

## Commit Message Format

Use conventional commits:

- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `style:` - Code style changes (formatting, etc.)
- `refactor:` - Code refactoring
- `test:` - Adding or updating tests
- `chore:` - Maintenance tasks

Example: `feat: add vehicle speed limiter to np-vehicles`

## What to Contribute

**Welcome contributions:**
- Bug fixes
- Code quality improvements
- Documentation
- Performance optimizations
- Better organization/structure

**Not accepting:**
- New features (this is an archive)
- Breaking changes to existing functionality
- Removal of original code without good reason

## Questions?

Feel free to open an issue for discussion.

## Legal Notice

This is a leaked/dumped resource collection. Ensure you have the right to modify and share any changes you make. The original NoPixel code is their intellectual property.
