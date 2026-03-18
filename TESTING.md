# Testing Guide for NoPixel 3.0

## Overview

This FiveM server project uses automated testing to ensure code quality and catch bugs early. This guide covers how to write, run, and maintain tests.

## Test Coverage Status

**Current State:**
- ✅ **4 modules** with test files: np-sync, np-flags, np-gov, np-chopshop
- 📊 **193 total resources** in the project
- 🎯 **Coverage Goal:** 60%+ on critical paths

**Priority Modules for Testing:**
1. Core systems (sync, flags, permissions)
2. Economy systems (banking, shops, inventories)
3. Vehicle systems (garages, dealerships, mechanics)
4. Police/government systems
5. Housing and property systems

## Quick Start

### Prerequisites

```bash
# Install Lua 5.3 (if not already installed)
sudo apt-get install lua5.3

# Install LuaRocks package manager
sudo apt-get install luarocks

# Install Busted testing framework
luarocks install busted

# Optional: Install coverage tool
luarocks install luacov
```

### Running Tests

```bash
# Run all tests
busted

# Run specific module tests
busted tests/np-sync/

# Run with verbose output
busted --verbose

# Run with code coverage
busted --coverage

# Run and generate coverage report
busted --coverage && luacov
```

## Writing Tests

### Test File Structure

Test files should be named with `_spec.lua` suffix:

```
tests/
├── np-sync/
│   └── sync_spec.lua
├── np-flags/
│   └── flags_spec.lua
└── shared/
    └── utils_spec.lua
```

### Basic Test Template

```lua
local TestHelper = require("tests.test_helper")

describe("ModuleName", function()
  before_each(function()
    TestHelper.setup()
  end)
  
  after_each(function()
    TestHelper.teardown()
  end)
  
  describe("Feature Name", function()
    it("should do something specific", function()
      -- Arrange
      local input = "test"
      
      -- Act
      local result = myFunction(input)
      
      -- Assert
      assert.is_not_nil(result)
      assert.equals("expected", result)
    end)
  end)
end)
```

### Test Assertions

Busted provides many assertion types:

```lua
-- Equality
assert.equals(expected, actual)
assert.same(expectedTable, actualTable)

-- Type checks
assert.is_true(value)
assert.is_false(value)
assert.is_nil(value)
assert.is_not_nil(value)
assert.is_table(value)
assert.is_string(value)
assert.is_number(value)

-- Error checking
assert.has_error(function() error("boom") end)
assert.has_no.errors(function() return true end)

-- Table operations
assert.are.same({1,2,3}, {1,2,3})
assert.is_not.same({1,2}, {2,1})
```

### Mocking FiveM Natives

The `test_helper.lua` provides common mocks:

```lua
local TestHelper = require("tests.test_helper")

describe("Vehicle Test", function()
  before_each(function()
    TestHelper.setup()  -- Sets up FiveM mocks
  end)
  
  it("should get player vehicle", function()
    local ped = PlayerPedId()  -- Returns mocked value
    local vehicle = GetVehiclePedIsIn(ped, false)
    
    assert.is_not_nil(vehicle)
  end)
end)
```

### Custom Mocks

For resource-specific functionality:

```lua
-- Mock a custom API
_G.MyAPI = {
  getData = function()
    return {success = true, data = "test"}
  end
}

-- Mock an export
_G.exports["np-base"] = setmetatable({}, {
  __index = function(t, k)
    return function() return true end
  end
})
```

## Testing Best Practices

### 1. Test Business Logic, Not FiveM

❌ **Bad:** Testing native functions
```lua
it("should check entity exists", function()
  local entity = 123
  assert.is_true(DoesEntityExist(entity))  -- Just tests the mock
end)
```

✅ **Good:** Testing your logic
```lua
it("should validate and process valid entity", function()
  local entity = 123
  local result = MyModule.processEntity(entity)
  
  assert.is_not_nil(result)
  assert.equals("processed", result.status)
end)
```

### 2. Use Descriptive Test Names

Test names should clearly state what they're testing:

```lua
-- ❌ Bad
it("test1", function() ... end)

-- ✅ Good
it("should deny access when player has insufficient permissions", function() ... end)
```

### 3. Follow AAA Pattern

**Arrange, Act, Assert:**

```lua
it("should calculate distance correctly", function()
  -- Arrange
  local point1 = {x = 0, y = 0, z = 0}
  local point2 = {x = 3, y = 4, z = 0}
  
  -- Act
  local distance = calculateDistance(point1, point2)
  
  -- Assert
  assert.equals(5.0, distance)
end)
```

