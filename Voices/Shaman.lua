-- Shaman (class voice): elemental speech -- earth, fire, wind, water, and the ancestors broadly.
-- This is distinct from the Ghost Wolf form voice, which is specifically wind-and-wolf spirit
-- speech used only while shapeshifted; this one is the shaman's everyday, un-shifted voice.
-- Normal: elemental vocabulary. Thick: leans harder on totem/ancestor imagery.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "The elements greet you", "Well met", "The spirits are with you", "The winds bring you well" }
local greetBye = { "Walk with the elements", "The earth hold you", "May the winds guide you" }
local greetMorning, greetEvening, greetNight = { "Good morning. The fire spirit wakes" }, { "Good evening. The earth settles" }, { "Good night. The ancestors watch", "Rest. The spirits keep the fire" }
local greetWhatNews = { "what do the elements say", "what troubles the spirits", "speak, what is wrong", "what do you need of me", "what stirs" }
local normal = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "The elements greet you" }, { "hello", "The elements greet you" }, { "hi", "Well met" },
  { "greetings", "The elements greet you" }, { "goodbye", "Walk with the elements" }, { "farewell", "Walk with the elements" },
  { "bye", "Walk with the elements" },
  { "how are you", { "balanced, as the elements teach", "steady as earth", "well, the spirits are calm", "fine, and you", "at peace with the elements" } },
  { "how are you today", { "balanced today, as the elements teach", "steady as earth today", "well today, the spirits are calm", "fine today, and you", "at peace with the elements today" } },
  { "how are you doing", { "balanced, as the elements teach", "steady as earth", "well, the spirits are calm", "fine, and you", "at peace with the elements" } },
  { "how's it going", { "balanced, as the elements teach", "steady as earth", "well, the spirits are calm", "fine, and you", "at peace with the elements" } },
  { "what's up", { "what do the elements say", "what troubles the spirits", "speak, what is wrong", "what do you need of me", "what stirs" } },
  { "what is up", { "what do the elements say", "what troubles the spirits", "speak, what is wrong", "what do you need of me", "what stirs" } },
  { "nice to meet you", { "the elements welcome you", "well met, and balanced", "the ancestors smile on this", "glad to know you", "welcome, kin" } },
  { "pleased to meet you", { "the elements welcome you", "well met, and balanced", "the ancestors smile on this", "glad to know you", "welcome, kin" } },
  { "my name is", { "the ancestors call me", "I am known as", "my name among the elements is", "I go by", "call me" } },
  { "yes", "aye" }, { "aye", "aye" }, { "ok", "the elements agree" }, { "okay", "the elements agree" },
  { "very well", "the elements agree" }, { "alright", "the elements agree" }, { "all right", "the elements agree" },
  { "sure", "aye" }, { "indeed", "aye" }, { "no", "the elements refuse" },
  { "thank you", "the elements thank you" }, { "thanks", "the elements thank you" },
  { "sorry", "my apologies, kin" }, { "my apologies", "my apologies, kin" },
  { "good luck", "may the elements favor you" }, { "see you later", "until the elements bring us together again" },
  { "wow", "by earth and fire" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "kin" }, { "friends", "kin" }, { "enemy", "the unbalanced" }, { "enemies", "the unbalanced" },
  { "everyone", "all kin here" }, { "people", "kin" }, { "home", "the ancestral grounds" }, { "house", "the ancestral grounds" },
  { "fast", "swift as the wind" }, { "quickly", "swift as the wind" }, { "run", "move with the wind" },
  { "fight", "call upon the elements" }, { "kill", "lay to rest" }, { "angry", "turbulent" }, { "mad", "turbulent" },
  { "happy", "balanced and glad" }, { "tired", "spirit-worn" }, { "weary", "spirit-worn" },
  { "gold", "trinkets" }, { "money", "trinkets" }, { "hurry", "swiftly, kin" }, { "afraid", "unsettled" }, { "scared", "unsettled" },
})

local thick = E.Compile({
  { "i am", "I am, by earth and sky," }, { "i will", "I shall" }, { "i would", "I shall" },
  { "i think", "the ancestors tell me" }, { "please", "if the elements allow" },
  { "going to", "shall" }, { "want to", "wish to" },
})

local preface = { "As the Earthen Ring teaches,", "By earth and fire,", "The ancestors whisper:" }

-- Elemental and ancestral: questions put to the elements, exclamations elemental, suggestions guided.
local sentenceStyles = {
  question = { lead = { "The elements ask:", "Tell me," }, chance = 0.25 },
  exclamation = { tail = { "By earth and fire!", "The elements stir!" }, chance = 0.2 },
  suggestive = { lead = { "I say we", "Let the elements guide us: we should" }, chance = 0.25 },
}

ns.RegisterVoice({
  key = "shaman", label = "Shaman", kind = "class", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("shaman"))
    if level == "thick" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" and math.random() < 0.15 then
      s = E.Pick(preface) .. " " .. s:sub(1, 1):lower() .. s:sub(2)
    end
    return s
  end,
})
