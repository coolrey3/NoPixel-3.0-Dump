-- Example: Testing Commands
local TestHelper = require("tests.test_helper")

describe("Command Examples", function()
  before_each(function()
    TestHelper.setup()
  end)
  
  describe("Simple Commands", function()
    it("should register command without errors", function()
      assert.has_no.errors(function()
        RegisterCommand("testcmd", function(source, args)
          -- Command logic here
        end, false)
      end)
    end)
  end)
  
  describe("Command Argument Parsing", function()
    it("should handle single argument", function()
      local args = {"arg1"}
      local firstArg = args[1]
      
      assert.is_not_nil(firstArg)
      assert.equals("arg1", firstArg)
    end)
    
    it("should handle multiple arguments", function()
      local args = {"arg1", "arg2", "arg3"}
      
      assert.equals(3, #args)
      assert.equals("arg1", args[1])
      assert.equals("arg2", args[2])
      assert.equals("arg3", args[3])
    end)
    
    it("should handle missing arguments", function()
      local args = {}
      local firstArg = args[1]
      
      assert.is_nil(firstArg)
    end)
    
    it("should parse numeric arguments", function()
      local args = {"123", "45.6"}
      local num1 = tonumber(args[1])
      local num2 = tonumber(args[2])
      
      assert.equals(123, num1)
      assert.equals(45.6, num2)
    end)
    
    it("should handle invalid numeric conversion", function()
      local args = {"not-a-number"}
      local num = tonumber(args[1])
      
      assert.is_nil(num)
    end)
  end)
  
  describe("Command Validation", function()
    it("should validate required arguments", function()
      local function validateArgs(args, required)
        if #args < required then
          return false, "Not enough arguments"
        end
        return true
      end
      
      local valid, error = validateArgs({"arg1"}, 2)
      assert.is_false(valid)
      assert.equals("Not enough arguments", error)
    end)
    
    it("should accept valid arguments", function()
      local function validateArgs(args, required)
        if #args < required then
          return false, "Not enough arguments"
        end
        return true
      end
      
      local valid = validateArgs({"arg1", "arg2"}, 2)
      assert.is_true(valid)
    end)
  end)
end)
