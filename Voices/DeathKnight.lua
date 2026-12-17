-- Death Knight: a class voice (not a race), available to any Horde death knight regardless
-- of race. Cold, clipped, soldier-of-the-Scourge-turned-free speech. Normal: grim vocabulary.
-- Thick: minimal pronouns, flat affect, like a report given without feeling.
local _, ns = ...
local E = ns.Loom

local normal = E.Compile({
  { "hello there", "The cold greets you" }, { "hello", "The cold greets you" }, { "hi", "Hm" },
  { "greetings", "The cold greets you" }, { "goodbye", "Until the frost calls" }, { "farewell", "Until the frost calls" },
  { "bye", "Until the frost calls" },
  { "how are you", { "standing, as always", "the cold does not bother me", "functional", "well enough", "unbroken, as ever" } },
  { "how are you today", { "standing today, as always", "the cold does not bother me today", "functional today", "well enough today", "unbroken today, as ever" } },
  { "how are you doing", { "standing, as always", "the cold does not bother me", "functional", "well enough", "unbroken, as ever" } },
  { "how's it going", { "standing, as always", "the cold does not bother me", "functional", "well enough", "unbroken, as ever" } },
  { "what's up", { "state your business", "what do you require", "speak", "what is it", "name your purpose" } },
  { "what is up", { "state your business", "what do you require", "speak", "what is it", "name your purpose" } },
  { "nice to meet you", { "acknowledged", "well met, soldier", "another hand, good", "noted", "welcome to the line" } },
  { "pleased to meet you", { "acknowledged", "well met, soldier", "another hand, good", "noted", "welcome to the line" } },
  { "my name is", { "designation", "I am called", "name on record", "I answer to", "call me" } },
  { "yes", "confirmed" }, { "aye", "confirmed" }, { "ok", "acknowledged" }, { "okay", "acknowledged" },
  { "very well", "acknowledged" }, { "alright", "acknowledged" }, { "all right", "acknowledged" },
  { "sure", "confirmed" }, { "indeed", "confirmed" }, { "no", "denied" },
  { "thank you", "noted, with thanks" }, { "thanks", "noted, with thanks" },
  { "sorry", "an error, corrected" }, { "my apologies", "an error, corrected" },
  { "good luck", "may the frost favor you" }, { "see you later", "until we meet again, living or not" },
  { "wow", "how curious" }, { "ha", "heh" }, { "ha ha", "heh" }, { "heh", "heh" },
  { "friend", "comrade" }, { "friends", "comrades" }, { "enemy", "the condemned" }, { "enemies", "the condemned" },
  { "everyone", "all present" }, { "people", "the living" }, { "home", "the hold" }, { "house", "the hold" },
  { "fast", "efficient" }, { "quickly", "efficiently" }, { "run", "advance" }, { "fight", "engage" },
  { "kill", "end" }, { "angry", "cold" }, { "mad", "cold" }, { "happy", "satisfied" },
  { "tired", "worn, but functional" }, { "weary", "worn, but functional" }, { "gold", "resources" }, { "money", "resources" },
  { "hurry", "with haste" }, { "afraid", "wary" }, { "scared", "wary" },
})

local thick = E.Compile({
  { "i am", "" }, { "i will", "will" }, { "i would", "would" }, { "i think", "assess" },
  { "please", "" }, { "really", "" }, { "just", "" }, { "that is", "that's" }, { "it is", "it's" },
})

local function terse(s, chance)
  local lead, rest = s:match("^(%a+)%s+(%a.*)$")
  if not lead then return s end
  local ll = lead:lower()
  if (ll == "i" or ll == "we") and math.random() < chance then
    return rest:sub(1, 1):upper() .. rest:sub(2)
  end
  return s
end

ns.RegisterVoice({
  key = "deathknight", label = "Death Knight", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("deathknight"))
    if level == "thick" then
      s = E.Apply(s, thick)
      if ctx.extras then s = terse(s, 0.3) end
    end
    s = E.Tidy(s)
    return s
  end,
})
