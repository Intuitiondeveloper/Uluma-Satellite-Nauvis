local item_sounds = require("__base__.prototypes.item_sounds")
local sounds = require("__base__.prototypes.entity.sounds")
local hit_effects = require("__base__.prototypes.entity.hit-effects")


data:extend({
  {
    type = "assembling-machine",
    name = "high-density-press",
    icon = "__uluma-satellite__/graphics/icons/high-density-press.png",
    icon_size = 64,
    flags = { "placeable-neutral", "placeable-player", "player-creation" },
    minable = { mining_time = 0.2, result = "high-density-press" },
    fast_replaceable_group = "high-density-press",
    max_health = 275,
    corpse = "high-density-press-remnants",
    damaged_trigger_effect = hit_effects.entity(),
    icon_draw_specification = { shift = { 0, 0 } },
    circuit_wire_max_distance = assembling_machine_circuit_wire_max_distance,
    circuit_connector = circuit_connector_definitions["centrifuge"],
    resistances = {
      {
        type = "fire",
        percent = 80
      }
    },
    collision_box = { { -2.2, -2.2 }, { 2.2, 2.2 } },
    selection_box = { { -2.5, -2.5 }, { 2.5, 2.5 } },
    drawing_box_vertical_extension = 0.7,
    effect_receiver = {
      base_effect = {
        productivity = 0.5
      }
    },
    graphics_set = {
      animation = {
        layers = {
          {
            filename = "__uluma-satellite__/graphics/entity/high-density-press/high-density-press-shadow.png",
            priority = "high",
            width = 768,
            height = 384,
            frame_count = 128,
            line_length = 8,
            animation_speed = 0.25,
            draw_as_shadow = true,
            scale = 0.355,
            shift = { 1.58, 0.38 }
          },
          {
            filename = "__uluma-satellite__/graphics/entity/high-density-press/high-density-press.png",
            priority = "high",
            width = 384,
            height = 384,
            frame_count = 128,
            line_length = 8,
            animation_speed = 0.25,
            scale = 0.43,
            shift = { 0, 0 }
          },
		  {
            filename = "__uluma-satellite__/graphics/entity/high-density-press/high-density-press-light-panel.png",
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
      },
      working_visualisations = {
        {
           effect = "uranium-glow",
          fadeout = true,
          apply_recipe_tint = "primary",
          light = { intensity = 0.2, size = 8.5, shift = { 0, 0 } }
        },
        {
          effect = "uranium-glow",
          fadeout = true,
          animation = {
            filename = "__uluma-satellite__/graphics/entity/high-density-press/high-density-press-light.png",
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
    },
    open_sound = {
      filename = "__uluma-satellite__/sounds/open-close/uluma-mashine-open.ogg",
      volume = 0.3
    },
    close_sound = {
      filename = "__uluma-satellite__/sounds/open-close/uluma-mashine-close.ogg",
      volume = 0.3
    },
    impact_category = "metal-large",
    working_sound = {
      sound = {
        filename = "__uluma-satellite__/sounds/entity/high-density-press.ogg",
        volume = 0.14
      },
      fade_in_ticks = 4,
      fade_out_ticks = 20
    },
    crafting_speed = 2.5,
    crafting_categories = { "uluma-high-pressure" },
    energy_source = {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 5 }
    },
    energy_usage = "1.2MW",
    module_slots = 4,
    allowed_effects = { "consumption", "speed", "productivity", "pollution", "quality" },

    water_reflection = {
      pictures = {
        filename = "__uluma-satellite__/graphics/entity/high-density-press/high-density-press-reflection.png",
        priority = "extra-high",
        width = 38,
        height = 38,
        shift = util.by_pixel(0, 60),
        variation_count = 1,
        scale = 4.6
      },
      rotate = false,
      orientation_to_variation = false
    }
  },
  {
    type = "thruster",
    name = "hydrogen-thruster",
    flags = { "placeable-neutral", "placeable-player", "player-creation", "not-rotatable" },
    icon = "__uluma-satellite__/graphics/icons/thruster.png",
    icon_size = 64,
    collision_box = { { -1.7, -2.2 }, { 1.7, 2.2 } },
    collision_mask = { layers = { item = true, object = true, train = true, is_lower_object = true, is_object = true } },
    selection_box = { { -2, -2.5 }, { 2, 5.5 } },
    tile_buildability_rules =
    {
      { area = { { -1.8, -2.3 }, { 1.8, 2.3 } }, required_tiles = { layers = { ground_tile = true } }, colliding_tiles = { layers = { empty_space = true } }, remove_on_collision = true },
      { area = { { -1.8, 2.7 }, { 1.8, 90.3 } }, required_tiles = { layers = { empty_space = true } }, remove_on_collision = true }
    },
    max_health = 750,
    minable = { mining_time = 0.1, result = "hydrogen-thruster" },
    fast_replaceable_group = "thruster",
    impact_category = "metal",
    surface_conditions =
    {
      {
        property = "pressure",
        min = 0,
        max = 0
      }
    },
    min_performance = { fluid_volume = 0.1, fluid_usage = 0.1, effectivity = 1 },
    max_performance = { fluid_volume = 0.8, fluid_usage = 2, effectivity = 0.51 },
    fuel_fluid_box =
    {
      filter = "metallic-hydrogen",
      production_type = "input",
      draw_only_when_connected = true,
      volume = 1000,
      pipe_connections =
      {
        { flow_direction = "input-output", direction = defines.direction.west, position = { -1.5, -2 }, enable_working_visualisations = { "pipe-4" } },
        { flow_direction = "input-output", direction = defines.direction.east, position = { 1.5, 0 }, enable_working_visualisations = { "pipe-2" } }
      }
    },
    oxidizer_fluid_box =
    {
      filter = "thruster-oxidizer",
      production_type = "input",
      draw_only_when_connected = true,
      volume = 1000,
      pipe_connections =
      {
        { flow_direction = "input-output", direction = defines.direction.east, position = { 1.5, -2 }, enable_working_visualisations = { "pipe-1" } },
        { flow_direction = "input-output", direction = defines.direction.west, position = { -1.5, 0 }, enable_working_visualisations = { "pipe-3" } }
      }
    },
    placeable_position_visualization =
    {
      filename = "__uluma-satellite__/graphics/icons/cursor-boxes-32x32.png",
      priority = "extra-high-no-scale",
      size = 64,
      scale = 0.5,
      x = 3 * 64
    },
    corpse = "thruster-remnants",
    dying_explosion = "thruster-explosion",
    graphics_set =
    {
      animation = util.sprite_load("__uluma-satellite__/graphics/entity/thruster/thruster",
                  {
                    animation_speed = 0.5,
                    frame_count = 64,
                    scale = 0.5,
                    shift = { 0, 3 }
                  }),

      integration_patch_render_layer = "floor",
      integration_patch = util.sprite_load("__uluma-satellite__/graphics/entity/thruster/thruster-bckg",
                          {
                            scale = 0.5,
                            shift = { 0, 3 }
                          }),

      working_visualisations =
      {
        {
          always_draw = true,
          name = "pipe-1",
          enabled_by_name = true,
          animation =
          {
            filename = "__uluma-satellite__/graphics/entity/thruster/thruster-pipe-connection-1.png",
            width = 384,
            height = 832,
            shift = util.by_pixel(0, 95),
            scale = 0.5
          }
        },
        {
          always_draw = true,
          name = "pipe-2",
          enabled_by_name = true,
          animation =
          {
            filename = "__uluma-satellite__/graphics/entity/thruster/thruster-pipe-connection-2.png",
            width = 384,
            height = 832,
            shift = util.by_pixel(0, 96),
            scale = 0.5
          }
        },
        {
          always_draw = true,
          name = "pipe-3",
          enabled_by_name = true,
          animation =
          {
            filename = "__uluma-satellite__/graphics/entity/thruster/thruster-pipe-connection-3.png",
            width = 384,
            height = 832,
            shift = util.by_pixel(0, 96),
            scale = 0.5
          }
        },
        {
          always_draw = true,
          name = "pipe-4",
          enabled_by_name = true,
          animation =
          {
            filename = "__uluma-satellite__/graphics/entity/thruster/thruster-pipe-connection-4.png",
            width = 384,
            height = 832,
            shift = util.by_pixel(0, 95),
            scale = 0.5
          }
        },
        {
          fadeout = true,
          animation = util.sprite_load("__uluma-satellite__/graphics/entity/thruster/thruster-light",
                      {
                        animation_speed = 0.5,
                        frame_count = 64,
                        blend_mode = "additive",
                        draw_as_glow = true,
                        scale = 0.5,
                        shift = { 0, 3 }
                      })
        }
      },
      flame_effect =
      {
        filename = "__uluma-satellite__/graphics/entity/thruster/thruster-flame.png",
        width = 384,
        height = 832
      },
      flame_position = { 0, 5.5 },
      flame_half_height = 0,
      flame_effect_height = 1000 / 32,
      flame_effect_width = 384 / 64,
      flame_effect_offset = 50 / 32
    },
    plumes =
    {
      render_box = { { -15, -10 }, { 15, 100 } },
      min_probability = 0.08,
      max_probability = 1,
      min_y_offset = -4,
      max_y_offset = 0,
      stateless_visualisations =
      {
        {
          offset_x = { -0.1, 0.1 },
          offset_y = { 10.5, 10.5 },
          offset_z = { 0.0, 0.0 },
          speed_x = { -0.014, 0.014 },
          speed_y = { 0.5, 0.7 },
          speed_z = { -0.014, 0.014 },
          probability = 0.3,
          count = 3,
          age_discrimination = -10,
          period = 200,
          fade_in_progress_duration = 0.25,
          fade_out_progress_duration = 0.6,
          spread_progress_duration = 0.375,
          begin_scale = 0.25,
          end_scale = 1.25,
          affected_by_wind = false,
          render_layer = "smoke",
          can_lay_on_the_ground = false,
          animation =
          {
            width = 253,
            height = 210,
            scale = 0.5,
            line_length = 8,
            frame_count = 60,
            shift = { 0, 0 },
            priority = "high",
            animation_speed = 0.25,
            tint = { r = 1, b = 0.95, g = 0.97, a = 0.5 },
            filename = "__uluma-satellite__/graphics/entity/thruster/thruster-smoke.png",
            flags = { "smoke" }
          }
        },
        {
          offset_x = { -0.2, 0.2 },
          offset_y = { 14.5, 14.5 },
          offset_z = { 0.0, 0.0 },
          speed_x = { -0.014, 0.014 },
          speed_y = { 0.55, 0.65 },
          speed_z = { -0.014, 0.014 },
          probability = 0.5,
          period = 60,
          age_discrimination = -6,
          fade_in_progress_duration = 0.5,
          fade_out_progress_duration = 0.5,
          begin_scale = 0.5,
          end_scale = 1.25,
          affected_by_wind = false,
          render_layer = "smoke",
          can_lay_on_the_ground = false,
          animation =
          {
            width = 2024 / 8,
            height = 1216 / 8,
            line_length = 8,
            frame_count = 60,
            shift = { 0, 0 },
            priority = "high",
            animation_speed = 0.25,
            tint = { r = 0.75, b = 0.75, g = 0.75, a = 1 },
            filename = "__uluma-satellite__/graphics/entity/thruster/thruster-smoke-glow.png",
            flags = { "smoke" },
            draw_as_glow = true
          }
        },
        {
          offset_x = { -0.25, 0.25 },
          offset_y = { 13.0, 13.0 },
          offset_z = { 0.0, 0.0 },
          speed_x = { -0.014, 0.014 },
          speed_y = { 0.5, 0.7 },
          speed_z = { -0.014, 0.014 },
          probability = 0.2,
          count = 2,
          period = 200,
          fade_in_progress_duration = 0.3,
          fade_out_progress_duration = 0.7,
          begin_scale = 0.5,
          end_scale = 3.0,
          affected_by_wind = false,
          render_layer = "smoke",
          can_lay_on_the_ground = false,
          animation =
          {
            width = 253,
            height = 210,
            line_length = 8,
            frame_count = 60,
            shift = { 0, 0 },
            priority = "high",
            animation_speed = 0.1,
            tint = { r = 1, b = 0.95, g = 0.97, a = 1.0 },
            filename = "__uluma-satellite__/graphics/entity/thruster/thruster-smoke.png",
            flags = { "smoke" }
          }
        }
      }
    },
    damaged_trigger_effect = hit_effects.entity(),
    open_sound = sounds.machine_open,
    close_sound = sounds.machine_close,
    working_sound =
    {
      main_sounds =
      {
        {
          sound =
          {
            filename = "__uluma-satellite__/sounds/entity/platform-thruster/thruster-burner.ogg",
            volume = 0.3,
            speed_smoothing_window_size = 60,
            advanced_volume_control = { attenuation = "exponential" },
            audible_distance_modifier = 0.8
          },
          match_volume_to_activity = true,
          activity_to_volume_modifiers = { multiplier = 2.0 },
          match_speed_to_activity = true,
          activity_to_speed_modifiers = { multiplier = 1.2 }
        }
      },
      max_sounds_per_prototype = 2,
      use_doppler_shift = false,
      extra_sounds_ignore_limit = true
    }
  }
})