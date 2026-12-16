-- Orc: blunt, short, no softening. Thick: grunts, with Orcish words.
local _, ns = ...
local E = ns.Engine

local normal = E.Compile({
  { "hello there", "Throm-ka" }, { "hello", "Throm-ka" }, { "hi", "Throm-ka" }, { "greetings", "Throm-ka" },
  { "well met", "Throm-ka" },
  { "thank you very much", "Aka'magosh" }, { "thank you", { "Aka'magosh", "my thanks" } },
  { "thanks", { "Aka'magosh", "my thanks" } },
  { "for the horde", "Lok'tar ogar" },
  { "goodbye", "Lok'tar" }, { "farewell", "Lok'tar" },
  { "please", "" }, { "kindly", "" }, { "just", "" }, { "really", "" }, { "very", "" }, { "quite", "" },
  { "would you mind", "you mind" }, { "would you like", "you want" }, { "could you", "can you" },
  { "perhaps", "maybe" }, { "wonderful", "good" }, { "lovely", "good" }, { "nice", "good" },
  { "a lot of", "much" }, { "the", "", chance = 0.35 }, { "a", "", chance = 0.25 },
  { "friend", "friend" }, { "yes", { "yes", "zug zug" } },
})

local thick = E.Compile({
  { "i am", "me" }, { "i will", "me" }, { "i have", "me have" }, { "i would", "me" }, { "i", "me" },
  { "my", "me" }, { "you are", "you" }, { "we are", "we" }, { "they are", "they" }, { "it is", "it" },
  { "he is", "he" }, { "she is", "she" }, { "do not", "no" }, { "does not", "no" }, { "did not", "no" },
  { "is not", "no" }, { "are not", "no" }, { "cannot", "no can" }, { "will not", "no" },
  { "going to", "go to" }, { "want to", "want" }, { "have to", "must" }, { "should", "must" },
  { "and", "." }, { "the", "" }, { "a", "" }, { "an", "" }, { "some", "" },
  { "human", "pinkskin" }, { "humans", "pinkskins" }, { "food", "meat" }, { "gold", "gold" },
  { "ale", "grog" }, { "drink", "grog" }, { "weak", "puny" }, { "small", "puny" }, { "little", "puny" },
  { "kill", "smash" }, { "attack", "smash" }, { "defeat", "smash" }, { "enemy", "foe" }, { "enemies", "foes" },
  { "fool", "peon" }, { "idiot", "peon" }, { "strong", "mighty" }, { "great", "mighty" },
  { "run", "kagh" }, { "yes", "zug zug" }, { "friend", "clanmate" },
})

local closers = {
  thanks = { "Aka'magosh." }, fight = { "Lok'tar ogar!", "Blood and thunder!", "For the Horde!" },
  ask = { "Dabu?", "Zug zug?" }, any = { "Lok'tar!", "Zug zug.", "Dabu." },
}
local openers = { "Hrm.", "Hmph.", "Bah." }

local function mood(s)
  local l = s:lower()
  if l:find("aka'magosh") or l:find("thank") then return "thanks" end
  if l:find("fight") or l:find("kill") or l:find("war") or l:find("smash") or l:find("horde") or l:find("battle") then return "fight" end
  if l:find("%?$") then return "ask" end
  return "any"
end

ns.RegisterRace({
  key = "orc", label = "Orc", raceTokens = { "Orc" }, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    if level == "thick" then
      s = E.Apply(s, thick)
      s = s:gsub(",", ".")
    end
    s = E.Tidy(s)
    if ctx.extras then
      local chance = level == "thick" and 0.5 or 0.3
      if math.random() < chance and not s:find("Lok'tar") and not s:find("Aka'magosh") then
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(closers[mood(s)])
      end
      if level == "thick" and math.random() < 0.3 and not s:find("^Throm") then s = E.Pick(openers) .. " " .. s end
    end
    return s
  end,
})