### 4. Test Edge Cases

Always test boundary conditions:

```lua
describe("Input Validation", function()
  it("should handle nil input", function()
    assert.is_nil(processInput(nil))
  end)
  
  it("should handle empty string", function()
    assert.is_nil(processInput(""))
  end)
  
  it("should handle negative numbers", function()
    assert.is_nil(processInput(-1))
  end)
end)
```

### 5. Keep Tests Independent

Each test should be self-contained:

```lua
-- ❌ Bad: Tests depend on each other
local globalState = {}

it("test1", function()
  globalState.value = 5  -- Affects next test
end)

it("test2", function()
  assert.equals(5, globalState.value)  -- Depends on test1
end)

-- ✅ Good: Each test is independent
it("test1", function()
  local localState = {value = 5}
  assert.equals(5, localState.value)
end)

it("test2", function()
  local localState = {value = 10}
  assert.equals(10, localState.value)
end)
```

## CI Integration

Tests run automatically on GitHub Actions:

- **On Push:** Tests run when pushing to `main`
- **On PR:** Tests run for all pull requests
- **Linting:** Runs before tests
- **Failure:** PR cannot merge if tests fail

### CI Workflow

The `.github/workflows/ci.yml` includes:

1. **Lint Check:** Validates Lua syntax with luacheck
2. **Manifest Validation:** Checks all fxmanifest.lua files
3. **Unit Tests:** Runs all test suites with Busted
4. **Coverage Report:** Generates code coverage metrics

## Code Coverage

### Generating Coverage Reports

```bash
# Run tests with coverage
busted --coverage

# Generate detailed report
luacov

# View report
cat luacov.report.out
```

### Coverage Goals

- **Critical Modules:** 80%+ coverage
- **Feature Modules:** 60%+ coverage
- **Utility Modules:** 70%+ coverage

## Common Testing Patterns

### Testing Commands

```lua
describe("Commands", function()
  it("should register command without errors", function()
    assert.has_no.errors(function()
      RegisterCommand("testcmd", function() end, false)
    end)
  end)
end)
```

### Testing Events

```lua
describe("Events", function()
  it("should handle event registration", function()
    local eventFired = false
    
    AddEventHandler("test:event", function()
      eventFired = true
    end)
    
    TriggerEvent("test:event")
    assert.is_true(eventFired)
  end)
end)
```

### Testing Async Operations

```lua
describe("Async Operations", function()
  it("should complete async task", function()
    local completed = false
    
    Citizen.CreateThread(function()
      Wait(100)
      completed = true
    end)
    
    -- In real FiveM, you'd need to wait
    -- In tests, CreateThread executes immediately
    assert.is_true(completed)
  end)
end)
```

## Adding Tests for New Resources

When creating a new resource:

1. **Create test directory:**
   ```bash
   mkdir -p tests/np-newresource
   ```

2. **Create test spec file:**
   ```bash
   touch tests/np-newresource/newresource_spec.lua
   ```

3. **Write tests using template:**
   ```lua
   local TestHelper = require("tests.test_helper")
   
   describe("np-newresource", function()
     before_each(function()
       TestHelper.setup()
     end)
     
     -- Add your tests here
   end)
   ```

4. **Run tests locally:**
   ```bash
   busted tests/np-newresource/
   ```

5. **Commit tests with code:**
   ```bash
   git add tests/np-newresource/
   git commit -m "test: Add tests for np-newresource"
   ```

## Debugging Failed Tests

### Verbose Output

```bash
busted --verbose
```

### Specific Test

```bash
busted tests/np-sync/sync_spec.lua
```

### With Print Statements

```lua
it("debug test", function()
  local value = someFunction()
  print("DEBUG: value =", value)  -- Will show in test output
  assert.is_not_nil(value)
end)
```

## Resources

- [Busted Documentation](https://lunarmodules.github.io/busted/)
- [Lua Testing Best Practices](https://github.com/lunarmodules/busted/wiki)
- [FiveM Lua Reference](https://docs.fivem.net/docs/scripting-manual/introduction/)

## Contributing

When contributing tests:

1. Follow the existing patterns in `tests/`
2. Use `test_helper.lua` for common mocks
3. Write clear, descriptive test names
4. Test edge cases and error conditions
5. Run tests locally before pushing
6. Update this guide if you create new patterns

## Questions?

Check the `tests/README.md` for quick reference or ask in the development channel.
