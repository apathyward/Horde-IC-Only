-- Paladin: a class voice (not a race), available to any Horde paladin regardless of race.
-- Formal, devout, Light-themed speech. Normal: courteous vocabulary. Thick: devout phrasing
-- with an occasional "by the Light" preface.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "The Light's greetings", "Well met", "Light be with you", "The Light shines on our meeting" }
local greetBye = { "The Light guide you", "Walk in the Light", "Light protect you" }
local greetMorning, greetEvening, greetNight = { "The Light rises with the sun; good morning" }, { "Good evening. The Light does not set" }, { "Rest in the Light", "Good night. The Light keeps watch" }
local greetWhatNews = { "what troubles you", "how may I serve", "speak, and be heard", "what do you ask of me", "what weighs on you" }
local normal = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "The Light's greetings" }, { "hello", "The Light's greetings" }, { "hi", "Well met" },
  { "greetings", "The Light's greetings" }, { "goodbye", "The Light guide you" }, { "farewell", "The Light guide you" },
  { "bye", "The Light guide you" },
  { "how are you", { "steady in the Light", "well and resolved", "at peace, and you", "firm in faith", "well, thank the Light" } },
  { "how are you today", { "steady in the Light today", "well and resolved today", "at peace today, and you", "firm in faith today", "well today, thank the Light" } },
  { "how are you doing", { "steady in the Light", "well and resolved", "at peace, and you", "firm in faith", "well, thank the Light" } },
  { "how's it going", { "steady in the Light", "well and resolved", "at peace, and you", "firm in faith", "well, thank the Light" } },
  { "what's up", { "what troubles you", "how may I serve", "speak, and be heard", "what do you ask of me", "what weighs on you" } },
  { "what is up", { "what troubles you", "how may I serve", "speak, and be heard", "what do you ask of me", "what weighs on you" } },
  { "nice to meet you", { "the Light smiles on this meeting", "well met, and blessed", "an honor to stand with you", "the Light welcomes you", "glad to know you" } },
  { "pleased to meet you", { "the Light smiles on this meeting", "well met, and blessed", "an honor to stand with you", "the Light welcomes you", "glad to know you" } },
  { "my name is", { "I am known as", "the Light calls me", "my name, by the Light, is", "I go by", "call me" } },
  { "yes", "aye" }, { "aye", "aye" }, { "ok", "so be it" }, { "okay", "so be it" }, { "very well", "so be it" },
  { "alright", "so be it" }, { "all right", "so be it" }, { "sure", "gladly" }, { "indeed", "truly" }, { "no", "I must refuse" },
  { "thank you", "the Light thanks you" }, { "thanks", "the Light thanks you" },
  { "sorry", "forgive me" }, { "my apologies", "forgive me" },
  { "good luck", "may the Light shield you" }, { "see you later", "until the Light brings us together again" },
  { "wow", "by the Light" }, { "ha", "ha" }, { "ha ha", "ha ha" }, { "heh", "heh" },
  { "friend", "ally" }, { "friends", "allies" }, { "enemy", "the unjust" }, { "enemies", "the unjust" },
  { "everyone", "all here" }, { "people", "the faithful" }, { "home", "the sanctuary" }, { "house", "the sanctuary" },
  { "fast", "swift" }, { "quickly", "swiftly" }, { "run", "make haste" }, { "fight", "stand for justice" },
  { "kill", "end" }, { "angry", "righteously angered" }, { "mad", "righteously angered" }, { "happy", "blessed" },
  { "tired", "weary in body, not in faith" }, { "weary", "weary in body, not in faith" },
  { "gold", "offerings" }, { "money", "offerings" }, { "hurry", "with haste, now" },
  { "afraid", "uneasy" }, { "scared", "uneasy" },
})

local thick = E.Compile({
  { "i am", "I am, by the Light," }, { "i will", "I shall" }, { "i would", "I shall" }, { "i think", "I believe" },
  { "please", "if the Light wills it" }, { "would you", "would you kindly" },
  { "going to", "shall" }, { "want to", "wish to" },
})

local preface = { "By the Light,", "The Light wills it:", "In the Light's name,", "As the Sunwalkers teach," }

-- Devout and formal: questions are asked gently, exclamations are blessed, suggestions are counsel.
local sentenceStyles = {
  question = { lead = { "Speak, and be heard:", "Tell me," }, chance = 0.25 },
  exclamation = { tail = { "The Light be praised!", "By the Light's grace!" }, chance = 0.2 },
  suggestive = { lead = { "I counsel that we", "Let us, in the Light," }, chance = 0.25 },
}

ns.RegisterVoice({
  key = "paladin", label = "Paladin", kind = "class", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("paladin"))
    if level == "thick" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" and math.random() < 0.15 then
      s = E.Pick(preface) .. " " .. s:sub(1, 1):lower() .. s:sub(2)
    end
    return s
  end,
})
