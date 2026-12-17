-- Druid (class voice): calm, nature-and-balance speech used while NOT shapeshifted.
-- This is distinct from the Bear/Cat/Walrus/Chicken form voices, which take over
-- automatically while shapeshifted (see Data/Settings.lua's ns.FormVoice()); this is the
-- druid's everyday, humanoid-form voice.
-- Normal: nature vocabulary. Thick: leans harder on growth/season imagery.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Nature's greetings", "Well met", "The grove welcomes you", "Peace of the wilds to you" }
local greetBye = { "Grow well", "Walk gently", "The wilds keep you" }
local greetMorning, greetEvening, greetNight = { "Good morning. The grove stirs" }, { "Good evening. The wilds settle" }, { "Good night. Sleep beneath the stars", "Rest in the grove's shade" }
local greetWhatNews = { "what does the wild tell you", "what troubles the grove", "speak, what do you need", "what stirs in you", "what is it" }
local normal = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Nature's greetings" }, { "hello", "Nature's greetings" }, { "hi", "Well met" },
  { "greetings", "Nature's greetings" }, { "goodbye", "Grow well" }, { "farewell", "Grow well" }, { "bye", "Grow well" },
  { "how are you", { "rooted and well", "growing steady", "in balance with the wild", "well, and you", "at peace with the seasons" } },
  { "how are you today", { "rooted and well today", "growing steady today", "in balance with the wild today", "well today, and you", "at peace with the seasons today" } },
  { "how are you doing", { "rooted and well", "growing steady", "in balance with the wild", "well, and you", "at peace with the seasons" } },
  { "how's it going", { "rooted and well", "growing steady", "in balance with the wild", "well, and you", "at peace with the seasons" } },
  { "what's up", { "what does the wild tell you", "what troubles the grove", "speak, what do you need", "what stirs in you", "what is it" } },
  { "what is up", { "what does the wild tell you", "what troubles the grove", "speak, what do you need", "what stirs in you", "what is it" } },
  { "nice to meet you", { "the grove welcomes you", "well met, under the old trees", "glad our roots crossed", "welcome, kin of the wild", "a fine new growth, this" } },
  { "pleased to meet you", { "the grove welcomes you", "well met, under the old trees", "glad our roots crossed", "welcome, kin of the wild", "a fine new growth, this" } },
  { "my name is", { "the grove knows me as", "I am called", "my name, among the trees, is", "I go by", "call me" } },
  { "yes", "aye" }, { "aye", "aye" }, { "ok", "the grove agrees" }, { "okay", "the grove agrees" },
  { "very well", "the grove agrees" }, { "alright", "the grove agrees" }, { "all right", "the grove agrees" },
  { "sure", "aye" }, { "indeed", "aye" }, { "no", "the balance forbids it" },
  { "thank you", "the grove thanks you" }, { "thanks", "the grove thanks you" },
  { "sorry", "my apologies, kin" }, { "my apologies", "my apologies, kin" },
  { "good luck", "may you grow strong" }, { "see you later", "until our roots cross again" },
  { "wow", "how the wild surprises" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "kin of the wild" }, { "friends", "kin of the wild" }, { "enemy", "the blighted" }, { "enemies", "the blighted" },
  { "everyone", "all the grove" }, { "people", "kin" }, { "home", "the grove" }, { "house", "the grove" },
  { "fast", "swift as the wind through leaves" }, { "quickly", "swift as the wind through leaves" },
  { "run", "race the wind" }, { "fight", "defend the balance" }, { "kill", "fell" },
  { "angry", "stormy" }, { "mad", "stormy" }, { "happy", "in full bloom" }, { "tired", "wilted" }, { "weary", "wilted" },
  { "gold", "offerings" }, { "money", "offerings" }, { "hurry", "swiftly, kin" }, { "afraid", "unsettled" }, { "scared", "unsettled" },
})

local thick = E.Compile({
  { "i am", "I am, as the seasons turn," }, { "i will", "I shall" }, { "i think", "the wild tells me" },
  { "please", "if the balance allows" }, { "going to", "shall" }, { "want to", "wish to" },
})

local preface = { "As the Druids of the Claw teach,", "As the seasons turn,", "The Wilds remember:" }

-- Calm and rooted: questions asked gently, exclamations in wonder, suggestions as counsel.
local sentenceStyles = {
  question = { lead = { "Tell me, kin,", "The grove asks:" }, chance = 0.25 },
  exclamation = { tail = { "The wild rejoices!", "How the seasons turn!" }, chance = 0.2 },
  suggestive = { lead = { "I counsel that we", "Let the grove guide: we should" }, chance = 0.25 },
}

ns.RegisterVoice({
  key = "druidclass", label = "Druid (out of form)", kind = "class", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("druidclass"))
    if level == "thick" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" and math.random() < 0.15 then
      s = E.Pick(preface) .. " " .. s:sub(1, 1):lower() .. s:sub(2)
    end
    return s
  end,
})
