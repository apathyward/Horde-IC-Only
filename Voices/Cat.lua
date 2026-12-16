-- Cat form: sleek, curious, a little superior. Thick purrs, rolls its r's and drags its s's.
local _, ns = ...
local E = ns.Loom

local normal = E.Compile({
  { "hello", { "mrrp", "mrrow" } }, { "hi", { "mrrp", "mrrow" } }, { "hey", "mrrp" },
  { "thank you", "mrrp, thank you" }, { "thanks", "mrrp, thanks" },
  { "friend", "packmate" }, { "friends", "packmates" }, { "enemy", "prey" }, { "enemies", "prey" },
  { "fight", "hunt" }, { "kill", "pounce on" }, { "run", "dash" }, { "sleep", "nap" }, { "tired", "sleepy" },
  { "food", "meal" }, { "stupid", "clumsy" }, { "boring", "dull" }, { "quickly", "swiftly" },
  { "quiet", "silent" }, { "sneak", "stalk" }, { "afraid", "wary" }, { "scared", "wary" },
})

local thick = E.Compile({
  { "yes", "yesss" }, { "so", "sooo" }, { "please", "pleeease" }, { "no", "nooo" }, { "mine", "mine, all mine" },
  { "love", "purr for" }, { "like", "purr for", chance = 0.4 }, { "good", "purrfect", chance = 0.5 },
  { "perfect", "purrfect" },
})

local function roll(w, chance)
  if #w < 4 or math.random() > chance then return nil end
  return (w:gsub("([^rR])([rR])([^rR])", "%1%2%2%3", 1))
end

local lines = {
  ["!"] = { "Hsss!", "Mrrow!", "Rrrow!" },
  ["?"] = { "Mrrow?", "Mew?", "Mrrp?" },
  ["."] = { "*purr*", "Mrrp.", "*flicks tail*", "Mew.", "*slow blink*" },
}

ns.RegisterVoice({
  key = "cat", label = "Cat form", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, normal)
    local isThick = level == "thick"
    if isThick then s = E.Apply(s, thick) end
    s = E.MapWords(s, function(w) return roll(w, isThick and 0.4 or 0.08) end)
    s = E.Tidy(s)
    if ctx.extras then
      if isThick and math.random() < 0.3 then s = E.Pick({ "Mrrow.", "Mrrp.", "Prrr." }) .. " " .. s end
      if math.random() < (isThick and 0.7 or 0.35) then
        local mark = s:match("([%.!%?])[\"']?$") or "."
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(lines[mark])
      end
    end
    return s
  end,
})
