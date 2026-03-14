# NoPixel 3.0 Architecture

This document provides an overview of the NoPixel 3.0 codebase structure and architecture.

## Overview

NoPixel 3.0 is a FiveM (GTA V multiplayer) roleplay server framework consisting of modular resources. Each folder represents a resource that provides specific functionality.

## Core Systems

### Player Management
- **np-base** - Core player data and character system
- **np-spawn** - Spawn selection and management
- **np-cid** - Character ID system
- **np-signin** - Login and authentication

### Inventory & Items
- **np-inventory** - Main inventory system
- **np-items** (likely integrated in np-inventory)
- **np-stash** - Personal and shared stash system

### Jobs & Economy
- **np-jobs** - Job framework
- **np-jobmanager** - Job assignment and management
- **np-financials** - Banking and economy
- **np-business** - Business ownership system

### Law Enforcement
- **police** - Police department systems
- **np-mdt** - Mobile Data Terminal (police computer)
- **np-evidence** - Evidence collection and management
- **np-dispatch** - 911 dispatch system

### Emergency Services
- **np-ems** - Emergency Medical Services
- **np-healthcare** - Hospital and medical systems

### Criminal Activities
- **np-heists** - Heist framework
- **np-jewelrob** - Jewelry store robbery
- **np-securityheists** - Security company heists
- **np-chopshop** - Vehicle chop shop
- **jailbreak** - Prison break system

### Vehicles
- **np-vehicles** - Vehicle management
- **np-vehiclesync** - Vehicle synchronization
- **np-vehiclecontrol** - Vehicle controls and features
- **np-vehicleaudio** - Vehicle sound system
- **np-bennys** - Benny's custom shop
- **np-tuner** - Tuner shop
- **np-tunershop** - Tuner shop UI/management

### Housing & Properties
- **np-housing** - Housing system
- **np-apartments** - Apartment system
- **np-furniture** - Furniture placement

### Communication
- **np-phone** - Smartphone system
- **np-radio** - Radio communication
- **chat** - Chat system
- **np-voice** - Voice chat integration

### UI/UX
- **np-ui** - Main UI framework
- **np-menu** - Radial/context menus
- **np-hud** - HUD elements
- **np-taskbar** - Progress bars
- **np-interact** - Interaction system
- **pNotify** - Notification system

### Utilities
- **np-lib** - Shared libraries
- **np-sync** - Server synchronization
- **PolyZone** - Area/zone definitions
- **np-polyzone** - NoPixel's PolyZone wrapper
- **np-polytarget** - Targeting system with zones

### Admin & Debug
- **np-admin** - Admin panel and commands
- **np-errorlog** - Error logging
- **koil-debug** - Debug utilities

## Resource Naming Convention

- `np-*` - NoPixel custom resources
- `gabz_*` - Custom map interiors by Gabz
- Third-party resources (InteractSound, PolyZone, etc.)

## Technology Stack

- **Language**: Lua (5.3)
- **Framework**: FiveM/CitizenFX
- **Database**: MySQL (via ghmattimysql)
- **UI**: HTML/CSS/JavaScript (NUI)
- **Networking**: FiveM native events and RPC

## Key Patterns

### Resource Manifests
Each resource has an `fxmanifest.lua` defining:
- FiveM/FX version
- Author and description
- Client scripts
- Server scripts
- Shared scripts
- Dependencies
- UI files (if applicable)

### Event-Driven Architecture
- `RegisterNetEvent` - Register network events
- `TriggerEvent` - Local event trigger
- `TriggerServerEvent` - Client → Server
- `TriggerClientEvent` - Server → Client

### RPC (Remote Procedure Call)
Many resources use RPC for client-server communication:
```lua
RPC.register("eventName", function(source, ...)
  -- Server-side handler
end)

-- Client-side call
RPC.execute("eventName", ...)
```

### Database Access
MySQL queries via ghmattimysql:
```lua
exports['ghmattimysql']:execute(query, parameters, callback)
```

## Dependencies

Common dependencies across resources:
- **np-base** - Required by almost everything
- **np-lib** - Shared utilities
- **PolyZone** - Zone/area system
- **ghmattimysql** - Database connector

## File Structure

Typical resource structure:
```
resource-name/
├── fxmanifest.lua
├── client/
│   └── cl_*.lua
├── server/
│   └── sv_*.lua
├── shared/
│   └── sh_*.lua
└── html/ or nui/
    ├── index.html
    ├── style.css
    └── script.js
```

## Asset Resources

Custom assets are organized in separate folders:
- `assets_*` - Various game assets (vehicles, peds, weapons, maps)
- MLOs (Map Load Objects) for custom interiors

## Notes

- This is a **snapshot** from February 2021
- Some resources may be incomplete or WIP
- Dependencies between resources are not always explicitly documented
- Many resources interact through events and shared data structures
