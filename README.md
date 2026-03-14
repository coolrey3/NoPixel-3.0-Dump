# NoPixel 3.0 Dump

> **Archive Notice**: This is a dump/leak of NoPixel 3.0 FiveM server resources, circa February 2021. This repository is for **educational and reference purposes only**.

[![CI](https://github.com/YOUR_USERNAME/NoPixel-3.0-Dump/actions/workflows/ci.yml/badge.svg)](https://github.com/YOUR_USERNAME/NoPixel-3.0-Dump/actions/workflows/ci.yml)

## ⚠️ Legal Disclaimer

This code was leaked/dumped without authorization. NoPixel retains all intellectual property rights to their original code. **Use at your own risk.** Do not use this for commercial purposes or claim it as your own work.

**Communication for legal matters**: `Sydres#9887`

---

## 📋 What is This?

NoPixel is a popular Grand Theft Auto V roleplay server built on the FiveM framework. This repository contains a snapshot of their 3.0 version resources from early 2021.

**Contains:**
- 180+ FiveM resources
- Custom gameplay systems (jobs, heists, housing, vehicles)
- UI/UX components
- Server infrastructure code
- Custom map assets and interiors

## 🗂️ Project Structure

```
NoPixel-3.0-Dump/
├── np-*                # NoPixel core resources
├── assets_*            # Game assets (vehicles, peds, weapons, maps)
├── gabz_*              # Custom map interiors
├── police/             # Law enforcement systems
├── chat/               # Chat system
├── PolyZone/           # Zone system (third-party)
└── [other resources]   # Various utilities and systems
```

See [ARCHITECTURE.md](ARCHITECTURE.md) for detailed system overview.

## 🚀 Quick Start

### Prerequisites

- **FiveM Server** (recommended: latest)
- **MySQL/MariaDB** database
- **txAdmin** (optional, for easier server management)

### Installation

⚠️ **Warning**: This is an incomplete dump. Not all resources may work out-of-the-box.

1. Clone this repository
2. Copy resources to your FiveM server's `resources/` folder
3. Configure your `server.cfg` to load desired resources
4. Set up database (structure not included in dump)
5. Configure resource-specific settings

**Note**: You'll likely need to:
- Create database tables (schemas not included)
- Configure resource dependencies
- Add missing assets
- Fix broken references

## 📚 Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md) - System architecture overview
- [CONTRIBUTING.md](CONTRIBUTING.md) - How to contribute
- Individual resources may have their own README files

## 🛠️ Development

### Linting

Install luacheck:
```bash
luarocks install luacheck
```

Run linter:
```bash
luacheck . --config .luacheckrc
```

### CI/CD

GitHub Actions workflows automatically:
- Lint Lua code
- Validate FiveM manifests
- Check resource structure

## 📊 Resource Overview

| Category | Resources |
|----------|-----------|
| Core Systems | np-base, np-spawn, np-cid, np-lib |
| Jobs & Economy | np-jobs, np-financials, np-business |
| Law Enforcement | police, np-mdt, np-evidence, np-dispatch |
| Emergency Services | np-ems, np-healthcare |
| Criminal Activities | np-heists, np-jewelrob, np-chopshop |
| Vehicles | np-vehicles, np-bennys, np-tuner |
| Housing | np-housing, np-apartments, np-furniture |
| Communication | np-phone, np-radio, chat, np-voice |
| UI/UX | np-ui, np-menu, np-hud, np-interact |

**Total Resources**: 180+

## 🤝 Contributing

This is an archive, but quality improvements are welcome:
- Bug fixes
- Documentation
- Code organization
- Performance optimizations

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## 📜 License

**No explicit license provided.** Original code is property of NoPixel/Koil. Use responsibly and at your own risk.

## 🔗 Related

- [FiveM Documentation](https://docs.fivem.net/)
- [FiveM Forums](https://forum.cfx.re/)
- [NoPixel Wiki](https://nopixel.fandom.com/) (community-maintained)

## ⚙️ Tech Stack

- **Language**: Lua 5.3
- **Framework**: FiveM/CitizenFX
- **Database**: MySQL
- **UI**: HTML/CSS/JavaScript (NUI)

## 🐛 Known Issues

- Incomplete database schemas
- Missing dependencies for some resources
- Some resources may be work-in-progress
- Last updated: February 2021 (outdated by modern FiveM standards)

## 📬 Contact

For legal matters: `Sydres#9887`

---

**Star this repository if you found it useful for learning!** ⭐
