-- Tauren: calm, unhurried, full sentences, Earth Mother. Thick: Taur-ahe and the elders' pauses.
local _, ns = ...
local E = ns.Engine

local normal = E.Compile({
  { "hello there", "greetings" }, { "hello", "greetings" }, { "hi", "greetings" }, { "hey", "greetings" },
  { "goodbye", "walk with the Earth Mother" }, { "farewell", "walk with the Earth Mother" },
  { "thank you very much", "you honor me" }, { "thank you", { "my thanks", "I thank you" } },
  { "thanks", "my thanks" }, { "good luck", "may the winds be at your back" },
  { "hurry up", "make haste" }, { "hurry", "make haste" },
  { "years", "winters" }, { "year", "winter" }, { "months", "moons" }, { "month", "moon" },
  { "horse", "kodo" }, { "horses", "kodos" }, { "family", "tribe" }, { "awesome", "wondrous" },
  { "amazing", "wondrous" }, { "dude", "friend" }, { "buddy", "friend" }, { "mate", "friend" },
  { "oh my god", "by the Earth Mother" }, { "good heavens", "by the Earth Mother" },
  { "they say", "the elders say", chance = 0.4 },
})

local thick = E.Compile({
  { "thank you so much", "nechi owachi" }, { "thank you", "nechi owachi" }, { "thanks", "nechi owachi" },
  { "farewell", "ish-ne-alo por-ah" }, { "goodbye", "ish-ne-alo por-ah" },
  { "so be it", "theia-shoush ahmen" }, { "very well", "aho" }, { "yes", { "yes", "aho" } },
  { "the sun", "An'she" }, { "the moon", "Mu'sha" }, { "today", "this sun" }, { "tomorrow", "the next sun" },
  { "yesterday", "the last sun" }, { "days", "suns" }, { "tonight", "this night" },
  { "i think", { "I believe", "my heart tells me" } }, { "quickly", "swiftly" }, { "really", "truly", chance = 0.5 },
})

local closers = {
  thanks = { "The Earth Mother smiles on you.", "You honor me." },
  fight = { "May the ancestors guide your hand.", "The Earth Mother is with us." },
  any = { "Walk with the Earth Mother.", "The winds have spoken." },
}

-- One comma becomes a thinking pause.
local function pause(s)
  local spots = {}
  for a, b in s:gmatch("(),%s+()") do spots[#spots + 1] = { a, b } end
  if #spots == 0 then return s end
  local p = E.Pick(spots)
  return s:sub(1, p[1] - 1) .. "... " .. s:sub(p[2])
end

ns.RegisterRace({
  key = "tauren", label = "Tauren", raceTokens = { "Tauren" }, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    if level == "thick" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    if level == "thick" and ctx.extras and math.random() < 0.5 then s = pause(s) end
    s = E.Tidy(s)
    if ctx.extras and not s:find("%?$") and math.random() < (level == "thick" and 0.5 or 0.3) then
      local l = s:lower()
      if not (l:find("earth mother") or l:find("winds") or l:find("ancestors")) then
        local k = l:find("thank") and "thanks" or (l:find("fight") or l:find("kill") or l:find("war")) and "fight" or "any"
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(closers[k])
      end
    end
    return s
  end,
})
