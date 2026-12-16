-- Skyborne Elf: refined, aristocratic, never slangy; no contractions. Thick: Thalassian touches and open disdain.
-- Lore basis: Quel'Thalas court speech. Thalassian is kept to the few well-known words (Quel'Thalas, Anar'alah belore).
local _, ns = ...
local E = ns.Engine

local normal = E.Compile({
  { "hello there", "greetings" }, { "hello", "greetings" }, { "hi", "greetings" }, { "hey", "greetings" },
  { "goodbye", "until we meet again" }, { "farewell", "until we meet again" },
  { "thank you", { "my thanks", "I am obliged" } }, { "thanks", { "my thanks", "I am obliged" } },
  { "sorry", "my apologies" }, { "please", "if you would", chance = 0.5 },
  { "yes", { "indeed", "certainly" } },
  { "great", "splendid" }, { "awesome", "magnificent" }, { "amazing", "remarkable" }, { "cool", "rather impressive" },
  { "bad", "dreadful" }, { "stupid", "foolish" }, { "dumb", "foolish" },
  { "really", "truly" }, { "very", "most" }, { "wait", "one moment" }, { "hurry", "make haste" },
  { "kill", "dispatch" }, { "guys", "friends" }, { "dude", "my good fellow" },
  { "i think", "I believe" }, { "maybe", "perhaps" }, { "a lot of", "a great deal of" },
  { "lots of", "a great many" },
})

local thick = E.Compile({
  { "humans", "the short-lived" }, { "human", "short-lived one" }, { "orcs", "brutes" },
  { "home", "Quel'Thalas" }, { "magic", "the arcane" }, { "dear", "darling" }, { "friend", "dear friend" },
})

local closers = { "Anar'alah belore.", "Do try to keep up.", "Naturally.", "I trust that is clear." }

ns.RegisterRace({
  key = "skyborne", label = "Skyborne Elf", raceTokens = { "BloodElf", "Skyborne" }, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    if level == "thick" then s = E.Apply(s, thick) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" then
      if math.random() < 0.35 then s = E.Pick({ "Ah.", "Hmm.", "Honestly." }) .. " " .. s end
      if math.random() < 0.4 and not s:find("belore") then
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(closers)
      end
    end
    return s
  end,
})
