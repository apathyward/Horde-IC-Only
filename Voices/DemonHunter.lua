-- Demon Hunter: a class voice (not a race), available to any Horde demon hunter regardless
-- of race. Fel-sighted, zealous, vengeance-themed speech. Normal: fel vocabulary.
-- Thick: more intense, clipped and urgent.
local _, ns = ...
local E = ns.Loom

local normal = E.Compile({
  { "hello there", "The Hunt greets you" }, { "hello", "The Hunt greets you" }, { "hi", "Well met" },
  { "greetings", "The Hunt greets you" }, { "goodbye", "The Hunt calls" }, { "farewell", "The Hunt calls" }, { "bye", "The Hunt calls" },
  { "how are you", { "fel-sighted and ready", "burning steady", "fit for the Hunt", "well, and you", "sharp-eyed, as ever" } },
  { "how are you today", { "fel-sighted and ready today", "burning steady today", "fit for the Hunt today", "well today, and you", "sharp-eyed today, as ever" } },
  { "how are you doing", { "fel-sighted and ready", "burning steady", "fit for the Hunt", "well, and you", "sharp-eyed, as ever" } },
  { "how's it going", { "fel-sighted and ready", "burning steady", "fit for the Hunt", "well, and you", "sharp-eyed, as ever" } },
  { "what's up", { "what does the Hunt demand", "what have you seen", "speak quickly", "what is the quarry", "what stirs the fel" } },
  { "what is up", { "what does the Hunt demand", "what have you seen", "speak quickly", "what is the quarry", "what stirs the fel" } },
  { "nice to meet you", { "good, another blade for the Hunt", "well met, Illidari", "the Hunt welcomes you", "glad to stand with you", "another hunter, good" } },
  { "pleased to meet you", { "good, another blade for the Hunt", "well met, Illidari", "the Hunt welcomes you", "glad to stand with you", "another hunter, good" } },
  { "my name is", { "the Hunt knows me as", "I am called", "name's", "I go by", "call me" } },
  { "yes", "by the Hunt, yes" }, { "aye", "by the Hunt, yes" }, { "ok", "done" }, { "okay", "done" },
  { "very well", "so be it" }, { "alright", "done" }, { "all right", "done" },
  { "sure", "aye" }, { "indeed", "aye" }, { "no", "never" },
  { "thank you", "much obliged" }, { "thanks", "much obliged" },
  { "sorry", "my error" }, { "my apologies", "my error" },
  { "good luck", "hunt well" }, { "see you later", "until the Hunt calls again" },
  { "wow", "by the fel" }, { "ha", "hah" }, { "ha ha", "hah" }, { "heh", "hah" },
  { "friend", "fellow hunter" }, { "friends", "fellow hunters" }, { "enemy", "quarry" }, { "enemies", "quarry" },
  { "everyone", "all the Illidari" }, { "people", "hunters" }, { "home", "the Hunt's camp" }, { "house", "the Hunt's camp" },
  { "fast", "fel-swift" }, { "quickly", "fel-swift" }, { "run", "give chase" }, { "fight", "unleash the fel" },
  { "kill", "end the hunt" }, { "angry", "burning" }, { "mad", "burning" }, { "happy", "sated" },
  { "tired", "fel-worn" }, { "weary", "fel-worn" }, { "gold", "spoils" }, { "money", "spoils" },
  { "hurry", "move, the Hunt waits for no one" }, { "afraid", "on guard" }, { "scared", "on guard" },
})

local thick = E.Compile({
  { "i am", "" }, { "i will", "will" }, { "i would", "would" }, { "i think", "I sense" },
  { "please", "" }, { "really", "" }, { "just", "" }, { "that is", "that's" }, { "it is", "it's" },
})

ns.RegisterVoice({
  key = "demonhunter", label = "Demon Hunter", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("demonhunter"))
    if level == "thick" then
      s = E.Apply(s, thick)
      s = s:gsub("%.$", "!")
    end
    s = E.Tidy(s)
    return s
  end,
})
