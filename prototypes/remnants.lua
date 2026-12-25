require("util")

local remnants = {
  {
    type = "corpse",
    name = "high-density-press-remnants",
    icon = "__uluma-satellite__/graphics/icons/high-density-press.png",
    hidden_in_factoriopedia = true,
    subgroup = "production-machine-remnants",
    flags = { "placeable-neutral", "not-on-map" },
    order = "a-a-a",
    selection_box = { { -2.5, -2.5 }, { 2.5, 2.5 } },
    selectable_in_game = false,
    time_before_removed = 60 * 60 * 15, -- 15 хвилин
    expires = false,
    final_render_layer = "remnants",
    remove_on_tile_placement = false,
    animation = {
      filename = "__uluma-satellite__/graphics/entity/high-density-press/high-density-press-remnants.png",
      line_length = 1,
      width = 384,
      height = 384,
      direction_count = 1,
      shift = { 0, -0.15 },
      scale = 0.44
    }
  }
}

for _, remnant in pairs(remnants) do
  if not remnant.localised_name then
    local name = remnant.name
    if name:find("%-remnants") then
      remnant.localised_name = { "remnant-name", { "entity-name." .. name:gsub("%-remnants", "") } }
    end
  end
end

data:extend(remnants)