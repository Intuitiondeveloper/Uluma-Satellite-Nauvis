local menu_simulations = require("menu-simulations.menu-simulations")
local main_menu = data.raw["utility-constants"]["default"].main_menu_simulations

main_menu.nauvis_uranium_processing = menu_simulations.nauvis_uranium_processing
main_menu.uluma_press_processing = menu_simulations.uluma_press_processing


if data.raw.planet["uluma"] and data.raw.planet["nauvis"] and data.raw.planet["nauvis"].platform_surface_render_parameters then
  data.raw.planet["uluma"].platform_surface_render_parameters = util.table.deepcopy(data.raw.planet["nauvis"].platform_surface_render_parameters)

  data.raw.planet["uluma"].platform_surface_render_parameters.platform_backdrop =
  {
    emission_scales_with_shadow = false,
    radius = 450,
    rotation_seconds = -660,
    cloudiness = 0,
    surface_vertical_offset = 0.1,
    cloud_vertical_offset = 0.015,
    specular_intensity = 0.5,
    atmosphere_color = {0.04, 0.04, 0.05, 0.05},
    cloud_flow_intensity = 0,
    cloud_panning_rate = 0,
    planet_axis = {-20.0, -5.0},
    planet_axis_deviation_amplitude = {5.0, 5.0},
    planet_axis_deviation_seconds = {890.5, 753.7},
    position = {-680, 601},
    parallax_strength = {0.95, 0.95},
    light_direction = {-0.42, 0.23, 0.67},
    light_radius = 8.9,
    light_intensity_contrast = 0.3,
    planet_surface =
    {
      filename = "__uluma-satellite-graphics__/graphics/space/uluma.png",
      width = 2048,
      height = 1024
    },
    planet_normal =
    {
      filename = "__uluma-satellite-graphics__/graphics/space/uluma-normal.png",
      width = 2048,
      height = 1024
    }
  }
end

local silicate_spawns = {
  {
    asteroid = "small-silicate-asteroid",
    spawn_points = {
      { distance = 0.15, probability = 0.003, speed = 1, angle_when_stopped = 0.7 },
      { distance = 0.50, probability = 0.005, speed = 1, angle_when_stopped = 0.7 },
      { distance = 0.85, probability = 0.003, speed = 1, angle_when_stopped = 0.7 }
    }
  },
  {
    asteroid = "medium-silicate-asteroid",
    spawn_points = {
      { distance = 0.20, probability = 0.0015, speed = 1, angle_when_stopped = 0.6 },
      { distance = 0.50, probability = 0.0025, speed = 1, angle_when_stopped = 0.6 },
      { distance = 0.80, probability = 0.0015, speed = 1, angle_when_stopped = 0.6 }
    }
  },
  {
    type = "asteroid-chunk",
    asteroid = "silicate-asteroid-chunk",
    spawn_points = {
      { distance = 0.15, probability = 0.002, speed = 1, angle_when_stopped = 1.0 },
      { distance = 0.50, probability = 0.004, speed = 1, angle_when_stopped = 1.0 },
      { distance = 0.85, probability = 0.002, speed = 1, angle_when_stopped = 1.0 }
    }
  }
}

local uluma_boost_multiplier = 1.5
local vanilla_speed = 1 * meter / second

local fallback_spawns = {
  {
    type = "asteroid-chunk",
    asteroid = "silicate-asteroid-chunk",
    spawn_points = {
      { distance = 0.15, probability = 0.002, speed = vanilla_speed, angle_when_stopped = 1.0 },
      { distance = 0.50, probability = 0.004, speed = vanilla_speed, angle_when_stopped = 1.0 },
      { distance = 0.85, probability = 0.002, speed = vanilla_speed, angle_when_stopped = 1.0 }
    }
  },
  {
    asteroid = "small-silicate-asteroid",
    spawn_points = {
      { distance = 0.15, probability = 0.003, speed = vanilla_speed, angle_when_stopped = 0.7 },
      { distance = 0.50, probability = 0.005, speed = vanilla_speed, angle_when_stopped = 0.7 },
      { distance = 0.85, probability = 0.003, speed = vanilla_speed, angle_when_stopped = 0.7 }
    }
  },
  {
    asteroid = "medium-silicate-asteroid",
    spawn_points = {
      { distance = 0.20, probability = 0.0015, speed = vanilla_speed, angle_when_stopped = 0.6 },
      { distance = 0.50, probability = 0.0025, speed = vanilla_speed, angle_when_stopped = 0.6 },
      { distance = 0.80, probability = 0.0015, speed = vanilla_speed, angle_when_stopped = 0.6 }
    }
  }
}

local function entity_or_chunk_exists(name)
  return (data.raw["asteroid"] and data.raw["asteroid"][name] ~= nil)
      or (data.raw["asteroid-chunk"] and data.raw["asteroid-chunk"][name] ~= nil)
end

local function find_spawn_definition(defs, asteroid_name)
  for _, def in pairs(defs or {}) do
    if def.asteroid == asteroid_name then
      return def
    end
  end
  return nil
end

