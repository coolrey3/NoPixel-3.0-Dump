# FiveM Resource Testing

This directory contains unit and integration tests for NoPixel 3.0 FiveM resources.

## Test Framework

We use [Busted](https://lunarmodules.github.io/busted/) for Lua testing.

### Installation

```bash
luarocks install busted
```

### Running Tests

```bash
# Run all tests
busted

# Run tests for a specific module
busted tests/np-sync/

# Run with verbose output
busted --verbose

# Run with coverage (requires luacov)
busted --coverage
```

## Test Structure

Tests are organized by resource:

```
tests/
├── np-sync/          # Sync module tests
│   ├── client_spec.lua
│   └── server_spec.lua
├── np-flags/         # Flags system tests
├── np-gov/           # Government system tests
└── shared/           # Shared utilities tests
```

## Writing Tests

### Basic Test Structure

```lua
describe("MyModule", function()
  it("should perform basic operation", function()
    local result = MyModule.doSomething()
    assert.is_not_nil(result)
    assert.equals("expected", result)
  end)
  
  it("should handle edge cases", function()
    local result = MyModule.doSomething(nil)
    assert.is_nil(result)
  end)
end)
```

### Mocking FiveM Natives

```lua
-- Mock FiveM native functions
_G.GetPlayerPed = function(playerId)
  return 1  -- Mock player ped ID
end

_G.DoesEntityExist = function(entity)
  return entity ~= nil and entity > 0
end
```

## Testing Guidelines

1. **Test business logic, not FiveM natives** - Focus on your custom logic
2. **Use descriptive test names** - Tests serve as documentation
3. **One assertion per test** - Makes failures easier to diagnose
4. **Test edge cases** - nil values, empty strings, invalid inputs
5. **Keep tests fast** - No network calls, minimize file I/O
6. **Clean up after tests** - Use before_each/after_each hooks

## Current Coverage

- ✅ np-sync (basic tests)
- ✅ np-flags (basic tests)
- ✅ np-gov (basic tests)
- ✅ np-chopshop (basic tests)
- 🟡 189+ resources need test coverage

## CI Integration

Tests run automatically on:
- Every push to `main`
- Every pull request

See `.github/workflows/ci.yml` for configuration.

## Contributing

When adding new resources or features:

1. Write tests first (TDD approach)
2. Ensure tests pass locally before pushing
3. Aim for at least 60% coverage on critical paths
4. Update this README if adding new test utilities
