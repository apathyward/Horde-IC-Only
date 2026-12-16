-- Travel form for skyborne elves: a chicken. Cluck-heavy, easily startled, obsessed with grain.
local _, ns = ...
local E = ns.Loom

local words = E.Compile({
  { "hello", { "bawk", "cluck-cluck" } }, { "hi", "bawk" }, { "yes", "cluck" }, { "no", "bawk-bawk, no" },
  { "friend", "flockmate" }, { "friends", "flockmates" }, { "food", "grain" }, { "hungry", "peckish" },
  { "good", "egg-cellent" }, { "great", "egg-cellent" }, { "bad", "fowl" }, { "terrible", "fowl" },
  { "run", "scratch" }, { "hurry", "flap along" }, { "scared", "ruffled" }, { "afraid", "ruffled" },
  { "angry", "ruffled" }, { "fox", "fox!" }, { "enemy", "fox" }, { "enemies", "foxes" },
  { "home", "coop" }, { "house", "coop" }, { "bed", "nest" }, { "sleep", "roost" }, { "tired", "ready to roost" },
})

local function peck(w)
  if #w < 4 or math.random() > 0.1 then return nil end
  return w:sub(1, 1) .. "-" .. w:sub(1, 1):lower() .. w:sub(2)
end

local lines = {
  ["!"] = { "BAWK!", "BA-GAWK!", "*flaps wildly*" },
  ["?"] = { "Bawk?", "*tilts head*" },
  ["."] = { "Cluck.", "Bawk.", "*pecks the ground*", "*ruffles feathers*", "Buk-buk-bukaw." },
}

ns.RegisterVoice({
  key = "chicken", label = "Chicken (travel form)", raceTokens = {}, levels = { "normal" },
  translate = function(text, _, ctx)
    local s = E.Apply(text, words)
    s = E.MapWords(s, peck)
    s = E.Tidy(s)
    if ctx.extras then
      if math.random() < 0.25 then s = E.Pick({ "Bawk!", "Cluck." }) .. " " .. s end
      if math.random() < 0.65 then
        local mark = s:match("([%.!%?])[\"']?$") or "."
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(lines[mark])
      end
    end
    return s
  end,
})
