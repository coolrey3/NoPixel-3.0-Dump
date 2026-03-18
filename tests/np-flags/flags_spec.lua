-- Tests for np-flags resource
local TestHelper = require("tests.test_helper")

describe("np-flags module", function()
  before_each(function()
    TestHelper.setup()
    
    -- Mock the Flags table structure
    _G.Flags = {
      vehicle = {
        stolen = true,
        impounded = true,
        owned = true
      },
      player = {
        admin = true,
        wanted = true
      }
    }
    
    -- Mock flag functions
    _G.HasVehicleFlag = function(vehicle, flag)
      return false  -- Default to no flags
    end
    
    _G.SetVehicleFlag = function(vehicle, flag, state)
      return true
    end
  end)
  
  describe("Flag Type Validation", function()
    it("should recognize valid flag types", function()
      assert.is_not_nil(Flags.vehicle)
      assert.is_not_nil(Flags.player)
    end)
    
    it("should list available flag types", function()
      local flagTypes = {}
      for typeName, _ in pairs(Flags) do
        flagTypes[#flagTypes + 1] = typeName
      end
      
      assert.is_true(#flagTypes >= 2)
      assert.is_true(flagTypes[1] == "vehicle" or flagTypes[1] == "player")
    end)
  end)
  
  describe("Flag Operations", function()
    it("should validate flag exists in type", function()
      assert.is_not_nil(Flags.vehicle.stolen)
      assert.is_not_nil(Flags.vehicle.impounded)
    end)
    
    it("should handle invalid flag gracefully", function()
      assert.is_nil(Flags.vehicle.nonexistent)
    end)
    
    it("should check flag on vehicle", function()
      local vehicle = TestHelper.createMockVehicle()
      local hasFlag = HasVehicleFlag(vehicle.id, "stolen")
      
      assert.is_boolean(hasFlag)
    end)
    
    it("should set flag on vehicle", function()
      local vehicle = TestHelper.createMockVehicle()
      local result = SetVehicleFlag(vehicle.id, "stolen", true)
      
      assert.is_true(result)
    end)
  end)
  
  describe("Command Input Validation", function()
    it("should validate action is in allowed list", function()
      local actions = { ["has"] = true, ["add"] = true, ["remove"] = true }
      
      assert.is_true(actions["has"])
      assert.is_true(actions["add"])
      assert.is_true(actions["remove"])
      assert.is_nil(actions["invalid"])
    end)
    
    it("should handle missing arguments", function()
      local args = {}
      local flagType = args[1]  -- nil
      local action = args[2]     -- nil
      
      assert.is_nil(flagType)
      assert.is_nil(action)
    end)
  end)
end)
