local menu_simulations = {}

menu_simulations.nauvis_uranium_processing =
{
  checkboard = false,
  save = "__uluma-satellite__/menu-simulations/menu-simulation-uranium-processing.zip",
  length = 60 * 16,
  init =
  [[
    local surface = game.surfaces.nauvis or game.surfaces[1]
    if not surface then return end

    game.simulation.camera_surface_index = surface.index
    local logo = surface.find_entities_filtered{name = "factorio-logo-11tiles", limit = 1}[1]
    game.simulation.camera_position = logo and {logo.position.x, logo.position.y + 9.75} or {0, 0}
    game.simulation.camera_zoom = 1.0
    game.tick_paused = false
    surface.daytime = 0.5
    surface.freeze_daytime = true
  ]]
}

menu_simulations.uluma_press_processing =
{
  checkboard = false,
  save = "__uluma-satellite__/menu-simulations/menu-simulation-press-processing.zip",
  length = 60 * 30,
  init =
  [[
    local surface = game.surfaces["uluma"] or game.surfaces.nauvis or game.surfaces[1]
    if not surface then return end

    game.simulation.camera_surface_index = surface.index
    local logo = surface.find_entities_filtered{name = "factorio-logo-11tiles", limit = 1}[1]
    game.simulation.camera_position = logo and {logo.position.x, logo.position.y + 9.75} or {0, 0}
    game.simulation.camera_zoom = 1.0
    game.tick_paused = false
    surface.daytime = 0.5
    surface.freeze_daytime = true
  ]]
}

return menu_simulations
