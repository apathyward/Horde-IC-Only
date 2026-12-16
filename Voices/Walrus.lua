-- Aquatic form: a walrus. Slow, heavy, content, fond of fish and cold water.
local _, ns = ...
local E = ns.Loom

local words = E.Compile({
  { "hello", { "hoooorf", "orrk" } }, { "hi", "orrk" }, { "yes", "orrk" }, { "no", "hooorf, no" },
  { "friend", "pod-mate" }, { "friends", "pod-mates" }, { "water", "sea" }, { "swim", "glide" },
  { "fish", "tasty fish" }, { "food", "fish" }, { "hungry", "hungry for fish" }, { "cold", "pleasantly chilly" },
  { "hurry", "mosey" }, { "fast", "slow" }, { "quickly", "slowly" }, { "enemy", "land-walker" },
  { "enemies", "land-walkers" }, { "fight", "bellow" }, { "tired", "heavy" }, { "sleep", "float" },
})

local function stretch(w)
  if #w < 4 or math.random() > 0.15 then return nil end
  return (w:gsub("([oO])", "%1%1", 1))
end

local lines = {
  ["!"] = { "ORRK!", "*bellows*", "*slaps flippers*" },
  ["?"] = { "Orrk?", "*tilts tusks*" },
  ["."] = { "Orrk.", "*blubbers contentedly*", "*splash*", "Hoooorf.", "*rolls onto ice*" },
}

ns.RegisterVoice({
  key = "walrus", label = "Walrus (aquatic form)", raceTokens = {}, levels = { "normal" },
  translate = function(text, _, ctx)
    local s = E.Apply(text, words)
    s = E.MapWords(s, stretch)
    s = E.Tidy(s)
    if ctx.extras and math.random() < 0.6 then
      local mark = s:match("([%.!%?])[\"']?$") or "."
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(lines[mark])
    end
    return s
  end,
})
