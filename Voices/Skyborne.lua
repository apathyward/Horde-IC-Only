-- Skyborne Elf: refined, aristocratic, never slangy; no contractions. Words are swapped for more elevated ones.
-- Normal: courtly wording. Thick: "shall", "wish", "require", open disdain and a few Thalassian words.
-- Thalassian is kept to the few well-known words (Quel'Thalas, Anar'alah belore, Dath'Remar).
local _, ns = ...
local E = ns.Loom

local normal = E.Compile({
  { "hello there", "greetings" }, { "hello", "greetings" }, { "hi", "greetings" }, { "hey", "greetings" },
  { "goodbye", "until we meet again" }, { "farewell", "until we meet again" }, { "bye", "until we meet again" },
  { "thank you", { "my thanks", "I am obliged" } }, { "thanks", { "my thanks", "I am obliged" } },
  { "sorry", "my apologies" }, { "please", "if you would", chance = 0.5 },
  { "yes", { "indeed", "certainly" } }, { "aye", { "indeed", "certainly" } }, { "no problem", "not at all" },
  { "no", "I think not", chance = 0.3 },
  { "very well", "quite so" }, { "ok", "quite so" }, { "okay", "quite so" }, { "alright", "quite so" },
  { "sure", "of course" },
  { "ha", "how amusing" }, { "ha ha", "how amusing" }, { "hah", "amusing" }, { "heh", "amusing" },
  { "great", "splendid" }, { "awesome", "magnificent" }, { "amazing", "remarkable" }, { "cool", "rather impressive" },
  { "wow", "remarkable" }, { "nice", "pleasant" }, { "pretty", "exquisite" }, { "beautiful", "exquisite" },
  { "bad", "dreadful" }, { "stupid", "foolish" }, { "dumb", "foolish" }, { "idiot", "buffoon" },
  { "boring", "tedious" }, { "annoying", "tiresome" }, { "ugly", "unsightly" }, { "weird", "peculiar" },
  { "rude", "ill-mannered" }, { "cheap", "paltry" }, { "gross", "distasteful" }, { "tired", "drained" },
  { "really", "truly" }, { "very", "most" }, { "wait", "one moment" }, { "hurry", "make haste" },
  { "kill", "dispatch" }, { "guys", "friends" }, { "dude", "my good fellow" },
  { "i think", "I believe" }, { "maybe", "perhaps" }, { "a lot of", "a great deal of" },
  { "lots of", "a great many" }, { "friend", "friend" },
})

local thick = E.Compile({
  { "i will", "I shall" }, { "we will", "we shall" }, { "i want to", "I wish to" }, { "want to", "wish to" },
  { "i want", "I desire" }, { "i need", "I require" }, { "need to", "must" }, { "need", "require" },
  { "have to", "must" }, { "can you", "might you" }, { "can i", "may I" },
  { "could you", "would you be so kind as to" }, { "try", "endeavor" }, { "help", "assist" },
  { "buy", "procure" }, { "idea", "notion" },
  { "goodbye", "Anar'alah belore" }, { "farewell", "Anar'alah belore" }, { "until we meet again", "Anar'alah belore" },
  { "humans", "the short-lived" }, { "human", "short-lived one" },
  { "home", "Quel'Thalas" }, { "magic", "the arcane" }, { "mana", "arcane essence" }, { "dear", "darling" },
  { "friend", "dear friend" }, { "friends", "dear friends" },
  { "ugh", "tsk" }, { "problem", "inconvenience" }, { "job", "occupation" },
})

local openers = { "Ah.", "Hmm.", "Honestly." }

ns.RegisterVoice({
  key = "skyborne", label = "Skyborne Elf", raceTokens = { "BloodElf", "Skyborne" }, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    if level == "thick" then s = E.Apply(s, thick) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" and math.random() < 0.15 then s = E.Pick(openers) .. " " .. s end
    return s
  end,
})