local function build_from_reference(ref_def, new_name, new_type, prob_scale)
  if not ref_def or not ref_def.spawn_points then
    return nil
  end

  local copy = util.table.deepcopy(ref_def)
  copy.asteroid = new_name
  copy.type = new_type

  for _, pt in pairs(copy.spawn_points) do
    pt.probability = (pt.probability or 0) * prob_scale
  end

  return copy
end

for _, conn in pairs(data.raw["space-connection"]) do
  conn.asteroid_spawn_definitions = conn.asteroid_spawn_definitions or {}
  local is_uluma_route = (conn.from == "uluma") or (conn.to == "uluma")
  local mult = is_uluma_route and uluma_boost_multiplier or 1.0

  local ref_chunk = find_spawn_definition(conn.asteroid_spawn_definitions, "carbonic-asteroid-chunk")
  local ref_medium = find_spawn_definition(conn.asteroid_spawn_definitions, "medium-carbonic-asteroid")
  local ref_small = find_spawn_definition(conn.asteroid_spawn_definitions, "small-carbonic-asteroid") or ref_medium

  local targets = {
    { name = "silicate-asteroid-chunk", type = "asteroid-chunk", ref = ref_chunk, scale = 0.4 * mult },
    { name = "small-silicate-asteroid", type = nil, ref = ref_small, scale = 0.5 * mult },
    { name = "medium-silicate-asteroid", type = nil, ref = ref_medium, scale = 0.4 * mult }
  }

  for i, target in ipairs(targets) do
    if entity_or_chunk_exists(target.name) and not find_spawn_definition(conn.asteroid_spawn_definitions, target.name) then
      local entry = build_from_reference(target.ref, target.name, target.type, target.scale)

      if not entry then
        entry = util.table.deepcopy(fallback_spawns[i])
        for _, pt in pairs(entry.spawn_points) do
          pt.probability = pt.probability * mult
        end
      end

      table.insert(conn.asteroid_spawn_definitions, entry)
    end
  end
end

local function add_science_pack_to_labs(pack_name)
  local has_tool = data.raw["tool"] and data.raw["tool"][pack_name] ~= nil
  local has_item = data.raw["item"] and data.raw["item"][pack_name] ~= nil
  if not (has_tool or has_item) then
    return
  end

  for _, lab in pairs(data.raw["lab"] or {}) do
    lab.inputs = lab.inputs or {}
    local already_has = false
    for _, input_name in pairs(lab.inputs) do
      if input_name == pack_name then
        already_has = true
        break
      end
    end
    if not already_has then
      table.insert(lab.inputs, pack_name)
    end
  end
end

add_science_pack_to_labs("agglomeration-science-pack")

local uluma = data.raw["planet"] and data.raw["planet"]["uluma"]
local nauvis = data.raw["planet"] and data.raw["planet"]["nauvis"]

local uluma = data.raw["planet"] and data.raw["planet"]["uluma"]
local ref_planet = data.raw["planet"] and (data.raw["planet"]["vulcanus"] or data.raw["planet"]["nauvis"])

if uluma and ref_planet then
  uluma.platform_procession_set =
  {
    arrival = {"planet-to-platform-b", "platform-to-platform-b"},
    departure = {"platform-to-planet-a", "platform-to-platform-a"}
  }

  uluma.planet_procession_set =
  {
    arrival = {"platform-to-planet-b"},
    departure = {"planet-to-platform-a"}
  }

  if not uluma.procession_graphic_catalogue and ref_planet.procession_graphic_catalogue then
    uluma.procession_graphic_catalogue = util.table.deepcopy(ref_planet.procession_graphic_catalogue)
  end
end

local centrifuge = data.raw["assembling-machine"]["centrifuge"]

if centrifuge and centrifuge.graphics_set then
    centrifuge.graphics_set.working_visualisations = centrifuge.graphics_set.working_visualisations or {}
    table.insert(centrifuge.graphics_set.working_visualisations, {
        apply_recipe_tint = "primary",
        fadeout = true,
        animation = {
            layers = {
            {
            filename = "__uluma-satellite-graphics__/graphics/entity/centrifuge/centrifuge-ABC-light.png",
            priority = "high",
            scale = 0.5,
            blend_mode = "additive",
            line_length = 8,
            width = 200,
            height = 262,
            frame_count = 64,
            draw_as_glow = true,
            shift = util.by_pixel( -0.5, -13.5),
            }
		  }
        }
    })
end

local high_density_press = data.raw["assembling-machine"]["high-density-press"]

if high_density_press and high_density_press.graphics_set then
    high_density_press.graphics_set.working_visualisations = high_density_press.graphics_set.working_visualisations or {}
    table.insert(high_density_press.graphics_set.working_visualisations, {
        apply_recipe_tint = "primary",
		light = { intensity = 0.2, size = 8.5, shift = { 0, 0 } },
        fadeout = true,
        animation = {
            layers = {
                {
                    filename = "__uluma-satellite-graphics__/graphics/entity/high-density-press/high-density-press-light-regolith.png",
                    priority = "high",
                    width = 384,
                    height = 384,
                    frame_count = 128,
                    line_length = 8,
                    animation_speed = 0.25,
                    draw_as_glow = true,
                    blend_mode = "additive",
                    scale = 0.43,
                    shift = { 0, 0 }
                }
            }
        }
    })
end