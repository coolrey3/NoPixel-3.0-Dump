-- Example: Testing Input Validation
local TestHelper = require("tests.test_helper")

describe("Validation Examples", function()
  before_each(function()
    TestHelper.setup()
  end)
  
  describe("Player ID Validation", function()
    local function isValidPlayerId(playerId)
      if playerId == nil then return false end
      if type(playerId) ~= "number" then return false end
      if playerId < 1 then return false end
      return true
    end
    
    it("should accept valid player ID", function()
      assert.is_true(isValidPlayerId(1))
      assert.is_true(isValidPlayerId(100))
    end)
    
    it("should reject nil", function()
      assert.is_false(isValidPlayerId(nil))
    end)
    
    it("should reject non-numeric", function()
      assert.is_false(isValidPlayerId("123"))
      assert.is_false(isValidPlayerId(true))
    end)
    
    it("should reject negative numbers", function()
      assert.is_false(isValidPlayerId(-1))
      assert.is_false(isValidPlayerId(0))
    end)
  end)
  
  describe("Coordinate Validation", function()
    local function isValidCoords(coords)
      if type(coords) ~= "table" then return false end
      if type(coords.x) ~= "number" then return false end
      if type(coords.y) ~= "number" then return false end
      if type(coords.z) ~= "number" then return false end
      return true
    end
    
    it("should accept valid coordinates", function()
      local coords = {x = 0.0, y = 0.0, z = 0.0}
      assert.is_true(isValidCoords(coords))
    end)
    
    it("should reject nil", function()
      assert.is_false(isValidCoords(nil))
    end)
    
    it("should reject incomplete coordinates", function()
      assert.is_false(isValidCoords({x = 0}))
      assert.is_false(isValidCoords({x = 0, y = 0}))
    end)
    
    it("should reject non-numeric values", function()
      local coords = {x = "0", y = "0", z = "0"}
      assert.is_false(isValidCoords(coords))
    end)
  end)
  
  describe("String Validation", function()
    local function isNonEmptyString(str)
      return type(str) == "string" and #str > 0
    end
    
    it("should accept valid strings", function()
      assert.is_true(isNonEmptyString("test"))
      assert.is_true(isNonEmptyString("hello world"))
    end)
    
    it("should reject nil", function()
      assert.is_false(isNonEmptyString(nil))
    end)
    
    it("should reject empty string", function()
      assert.is_false(isNonEmptyString(""))
    end)
    
    it("should reject non-strings", function()
      assert.is_false(isNonEmptyString(123))
      assert.is_false(isNonEmptyString(true))
    end)
  end)
  
  describe("Range Validation", function()
    local function isInRange(value, min, max)
      if type(value) ~= "number" then return false end
      return value >= min and value <= max
    end
    
    it("should accept values in range", function()
      assert.is_true(isInRange(5, 1, 10))
      assert.is_true(isInRange(1, 1, 10))
      assert.is_true(isInRange(10, 1, 10))
    end)
    
    it("should reject values out of range", function()
      assert.is_false(isInRange(0, 1, 10))
      assert.is_false(isInRange(11, 1, 10))
    end)
    
    it("should reject non-numeric values", function()
      assert.is_false(isInRange("5", 1, 10))
      assert.is_false(isInRange(nil, 1, 10))
    end)
  end)
end)
