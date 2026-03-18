# Test Coverage Report

## Overview

This document tracks test coverage across all FiveM resources in the NoPixel 3.0 project.

**Last Updated:** 2026-03-18

## Coverage Summary

| Metric | Count | Percentage |
|--------|-------|------------|
| **Total Resources** | 193 | 100% |
| **Resources with Tests** | 4 | 2.07% |
| **Resources with Test Directory** | 4 | 2.07% |
| **Target Coverage** | - | 60% |

## Coverage by Category

### ✅ Tested Resources (4)

| Resource | Test Files | Coverage | Notes |
|----------|-----------|----------|-------|
| np-sync | 1 | 🟡 Partial | Basic entity/vehicle sync tests |
| np-flags | 1 | 🟡 Partial | Flag operations and validation |
| np-gov | 1 | 🟡 Partial | Government system basics |
| np-chopshop | 1 | 🟡 Partial | Chop shop mechanics |

### 🎯 Priority for Testing (High Impact)

These resources should be prioritized for test coverage:

#### Core Systems
- [ ] **np-base** - Core framework utilities
- [ ] **np-ui** - UI framework and interactions
- [ ] **np-lib** - Shared libraries and utilities
- [ ] **np-config** - Configuration management
- [ ] **np-permissions** - Permission system

#### Economy & Inventory
- [ ] **np-banking** - Banking and transactions
- [ ] **np-inventory** - Inventory system
- [ ] **np-shops** - Shop interactions
- [ ] **np-business** - Business management
- [ ] **np-paycheck** - Payment system

#### Vehicle Systems
- [ ] **np-vehicles** - Core vehicle management
- [ ] **np-garages** - Garage system
- [ ] **np-carwash** - Vehicle maintenance
- [ ] **np-bennys** - Vehicle customization
- [ ] **np-racing** - Racing system

#### Police & Government
- [ ] **np-police** - Police systems
- [ ] **np-dispatch** - Dispatch system
- [ ] **np-jail** - Jail and arrest mechanics
- [ ] **np-mdt** - Mobile data terminal
- [ ] **np-evidence** - Evidence system

#### Housing & Property
- [ ] **np-housing** - Housing system
- [ ] **np-apartments** - Apartment management
- [ ] **np-doors** - Door lock system
- [ ] **np-furniture** - Furniture placement

#### Jobs & Activities
- [ ] **np-jobs** - Job system framework
- [ ] **np-heists** - Heist mechanics
- [ ] **np-robbery** - Robbery system
- [ ] **np-drugs** - Drug system
- [ ] **np-farming** - Farming mechanics

### 🔴 Untested Resources (189)

The following categories have no test coverage:

#### Interface & UI (14 resources)
- np-actionbar, np-ui, np-hud, np-menu, np-scoreboard, np-skillbar, np-spawn, np-voice, np-loading-screen, np-loadouts, np-objects, np-phone, np-speedometer, np-taskbar

#### Vehicles (18 resources)
- np-vehicles, np-garages, np-carwash, np-bennys, np-racing, np-tuner, np-tunershop, np-airshop, np-boatshop, np-showrooms, np-pdgarage, np-import, np-parking, np-rental, np-spawn-select, np-tow, np-vehiclecontrol, np-weather

#### Jobs & Activities (31 resources)
- np-jobs, np-heists, np-robbery, np-drugs, np-farming, np-hunting, np-fishing, np-mining, np-lumberjack, np-truckerjob, np-garbage, np-deliveries, np-burgershot, np-pizzathis, np-beekeepers, np-courthouse, np-crimeschool, np-dances, np-dealer, np-distillery, np-driftschool, np-driving-instructor, np-drugeffects, np-fleeca, np-jewelrob, np-paleto, np-securityheists, np-spawn-select, np-tattooshop, np-tunnels, np-vangelico

#### Police & Emergency (12 resources)
- np-police, np-dispatch, np-jail, np-mdt, np-evidence, np-ambulance, np-ems, np-911, np-cuffed, np-duty, np-jail-instance, np-objects

#### Housing & Property (8 resources)
- np-housing, np-apartments, np-doors, np-furniture, np-housing-exteriors, np-housing-interiors, np-motels, np-realestate

#### Commerce & Business (15 resources)
- np-banking, np-business, np-shops, np-inventory, np-paycheck, np-login, np-atms, np-bennys, np-casino, np-gunstore, np-pawnshop, np-recycling, np-stripclub, np-stores, np-vending

#### Character & Identity (8 resources)
- np-cid, np-clothing, np-tattoos, np-barbershop, np-charactercreator, np-spawn, np-login, np-multichar

#### Systems & Framework (21 resources)
- np-base, np-lib, np-config, np-permissions, np-admin, np-commands, np-logs, np-scenes, np-blips, np-polyzone, np-zones, np-interact, np-keybinds, np-menu, np-notifications, np-prompts, np-progressbar, np-target, np-textui, np-threads, np-exports

#### Mini-Games & Entertainment (12 resources)
- np-blackjack, np-boosting, np-bowling, np-casino, np-darts, np-diving, np-golf, np-paintball, np-pool, np-roulette, np-slots, np-yacht

#### Miscellaneous (50 resources)
- All other resources including world, particles, sounds, cameras, effects, etc.

## Testing Roadmap

### Phase 1: Core Systems (Week 1-2)
- [ ] np-base test suite
- [ ] np-lib test suite
- [ ] np-ui test suite
- [ ] np-config test suite
- [ ] np-permissions test suite

### Phase 2: Economy & Critical Systems (Week 3-4)
- [ ] np-banking tests
- [ ] np-inventory tests
- [ ] np-business tests
- [ ] np-shops tests
- [ ] np-vehicles tests

### Phase 3: Police & Government (Week 5-6)
- [ ] np-police tests
- [ ] np-dispatch tests
- [ ] np-jail tests
- [ ] np-mdt tests
- [ ] np-evidence tests

### Phase 4: Jobs & Activities (Week 7-8)
- [ ] np-jobs framework tests
- [ ] np-heists tests
- [ ] np-robbery tests
- [ ] Major job resource tests

### Phase 5: Remaining Resources (Ongoing)
- [ ] Fill gaps in coverage
- [ ] Reach 60% overall coverage
- [ ] Maintain coverage as new features are added

## Coverage Goals

| Phase | Target Date | Coverage Goal |
|-------|-------------|---------------|
| Phase 1 | Week 2 | 10% |
| Phase 2 | Week 4 | 25% |
| Phase 3 | Week 6 | 40% |
| Phase 4 | Week 8 | 50% |
| Phase 5 | Ongoing | 60%+ |

## How to Contribute

1. Pick an untested resource from the priority list
2. Create `tests/[resource-name]/` directory
3. Write test specs following `TESTING.md` guide
4. Run tests locally: `busted tests/[resource-name]/`
5. Submit PR with tests
6. Update this document

## Metrics Tracked

- **Test Files:** Total number of test spec files
- **Test Cases:** Total number of individual test cases
- **Code Coverage:** Percentage of code lines covered by tests
- **Pass Rate:** Percentage of tests passing
- **CI Status:** Build status from GitHub Actions

## Notes

- Test coverage is calculated as (Resources with Tests / Total Resources) × 100
- "Partial" coverage means only some functionality is tested
- Priority is based on resource criticality and usage frequency
- Coverage percentages will be updated weekly as tests are added

---

**Next Update:** 2026-03-25
