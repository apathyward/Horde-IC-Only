-- Ghost Wolf form: a shaman bound to the wolf spirit. Unlike the druid forms, the shaman's mind
-- stays their own, so this reads as wind- and ancestor-touched speech, not animal grunting.
-- Normal: spirit vocabulary. Thick: commas become a trailing pause and the odd spirit-howl creeps in.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "the spirits greet you", "well met, spirit-kin", "hoy", "the ancestors see you" }
local greetBye = { "run with the ancestors", "until the spirits call again", "the winds carry you" }
local greetMorning, greetEvening, greetNight = { "the sun spirit rises, good morning" }, { "the spirits gather at dusk, good evening" }, { "rest, the ancestors keep watch", "good night, spirit-kin" }
local greetWhatNews = { "what calls the spirit", "what stirs the wind", "what do the ancestors say", "speak, packmate", "what troubles the pack" }
local words = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello", { "the spirits greet you", "well met, spirit-kin" } },
  { "hello there", { "the spirits greet you", "well met, spirit-kin" } },
  { "hi", "hoy" }, { "hey", "hoy" }, { "greetings", "the spirits greet you" },
  { "goodbye", "run with the ancestors" }, { "farewell", "until the spirits call again" },
  { "bye", "run with the ancestors" },
  { "how are you", { "the spirit runs strong in me", "the wind carries me well", "steady as the wind", "the ancestors keep me well", "strong, and you" } },
  { "how are you today", { "the spirit runs strong today", "the wind carries me well today", "steady as the wind today", "the ancestors keep me well today", "strong today, and you" } },
  { "how are you doing", { "the spirit runs strong in me", "the wind carries me well", "steady as the wind", "the ancestors keep me well", "strong, and you" } },
  { "how's it going", { "the spirit runs strong in me", "the wind carries me well", "steady as the wind", "the ancestors keep me well", "strong, and you" } },
  { "what's up", { "what calls the spirit", "what stirs the wind", "what do the ancestors say", "speak, packmate", "what troubles the pack" } },
  { "what is up", { "what calls the spirit", "what stirs the wind", "what do the ancestors say", "speak, packmate", "what troubles the pack" } },
  { "nice to meet you", { "the spirits welcome you", "well met, packmate", "a good scent, new friend", "the pack grows", "welcome to the hunt" } },
  { "pleased to meet you", { "the spirits welcome you", "well met, packmate", "a good scent, new friend", "the pack grows", "welcome to the hunt" } },
  { "my name is", { "the spirits call me", "I run as", "the pack knows me as", "my name on the wind is", "call me" } },
  { "yes", "aye" }, { "aye", "aye" }, { "ok", "the spirits agree" }, { "okay", "the spirits agree" },
  { "very well", "the spirits agree" }, { "alright", "the spirits agree" }, { "all right", "the spirits agree" },
  { "sure", "aye" }, { "indeed", "aye" }, { "no", "nay" }, { "no problem", "no trouble on the wind" },
  { "thank you", "my spirit thanks you" }, { "thanks", "my spirit thanks you" },
  { "sorry", "my apologies, packmate" }, { "my apologies", "my apologies, packmate" },
  { "good luck", "may the wind guide you" }, { "see you later", "until our paths cross the wind again" },
  { "wow", "the spirits stir" }, { "ha", "hah" }, { "ha ha", "hah" }, { "heh", "hah" },
  -- the world, spirit-touched
  { "friend", "packmate" }, { "friends", "packmates" }, { "enemy", "prey" }, { "enemies", "prey" },
  { "everyone", "the whole pack" }, { "people", "pack" }, { "guys", "pack" }, { "group", "pack" },
  { "home", "the spirit plains" }, { "house", "the spirit plains" }, { "fast", "swift as the wind" },
  { "quickly", "swift as the wind" }, { "run", "race the wind" }, { "walk", "pace the wind" },
  { "fight", "howl for battle" }, { "kill", "prey upon" }, { "angry", "snarling" }, { "mad", "snarling" },
  { "happy", "howling with joy" }, { "tired", "spirit-worn" }, { "weary", "spirit-worn" },
  { "gold", "trinkets" }, { "coin", "trinkets" }, { "money", "trinkets" },
  { "hurry", "run with the wind" }, { "afraid", "spirit-shaken" }, { "scared", "spirit-shaken" },
})

local closers = {
  ["!"] = { "*howls*", "Aooooo!", "*bares teeth to the wind*" },
  ["?"] = { "*ears perk to the wind*", "*tilts head*" },
  ["."] = { "The wind sighs.", "*ghostly howl*", "The spirits stir." },
}
local openers = { "The wind whispers.", "The spirits stir.", "The ancestors listen." }

-- Spirit-touched: questions put to the wind, exclamations a howl, suggestions guided by the pack.
local sentenceStyles = {
  question = { lead = { "The spirits ask:", "Tell me, packmate," }, chance = 0.2 },
  exclamation = { tail = { "The spirits howl!" }, chance = 0.15 },
  suggestive = { lead = { "I say we", "Let the pack: we should" }, chance = 0.2 },
}

ns.RegisterVoice({
  key = "ghostwolf", label = "Ghost Wolf form", kind = "form", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, words)
    s = E.Apply(s, E.Nicknames("ghostwolf"))
    local isThick = level == "thick"
    -- the spirit trance drags: commas become a trailing pause on deeper trance (thick)
    if isThick and ctx.extras then
      s = s:gsub(",%s", function() return math.random() < 0.3 and "... " or ", " end)
    end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and isThick and math.random() < 0.15 then s = E.Pick(openers) .. " " .. s end
    if ctx.extras and math.random() < (isThick and 0.3 or 0.15) then
      local mark = s:match("([%.!%?])[\"']?$") or "."
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(closers[mark])
    end
    return s
  end,
})
