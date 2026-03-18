-- Test Helper - Provides common mocks and utilities for FiveM testing

local TestHelper = {}

-- Mock FiveM native functions commonly used across resources
function TestHelper.mockFiveMNatives()
  -- Entity natives
  _G.DoesEntityExist = function(entity)
    return entity ~= nil and entity > 0
  end
  
  _G.GetEntityCoords = function(entity, alive)
    return {x = 0.0, y = 0.0, z = 0.0}
  end
  
  _G.GetEntityModel = function(entity)
    return 0
  end
  
  -- Player natives
  _G.PlayerPedId = function()
    return 1
  end
  
  _G.GetPlayerPed = function(playerId)
    return playerId or 1
  end
  
  -- Vehicle natives
  _G.GetVehiclePedIsIn = function(ped, lastVehicle)
    return lastVehicle and 2 or 0
  end
  
  _G.IsVehicleSeatFree = function(vehicle, seatIndex)
    return true
  end
  
  -- Event system
  _G.RegisterNetEvent = function(eventName) end
  _G.AddEventHandler = function(eventName, callback) end
  _G.TriggerEvent = function(eventName, ...) end
  _G.TriggerServerEvent = function(eventName, ...) end
  
  -- Commands
  _G.RegisterCommand = function(commandName, callback, restricted) end
  
  -- Exports
  _G.exports = setmetatable({}, {
    __index = function(t, k)
      return setmetatable({}, {
        __call = function() return nil end
      })
    end
  })
end

-- Mock common utility functions
function TestHelper.mockUtilities()
  _G.json = {
    encode = function(tbl)
      return "{}"  -- Simple mock
    end,
    decode = function(str)
      return {}
    end
  }
  
  _G.Wait = function(ms) end
  _G.Citizen = {
    Wait = function(ms) end,
    CreateThread = function(callback) callback() end
  }
end

-- Create a mock player for testing
function TestHelper.createMockPlayer(id, name)
  return {
    id = id or 1,
    name = name or "TestPlayer",
    ped = id or 1,
    coords = {x = 0.0, y = 0.0, z = 0.0}
  }
end

-- Create a mock vehicle for testing
function TestHelper.createMockVehicle(id, model)
  return {
    id = id or 2,
    model = model or 0,
    coords = {x = 0.0, y = 0.0, z = 0.0},
    plate = "TEST123"
  }
end

-- Setup common test environment
function TestHelper.setup()
  TestHelper.mockFiveMNatives()
  TestHelper.mockUtilities()
end

-- Cleanup test environment
function TestHelper.teardown()
  -- Reset globals if needed
end

return TestHelper
