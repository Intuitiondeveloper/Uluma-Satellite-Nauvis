local asteroid_util = require("__space-age__.prototypes.planet.asteroid-spawn-definitions")
local planet_catalogue_uluma = require("prototypes.planet.procession-catalogue-uluma") -- перевір точний шлях до файлу
local nauvis = data.raw["planet"]["nauvis"]

PlanetsLib:extend({
  {
    type = "planet",
    name = "uluma",
    orbit = {
      parent = {
        type = "planet",
        name = "nauvis"
      },
      distance = 1.6,
      orientation = 0.25,
      is_satellite = true
    },
    subgroup = "satellites",
    label_orientation = 0.51,
    icon = "__uluma-satellite__/graphics/planet/uluma.png",
    icon_size = 256,
    starmap_icon = "__uluma-satellite__/graphics/icons/starmap-planet-uluma.png",
    starmap_icon_size = 500,
    gravity_pull = 5,
    magnitude = 0.65,
    order = nauvis.order .. "a",
    pollutant_type = nil,
    solar_power_in_space = 400,
    platform_procession_set = {
      arrival = { "planet-to-platform-b" },
      departure = { "platform-to-planet-a" }
    },
    planet_procession_set = {
      arrival = { "platform-to-planet-b" },
      departure = { "planet-to-platform-a" }
    },
    procession_graphic_catalogue = planet_catalogue_uluma,
    surface_properties = {
      ["day-night-cycle"] = nauvis.surface_properties["day-night-cycle"],
      ["magnetic-field"] = 10,
      ["solar-power"] = 250,
      ["pressure"] = 400,
      ["gravity"] = 1,
    },
    surface_render_parameters = {
      terrain_tint_effect = {
        noise_texture = {
          filename = "__uluma-satellite__/graphics/terrain/tint-noise.png",
          color_channels = 3,
          size = 4096
        },
        offset = {0.2, 0, 0.4, 0.8},
        intensity = {0.25, 0.25, 0.25, 0.4},
        scale_u = {2, 1, 1, 1},
        scale_v = {1, 1, 1, 1},
        global_intensity = 0.25,
        global_scale = 0.2,
        zoom_factor = 3,
        zoom_intensity = 0.5
      }
    },
    map_gen_settings = {
      width = 5740,
      height = 5630,
      cliff_settings = nil,
      property_expression_names = {
        elevation = "uluma_elevation",
        temperature = "uluma_temperature",
        moisture = "uluma_moisture"
      },
      autoplace_controls = {
        ["regolith"] = {},
        ["rhenium_ore"] = {}
      },
      autoplace_settings = {
        ["tile"] = {
          treat_missing_as_default = false,
          settings = {
            ["uluma-pumice-stones-dark"] = {},
            ["uluma-pumice-stones-dark-2"] = {},
            ["uluma-pumice-stones"] = {},
            ["uluma-pumice-stones-light"] = {},
            ["uluma-empty-space"] = {}
          }
        },
        ["decorative"] = {
          treat_missing_as_default = false,
          settings = {
            ["uluma-crater"] = {},
            ["uluma-rock-small"] = {},
            ["uluma-rock-tiny"] = {}
          }
        },
        ["entity"] = {
          treat_missing_as_default = false,
          settings = {
            ["regolith-ore"] = {},
            ["rhenium-ore"] = {},
            ["medium-uluma-rock"] = {}
          }
        }
      }
    },

    asteroid_spawn_influence = 1,
    asteroid_spawn_definitions = asteroid_util.spawn_definitions(asteroid_util.nauvis_vulcanus, 0.9)
  }
})

data:extend({
  {
    type = "space-connection",
    name = "nauvis-uluma",
    subgroup = "planet-connections",
    from = "nauvis",
    to = "uluma",
    order = "a",
    length = 2000,
    asteroid_spawn_definitions = asteroid_util.spawn_definitions(asteroid_util.nauvis_gleba)
  },
  {
    type = "ambient-sound",
    name = "uluma-hero",
    track_type = "hero-track",
    planets = { "uluma" },
    sound = {
      filename = "__uluma-satellite__/sounds/ambient/uluma-hero.ogg",
      volume = 1
    }
  },
  {
    type = "ambient-sound",
    name = "uluma-main-1",
    track_type = "main-track",
    planets = { "uluma" },
    sound = {
      filename = "__uluma-satellite__/sounds/ambient/uluma-1.ogg",
      volume = 0.85
    }
  },
  {
    type = "ambient-sound",
    name = "uluma-main-2",
    track_type = "main-track",
    planets = { "uluma" },
    sound = {
      filename = "__uluma-satellite__/sounds/ambient/uluma-2.ogg",
      volume = 1
    }
  },
  {
    type = "ambient-sound",
    name = "uluma-main-3",
    track_type = "main-track",
    planets = { "uluma" },
    sound = {
      filename = "__uluma-satellite__/sounds/ambient/uluma-3.ogg",
      volume = 0.9
    }
  },
  {
    type = "ambient-sound",
    name = "uluma-main-4",
    track_type = "main-track",
    planets = { "uluma" },
    sound = {
      filename = "__uluma-satellite__/sounds/ambient/uluma-4.ogg",
      volume = 1
    }
  }
})