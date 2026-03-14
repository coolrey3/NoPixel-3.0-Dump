-- Luacheck configuration for FiveM/NoPixel resources

-- Standard FiveM globals
std = "lua53+busted"

-- Ignore max line length warnings (common in game dev)
max_line_length = false

-- Ignore certain warnings
ignore = {
  "211", -- Unused local variable
  "212", -- Unused argument
  "213", -- Unused loop variable
  "311", -- Value assigned to variable is unused
  "431", -- Shadowing an upvalue
  "542", -- Empty if branch
}

-- Common FiveM/Citizen globals
globals = {
  -- FiveM core
  "exports",
  "GetCurrentResourceName",
  "GetResourceMetadata",
  
  -- Citizen framework
  "Citizen",
  "CreateThread",
  "SetTimeout",
  "Wait",
  
  -- Native function wrappers (common ones)
  "GetPlayerPed",
  "GetPlayerName",
  "GetPlayerServerId",
  "RegisterNetEvent",
  "TriggerEvent",
  "TriggerServerEvent",
  "TriggerClientEvent",
  "AddEventHandler",
  
  -- Server-side
  "MySQL",
  "RPC",
  
  -- Common libraries
  "json",
  "table",
  "string",
  "math",
  
  -- NoPixel specific (may need expansion)
  "RPC",
  "DecorGetInt",
  "DecorSetInt",
}

-- Read-only globals (can't be modified)
read_globals = {
  "table",
  "string",
  "math",
}

-- Files/patterns to exclude
exclude_files = {
  "**/node_modules/**",
  "**/.git/**",
  "**/build/**",
  "**/dist/**",
}
