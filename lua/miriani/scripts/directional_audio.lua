-- Directional audio features for spatial awareness
-- Provides stereo panning based on directions, coordinates, and spatial cues

ImportXML([=[
<triggers>

  <!-- Detect room exits and play directional indicator sounds -->
  <trigger
   enabled="y"
   group="directional_audio"
   match="^You can go (.+)\.$"
   regexp="y"
   send_to="12"
   sequence="100"
   keep_evaluating="y"
  >
  <send>
   local exits_text = "%1"
   play_exit_indicators(exits_text)
  </send>
  </trigger>

  <!-- Person leaving in a direction -->
  <trigger
   enabled="y"
   group="directional_audio"
   match="^.+ (?:walks?|runs?|strolls?|stomps?|stumbles?|crawls?|skips?|bounces?|limps?|marches?|glides?|slithers?|rolls?|flies?|drifts?|shuffles?) (north|south|east|west|northeast|northwest|southeast|southwest|up|down|out)\.$"
   regexp="y"
   send_to="12"
   sequence="100"
   keep_evaluating="y"
  >
  <send>
   local direction = "%1"
   play_directional_movement(direction, "leave")
  </send>
  </trigger>

  <!-- Person arriving from a direction -->
  <trigger
   enabled="y"
   group="directional_audio"
   match="^.+ (?:walks?|runs?|strolls?|stomps?|stumbles?|crawls?|skips?|bounces?|limps?|marches?|glides?|slithers?|rolls?|flies?|drifts?|shuffles?) in from the (north|south|east|west|northeast|northwest|southeast|southwest|up|down|out)\.$"
   regexp="y"
   send_to="12"
   sequence="100"
   keep_evaluating="y"
  >
  <send>
   local direction = "%1"
   play_directional_movement(direction, "arrive")
  </send>
  </trigger>

</triggers>
]=])

-- Pan values for each direction
-- -100 = full left, 0 = center, 100 = full right
local direction_pans = {
  west = -70,
  northwest = -50,
  north = 0,
  northeast = 50,
  east = 70,
  southwest = -50,
  south = 0,
  southeast = 50,
  up = 0,
  down = 0,
  ["in"] = 0,
  out = 0,
}

-- Play directional footstep sound when someone enters/leaves
function play_directional_movement(direction, movement_type)
  -- Check if directional movement audio is enabled
  if config:get_option("directional_movement").value ~= "yes" then
    return
  end

  -- Get pan value for direction
  local pan = direction_pans[direction] or 0

  -- Determine which footstep sound to play based on environment
  local step_sound = get_environment_step_sound()

  if step_sound then
    mplay(step_sound, "sounds", nil, pan)
  end
end

-- Determine the appropriate footstep sound based on current environment
-- This replicates the logic from playstep() in toastush.xml
function get_environment_step_sound()
  if not environment or not room then
    return "steps/station" -- Default fallback
  end

  -- Check for aquatic environment
  if environment.marine or string.find(room, "aquatic") then
    return "steps/swim"
  end

  -- Check room description for specific terrain
  local deserts = {"desert", "beach", "shore", "sand", "wasteland"}
  local forests = {"forest", "woods", "field", "grass", "jungle", "glade", "dale", "farm", "glen"}
  local muddy = {"mud", "swamp", "marsh"}

  for _, keyword in ipairs(deserts) do
    if string.find(string.lower(room), keyword) then
      return "steps/desert"
    end
  end

  for _, keyword in ipairs(forests) do
    if string.find(string.lower(room), keyword) then
      return "steps/forest"
    end
  end

  for _, keyword in ipairs(muddy) do
    if string.find(string.lower(room), keyword) then
      return "steps/mud"
    end
  end

  -- Check environment type
  if environment.name == "starship" then
    return "steps/starship"
  end

  if environment.name == "station" then
    -- Check for specific room types on stations
    local residential = {"apartment", "residence", "living", "bedroom", "kitchen", "bathroom", "foyer", "den", "study", "home"}
    local commercial = {"shop", "store", "market", "boutique", "vendor", "kiosk", "restaurant", "bar", "cafe", "lounge"}
    local industrial = {"cargo", "warehouse", "storage", "hangar", "maintenance", "engineering", "factory"}
    local medical = {"hospital", "clinic", "medical", "infirmary", "sickbay"}
    local office = {"office", "reception", "waiting", "lobby"}

    -- Residential areas use softer planet indoor sounds
    for _, keyword in ipairs(residential) do
      if string.find(string.lower(room), keyword) then
        return "steps/planet/indoors"
      end
    end

    -- Medical facilities use planet indoor sounds (quieter, more respectful)
    for _, keyword in ipairs(medical) do
      if string.find(string.lower(room), keyword) then
        return "steps/planet/indoors"
      end
    end

    -- Offices use planet indoor sounds
    for _, keyword in ipairs(office) do
      if string.find(string.lower(room), keyword) then
        return "steps/planet/indoors"
      end
    end

    -- Industrial/cargo areas use starship sounds (echoey, metal)
    for _, keyword in ipairs(industrial) do
      if string.find(string.lower(room), keyword) then
        return "steps/starship"
      end
    end

    -- Commercial areas and default station areas use station sounds
    return "steps/station"
  end

  -- Default to planet sounds
  if environment.indoors then
    return "steps/planet/indoors"
  else
    return "steps/planet/outdoors"
  end
end

-- Parse exits text and play directional indicators
function play_exit_indicators(exits_text)
  -- Check if directional audio is enabled
  if config:get_option("directional_exits").value ~= "yes" then
    return
  end

  -- Parse exits (could be "north, south, east" or "n, s, e" or mixed)
  local exits = {}

  -- Common exit abbreviations
  local abbrev_map = {
    n = "north",
    s = "south",
    e = "east",
    w = "west",
    ne = "northeast",
    nw = "northwest",
    se = "southeast",
    sw = "southwest",
    u = "up",
    d = "down",
  }

  -- Split by comma or "and"
  for exit in exits_text:gmatch("[^,]+") do
    exit = exit:match("^%s*(.-)%s*$") -- trim whitespace
    exit = exit:gsub(" and ", "") -- remove "and"
    exit = exit:lower()

    -- Convert abbreviations to full names
    if abbrev_map[exit] then
      exit = abbrev_map[exit]
    end

    if direction_pans[exit] then
      table.insert(exits, exit)
    end
  end

  -- Play a tone for each exit with appropriate panning
  -- Small delay between tones so they're distinguishable
  for i, exit in ipairs(exits) do
    local pan = direction_pans[exit]
    local delay = (i - 1) * 0.05 -- 50ms between tones

    -- Schedule the sound to play with a slight delay
    -- Use a subtle tone or "whoosh" sound
    DoAfterSpecial(delay, [[mplay("misc/exit_indicator", "notification", nil, ]] .. pan .. [[)]], sendto.script)
  end
end

-- Function to calculate pan based on relative coordinates
-- Returns pan value (-100 to 100) based on target position relative to player
function calculate_coordinate_pan(player_x, player_y, target_x, target_y)
  -- Calculate relative position
  local dx = target_x - player_x
  local dy = target_y - player_y

  -- Calculate angle (in radians)
  local angle = math.atan2(dy, dx)

  -- Convert to pan value
  -- East (0 rad) = 100 (right)
  -- West (π rad) = -100 (left)
  -- North/South contribute less to panning
  local pan = math.sin(angle) * 100

  -- Clamp to -100 to 100
  pan = math.max(-100, math.min(100, pan))

  return math.floor(pan)
end
