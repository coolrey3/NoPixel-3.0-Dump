-- LuaCheck Configuration for FiveM NoPixel 3.0

std = "lua53"

-- Define FiveM globals
globals = {
  -- Core FiveM
  "exports",
  "Citizen",
  "Wait",
  "CreateThread",
  "SetTimeout",
  
  -- Client-side natives
  "PlayerPedId",
  "GetPlayerPed",
  "GetPlayerServerId",
  "PlayerId",
  "GetEntityCoords",
  "GetEntityHeading",
  "GetEntityModel",
  "DoesEntityExist",
  "GetVehiclePedIsIn",
  "IsVehicleSeatFree",
  "GetEntityInFrontOfPlayer",
  "NetworkGetNetworkIdFromEntity",
  "NetworkGetEntityFromNetworkId",
  "GetOffsetFromEntityInWorldCoords",
  "StartShapeTestRay",
  "GetRaycastResult",
  "SetVehicleTyreBurst",
  
  -- Event system
  "RegisterCommand",
  "RegisterNetEvent",
  "RegisterServerEvent",
  "AddEventHandler",
  "TriggerEvent",
  "TriggerServerEvent",
  "TriggerClientEvent",
  
  -- Server-side
  "source",
  "GetPlayerIdentifiers",
  "GetPlayerName",
  "GetNumPlayerIndices",
  
  -- Common utilities
  "json",
  "mysql",
  "MySQL",
  "Config",
  
  -- NoPixel specific
  "Sync",
  "Flags",
  "HasVehicleFlag",
  "SetVehicleFlag",
  "InteractiveChopping",
  "Sounds",
}

-- Read-only globals
read_globals = {
  "table",
  "math",
  "string",
  "pairs",
  "ipairs",
  "tonumber",
  "tostring",
  "type",
  "print",
  "next",
  "unpack",
  "select",
}

-- Ignore line length warnings (FiveM natives can be long)
max_line_length = false

-- Ignore unused arguments in callbacks (common in FiveM event handlers)
unused_args = false

-- Ignore unused loop variables (common in table iterations)
unused = false

-- Ignore warnings about setting read-only globals
allow_defined_top = true

-- Exclude directories
exclude_files = {
  ".git",
  "node_modules",
  "*.min.lua",
}

-- Ignore specific warnings
ignore = {
  "211",  -- Unused local variable
  "212",  -- Unused argument
  "213",  -- Unused loop variable
  "311",  -- Value assigned to variable is unused
  "611",  -- Line contains only whitespace
  "612",  -- Line contains trailing whitespace
  "614",  -- Trailing whitespace in comment
}
