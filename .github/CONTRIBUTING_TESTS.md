# Contributing Tests

Thank you for helping improve test coverage for NoPixel 3.0! This guide will help you write effective tests.

## Quick Start

1. **Pick a resource to test** from `TEST_COVERAGE.md`
2. **Create test directory:**
   ```bash
   mkdir -p tests/np-yourresource
   ```
3. **Write your tests** (see examples below)
4. **Run tests locally:**
   ```bash
   busted tests/np-yourresource/
   ```
5. **Submit PR** with your tests

## Test Template

Save this as `tests/np-yourresource/yourresource_spec.lua`:

```lua
local TestHelper = require("tests.test_helper")

describe("np-yourresource", function()
  before_each(function()
    TestHelper.setup()
    
    -- Add resource-specific setup here
  end)
  
  after_each(function()
    TestHelper.teardown()
  end)
  
  describe("Feature Name", function()
    it("should do something specific", function()
      -- Arrange
      local input = "test value"
      
      -- Act
      local result = YourFunction(input)
      
      -- Assert
      assert.is_not_nil(result)
      assert.equals("expected", result)
    end)
    
    it("should handle edge cases", function()
      assert.is_nil(YourFunction(nil))
      assert.is_nil(YourFunction(""))
    end)
  end)
end)
```

## What to Test

### ✅ DO Test

1. **Business Logic**
   ```lua
   it("should calculate price with discount", function()
     local price = calculatePrice(100, 0.10)
     assert.equals(90, price)
   end)
   ```

2. **Data Validation**
   ```lua
   it("should reject invalid player ID", function()
     local valid = validatePlayerId(-1)
     assert.is_false(valid)
   end)
   ```

3. **State Management**
   ```lua
   it("should track player state changes", function()
     setState("active")
     assert.equals("active", getState())
   end)
   ```

4. **Edge Cases**
   ```lua
   it("should handle nil gracefully", function()
     assert.is_nil(processData(nil))
   end)
   
   it("should handle empty string", function()
     assert.is_nil(processData(""))
   end)
   
   it("should handle zero", function()
     assert.is_nil(processData(0))
   end)
   ```

### ❌ DON'T Test

1. **FiveM Natives** - These are external functions
   ```lua
   -- ❌ Bad
   it("tests DoesEntityExist", function()
     assert.is_true(DoesEntityExist(1))
   end)
   ```

2. **Mocked Functions** - You're just testing the mock
   ```lua
   -- ❌ Bad
   it("tests mocked PlayerPedId", function()
     assert.equals(1, PlayerPedId())  -- Always returns 1 in mock
   end)
   ```

3. **Implementation Details** - Test behavior, not internals
   ```lua
   -- ❌ Bad
   it("uses specific variable name", function()
     assert.is_not_nil(InternalVariable)
   end)
   ```

## Common Patterns

### Testing Commands

```lua
describe("Commands", function()
  it("should register without errors", function()
    assert.has_no.errors(function()
      RegisterCommand("mycommand", function() end, false)
    end)
  end)
  
  it("should execute command callback", function()
    local executed = false
    
    RegisterCommand("test", function()
      executed = true
    end, false)
    
    -- In real tests, you'd trigger the command
    assert.is_boolean(executed)
  end)
end)
```

### Testing Events

```lua
describe("Events", function()
  it("should register event handler", function()
    local called = false
    
    AddEventHandler("test:event", function()
      called = true
    end)
    
    TriggerEvent("test:event")
    assert.is_true(called)
  end)
  
  it("should pass data through event", function()
    local receivedData = nil
    
    AddEventHandler("test:data", function(data)
      receivedData = data
    end)
    
    TriggerEvent("test:data", "test value")
    assert.equals("test value", receivedData)
  end)
end)
```

### Testing Tables/Data Structures

```lua
describe("Data Structures", function()
  it("should initialize config table", function()
    local config = {
      enabled = true,
      maxPlayers = 32,
      allowList = {"player1", "player2"}
    }
    
    assert.is_true(config.enabled)
    assert.equals(32, config.maxPlayers)
    assert.equals(2, #config.allowList)
  end)
  
  it("should merge tables correctly", function()
    local defaults = {a = 1, b = 2}
    local custom = {b = 3, c = 4}
    
    local function merge(t1, t2)
      local result = {}
      for k,v in pairs(t1) do result[k] = v end
      for k,v in pairs(t2) do result[k] = v end
      return result
    end
    
    local merged = merge(defaults, custom)
    assert.equals(1, merged.a)
    assert.equals(3, merged.b)
    assert.equals(4, merged.c)
  end)
end)
```

