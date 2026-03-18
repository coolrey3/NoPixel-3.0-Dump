-- Tests for shared utility functions
local TestHelper = require("tests.test_helper")

describe("Shared Utilities", function()
  before_each(function()
    TestHelper.setup()
  end)
  
  describe("JSON Operations", function()
    it("should encode table to JSON", function()
      local tbl = {key = "value"}
      local encoded = json.encode(tbl)
      
      assert.is_string(encoded)
    end)
    
    it("should decode JSON to table", function()
      local jsonStr = '{"key": "value"}'
      local decoded = json.decode(jsonStr)
      
      assert.is_table(decoded)
    end)
    
    it("should handle empty table", function()
      local emptyTable = {}
      local encoded = json.encode(emptyTable)
      
      assert.is_string(encoded)
    end)
  end)
  
  describe("Distance Calculations", function()
    it("should calculate distance between two points", function()
      local function distance(v1, v2)
        local dx = v1.x - v2.x
        local dy = v1.y - v2.y
        local dz = v1.z - v2.z
        return math.sqrt(dx*dx + dy*dy + dz*dz)
      end
      
      local p1 = {x = 0, y = 0, z = 0}
      local p2 = {x = 3, y = 4, z = 0}
      local dist = distance(p1, p2)
      
      assert.equals(5.0, dist)
    end)
    
    it("should handle same point distance", function()
      local function distance(v1, v2)
        local dx = v1.x - v2.x
        local dy = v1.y - v2.y
        local dz = v1.z - v2.z
        return math.sqrt(dx*dx + dy*dy + dz*dz)
      end
      
      local p = {x = 1, y = 1, z = 1}
      local dist = distance(p, p)
      
      assert.equals(0.0, dist)
    end)
  end)
  
  describe("Table Operations", function()
    it("should count table elements", function()
      local tbl = {1, 2, 3, 4, 5}
      assert.equals(5, #tbl)
    end)
    
    it("should iterate over table keys", function()
      local tbl = {a = 1, b = 2, c = 3}
      local count = 0
      
      for k, v in pairs(tbl) do
        count = count + 1
      end
      
      assert.equals(3, count)
    end)
    
    it("should handle nested tables", function()
      local nested = {
        level1 = {
          level2 = {
            value = 42
          }
        }
      }
      
      assert.equals(42, nested.level1.level2.value)
    end)
  end)
  
  describe("String Operations", function()
    it("should format strings correctly", function()
      local formatted = string.format("Player %s has %d items", "John", 5)
      assert.equals("Player John has 5 items", formatted)
    end)
    
    it("should convert to uppercase", function()
      local upper = string.upper("test")
      assert.equals("TEST", upper)
    end)
    
    it("should find substring", function()
      local str = "Hello World"
      local pos = string.find(str, "World")
      
      assert.is_not_nil(pos)
      assert.equals(7, pos)
    end)
  end)
end)
