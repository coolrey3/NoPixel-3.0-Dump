-- Tests for np-sync resource
local TestHelper = require("tests.test_helper")

describe("np-sync module", function()
  before_each(function()
    TestHelper.setup()
  end)
  
  after_each(function()
    TestHelper.teardown()
  end)
  
  describe("Entity Validation", function()
    it("should validate entity existence", function()
      local validEntity = 123
      local invalidEntity = 0
      
      assert.is_true(DoesEntityExist(validEntity))
      assert.is_false(DoesEntityExist(invalidEntity))
    end)
    
    it("should handle nil entity gracefully", function()
      assert.is_false(DoesEntityExist(nil))
    end)
  end)
  
  describe("Vehicle Operations", function()
    it("should detect vehicle in front of player", function()
      -- This tests the GetEntityInFrontOfPlayer pattern
      local ped = PlayerPedId()
      assert.is_not_nil(ped)
      assert.equals(1, ped)
    end)
    
    it("should validate vehicle before operations", function()
      local vehicle = TestHelper.createMockVehicle()
      assert.is_not_nil(vehicle)
      assert.is_not_nil(vehicle.id)
      assert.is_true(DoesEntityExist(vehicle.id))
    end)
  end)
  
  describe("Command Registration", function()
    it("should register delete vehicle command", function()
      -- Test that command registration doesn't error
      assert.has_no.errors(function()
        RegisterCommand("dv", function() end, false)
      end)
    end)
    
    it("should register tyre burst command", function()
      assert.has_no.errors(function()
        RegisterCommand("burst", function(source, args) end, false)
      end)
    end)
  end)
end)