### Testing Calculations

```lua
describe("Calculations", function()
  it("should calculate distance between points", function()
    local function distance(p1, p2)
      local dx = p1.x - p2.x
      local dy = p1.y - p2.y
      return math.sqrt(dx*dx + dy*dy)
    end
    
    local point1 = {x = 0, y = 0}
    local point2 = {x = 3, y = 4}
    
    assert.equals(5.0, distance(point1, point2))
  end)
  
  it("should apply percentage correctly", function()
    local function applyPercent(value, percent)
      return value * (percent / 100)
    end
    
    assert.equals(10, applyPercent(100, 10))
    assert.equals(25, applyPercent(100, 25))
  end)
end)
```

## Assertion Reference

### Equality
```lua
assert.equals(expected, actual)
assert.same({1,2,3}, {1,2,3})  -- Deep table comparison
assert.is.equal(a, b)
```

### Type Checking
```lua
assert.is_true(value)
assert.is_false(value)
assert.is_nil(value)
assert.is_not_nil(value)
assert.is_table(value)
assert.is_string(value)
assert.is_number(value)
assert.is_boolean(value)
assert.is_function(value)
```

### Error Checking
```lua
assert.has_error(function() error("boom") end)
assert.has_no.errors(function() return true end)
```

### Comparisons
```lua
assert.is_true(5 > 3)
assert.is_false(5 < 3)
```

## Running Tests

### Run All Tests
```bash
busted
```

### Run Specific Resource
```bash
busted tests/np-sync/
```

### Run with Verbose Output
```bash
busted --verbose
```

### Run with Coverage
```bash
busted --coverage
luacov  # Generate report
cat luacov.report.out
```

## Pull Request Checklist

Before submitting your PR:

- [ ] Tests pass locally (`busted tests/yourresource/`)
- [ ] Tests are well-named and descriptive
- [ ] Tests cover edge cases (nil, empty, invalid inputs)
- [ ] Tests follow the AAA pattern (Arrange, Act, Assert)
- [ ] Tests use `test_helper.lua` for common mocks
- [ ] Added resource to "Tested Resources" in `TEST_COVERAGE.md`
- [ ] Tests are independent (don't rely on execution order)
- [ ] No `print()` debugging statements left in code

## Getting Help

- Check `TESTING.md` for comprehensive guide
- Look at existing tests in `tests/` for examples
- Ask questions in the development Discord
- Reference [Busted documentation](https://lunarmodules.github.io/busted/)

## Tips

1. **Start Small** - Write one test, run it, then add more
2. **Test One Thing** - Each test should verify one specific behavior
3. **Use Descriptive Names** - Test names document what the code should do
4. **Test Failures Too** - Make sure your code handles errors gracefully
5. **Keep Tests Fast** - Tests should run in milliseconds
6. **Avoid Complex Setup** - If setup is hard, your code might need refactoring

## Example: Full Test Suite

Here's a complete example for a simple module:

```lua
local TestHelper = require("tests.test_helper")

-- Simple calculator module
local Calculator = {
  add = function(a, b) return a + b end,
  subtract = function(a, b) return a - b end,
  multiply = function(a, b) return a * b end,
  divide = function(a, b)
    if b == 0 then return nil end
    return a / b
  end
}

describe("Calculator", function()
  describe("add", function()
    it("should add positive numbers", function()
      assert.equals(5, Calculator.add(2, 3))
    end)
    
    it("should add negative numbers", function()
      assert.equals(-5, Calculator.add(-2, -3))
    end)
    
    it("should handle zero", function()
      assert.equals(5, Calculator.add(5, 0))
    end)
  end)
  
  describe("subtract", function()
    it("should subtract positive numbers", function()
      assert.equals(2, Calculator.subtract(5, 3))
    end)
    
    it("should handle negative results", function()
      assert.equals(-2, Calculator.subtract(3, 5))
    end)
  end)
  
  describe("multiply", function()
    it("should multiply positive numbers", function()
      assert.equals(15, Calculator.multiply(3, 5))
    end)
    
    it("should handle zero", function()
      assert.equals(0, Calculator.multiply(5, 0))
    end)
  end)
  
  describe("divide", function()
    it("should divide positive numbers", function()
      assert.equals(5, Calculator.divide(15, 3))
    end)
    
    it("should handle division by zero", function()
      assert.is_nil(Calculator.divide(5, 0))
    end)
    
    it("should handle zero dividend", function()
      assert.equals(0, Calculator.divide(0, 5))
    end)
  end)
end)
```

Thank you for contributing to better code quality! 🚀
