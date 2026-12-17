-- Gloomy: a personality voice, selectable instead of a race/class/form on any channel.
-- Resigned, deflated, perpetually expecting the worst - in the spirit of a certain gloomy
-- donkey, but in its own words. Normal: a tired sigh under everything. Thick: fully deflated,
-- exclamation points lose their nerve and trail off into "...".
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "oh. hello", "hi, if you must", "greetings, for what it's worth", "oh. it's you" }
local greetBye = { "goodbye, I guess", "farewell, not that it changes much", "bye, I suppose" }
local greetMorning, greetEvening, greetNight = { "good morning. allegedly", "morning. another one" }, { "good evening. it got dark again" }, { "good night. not that I'll sleep", "night. whatever" }
local greetWhatNews = { "nothing good, probably", "not much, as usual", "the sky, same as always, I suppose", "oh, nothing worth mentioning", "just getting through it" }
local normal = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "oh. hello, I suppose" }, { "hello", "oh. hello" }, { "hi", "hi, if you must" },
  { "greetings", "greetings, for what it's worth" }, { "goodbye", "goodbye, I guess" },
  { "farewell", "farewell, not that it changes much" }, { "bye", "bye, I suppose" },
  { "how are you", { "oh, you know, the usual", "could be worse, probably", "still here, somehow", "about as well as can be expected", "same as always, unfortunately" } },
  { "how are you today", { "oh, you know, the usual, today", "could be worse today, probably", "still here today, somehow", "about as well as can be expected today", "same as always today, unfortunately" } },
  { "how are you doing", { "oh, you know, the usual", "could be worse, probably", "still here, somehow", "about as well as can be expected", "same as always, unfortunately" } },
  { "how's it going", { "oh, you know, the usual", "could be worse, probably", "still here, somehow", "about as well as can be expected", "same as always, unfortunately" } },
  { "what's up", { "nothing good, probably", "not much, as usual", "the sky, same as always, I suppose", "oh, nothing worth mentioning", "just getting through it" } },
  { "what is up", { "nothing good, probably", "not much, as usual", "the sky, same as always, I suppose", "oh, nothing worth mentioning", "just getting through it" } },
  { "nice to meet you", { "nice to meet you too, I suppose", "well, that's something, I guess", "hope it works out better than usual", "nice of you to say, anyway", "a pleasure, for now" } },
  { "pleased to meet you", { "nice to meet you too, I suppose", "well, that's something, I guess", "hope it works out better than usual", "nice of you to say, anyway", "a pleasure, for now" } },
  { "my name is", { "they call me", "it's, for what it's worth", "I'm", "I suppose I'm", "I go by" } },
  { "yes", "yes, unfortunately" }, { "aye", "aye, for what little it's worth" }, { "ok", "fine, so be it" }, { "okay", "fine, so be it" },
  { "very well", "fine, so be it" }, { "alright", "fine, so be it" }, { "all right", "fine, so be it" },
  { "sure", "if you insist" }, { "indeed", "indeed, apparently" }, { "no", "no, probably for the best" },
  { "thank you", "oh, thanks, I suppose" }, { "thanks", "thanks, for what it's worth" },
  { "sorry", "sorry, as usual" }, { "my apologies", "sorry, as usual" },
  { "good luck", "good luck, for all the good it'll do" }, { "see you later", "see you later, I suppose" },
  { "wow", "huh. figures" }, { "ha", "hah, sure" }, { "ha ha", "hah, sure" }, { "heh", "heh" },
  { "friend", "the one who puts up with me" }, { "friends", "the few who put up with me" },
  { "enemy", "another thing going wrong" }, { "enemies", "more things going wrong" },
  { "everyone", "everyone, apparently" }, { "people", "everyone, apparently" },
  { "home", "wherever I end up" }, { "house", "wherever I end up" },
  { "fast", "fast, not that it helps" }, { "quickly", "fast, not that it helps" }, { "run", "shuffle along" },
  { "fight", "deal with it, somehow" }, { "kill", "deal with, eventually" }, { "angry", "tired of it, mostly" },
  { "mad", "tired of it, mostly" }, { "happy", "not unhappy, for once" },
  { "tired", "always tired, really" }, { "weary", "always tired, really" },
  { "gold", "a little something, I guess" }, { "money", "a little something, I guess" },
  { "hurry", "hurry, I suppose, if it matters" }, { "afraid", "resigned to it" }, { "scared", "it was bound to happen" },
})

local thick = E.Compile({
  { "i am", "I am, for what it's worth," }, { "i will", "I suppose I will" }, { "i would", "I suppose I would" },
  { "that is", "that is, I guess," }, { "i think", "I suppose" }, { "i believe", "I suppose" },
})

local openers = { "Oh.", "Well.", "Hm." }

local sentenceStyles = {
  question = { tail = { "not that it matters, but...", "for what it's worth." }, chance = 0.3 },
  exclamation = { tail = { "I suppose that's something.", "well, there it is." }, chance = 0.3 },
  suggestive = { lead = { "I suppose we could", "not that it'll help, but we could" }, chance = 0.3 },
  imperative = { tail = { "if that even helps.", "for all the good it'll do." }, chance = 0.25 },
}

-- Tone only: no word swaps, just the punctuation shift (thick drains an exclamation into
-- "...") plus lead/tail/opener flavor. Used both at the end of a full Gloomy translation and,
-- layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  -- deflated energy: an exclamation loses its nerve and trails off
  if level == "thick" then s = s:gsub("!$", "...") end
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "gloomy", label = "Gloomy", kind = "personality", raceTokens = {}, levels = { "normal", "thick" },
  disclaimer = "Gloomy rewrites your message with resigned, deflated phrasing as your main voice - check the preview if you want the point to still land. Layered on top of a race/class voice, it only adds sighing leads/tails and trailing punctuation.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("gloomy"))
    if level == "thick" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
