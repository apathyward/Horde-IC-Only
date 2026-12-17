-- Paranoid: a personality voice, selectable instead of a race/class/form on any channel.
-- Suspicious of everything, convinced someone is always listening. Normal: a little guarded.
-- Thick: full conspiracy-brain, glancing over its own shoulder mid-sentence.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "who's asking", "keep your voice down, hi", "careful what you say, greetings", "were you followed" }
local greetBye = { "watch your back, bye", "stay vigilant, farewell", "bye, trust no one" }
local greetMorning, greetEvening, greetNight = { "morning. did you check the locks" }, { "evening. they come out at dusk" }, { "good night. sleep with one eye open", "night. check under the bed" }
local greetWhatNews = { "who wants to know", "the walls have ears, so, quiet", "something's off, I can feel it", "can't say, might be listening", "not much, allegedly" }
local normal = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "who's asking" }, { "hello", "who's asking" }, { "hi", "keep your voice down, hi" },
  { "greetings", "careful what you say, greetings" }, { "goodbye", "watch your back, bye" },
  { "farewell", "stay vigilant, farewell" }, { "bye", "bye, trust no one" },
  { "how are you", { "still being watched, but fine", "can't be too careful, but ok", "alert as always", "holding up, they haven't got me yet", "fine, probably bugged, but fine" } },
  { "how are you today", { "still being watched today, but fine", "can't be too careful today, but ok", "alert as always today", "holding up today, they haven't got me yet", "fine today, probably bugged, but fine" } },
  { "how are you doing", { "still being watched, but fine", "can't be too careful, but ok", "alert as always", "holding up, they haven't got me yet", "fine, probably bugged, but fine" } },
  { "how's it going", { "still being watched, but fine", "can't be too careful, but ok", "alert as always", "holding up, they haven't got me yet", "fine, probably bugged, but fine" } },
  { "what's up", { "who wants to know", "the walls have ears, so, quiet", "something's off, I can feel it", "can't say, might be listening", "not much, allegedly" } },
  { "what is up", { "who wants to know", "the walls have ears, so, quiet", "something's off, I can feel it", "can't say, might be listening", "not much, allegedly" } },
  { "nice to meet you", { "how do I know you're really you", "we'll see about that", "suspicious, but nice to meet you", "can't be too careful, nice to meet you", "noted, nice to meet you, I suppose" } },
  { "pleased to meet you", { "how do I know you're really you", "we'll see about that", "suspicious, but nice to meet you", "can't be too careful, nice to meet you", "noted, nice to meet you, I suppose" } },
  { "my name is", { "that's classified, but it's", "officially, it's", "don't repeat this, it's", "allegedly, it's", "for the record, it's" } },
  { "yes", "yes, allegedly" }, { "aye", "yes, allegedly" }, { "ok", "fine, but I'm watching" },
  { "okay", "fine, but I'm watching" }, { "very well", "fine, but I'm watching" }, { "alright", "fine, but I'm watching" },
  { "all right", "fine, but I'm watching" }, { "sure", "sure, if that's really what's happening" },
  { "indeed", "exactly as I suspected" }, { "no", "no, and don't ask why" },
  { "thank you", "thanks, I guess, stay alert" }, { "thanks", "thanks, noted" },
  { "sorry", "sorry, didn't mean to be seen" }, { "my apologies", "sorry, didn't mean to be seen" },
  { "good luck", "watch yourself out there" }, { "see you later", "if I'm still around, see you later" },
  { "wow", "suspicious" }, { "ha", "funny, real funny" }, { "ha ha", "funny, real funny" }, { "heh", "heh, right" },
  { "friend", "ally (for now)" }, { "friends", "allies (for now)" }, { "enemy", "the one behind this, probably" },
  { "enemies", "the ones behind this, probably" }, { "everyone", "everyone, allegedly" }, { "people", "people, allegedly" },
  { "home", "my safehouse" }, { "house", "my safehouse" },
  { "fast", "fast, before they notice" }, { "quickly", "fast, before they notice" }, { "run", "move, quietly" },
  { "fight", "confront, carefully" }, { "kill", "eliminate, quietly" }, { "angry", "on edge" },
  { "mad", "on edge" }, { "happy", "cautiously pleased" },
  { "tired", "tired of watching my back" }, { "weary", "tired of watching my back" },
  { "gold", "resources (don't flaunt it)" }, { "money", "resources (don't flaunt it)" },
  { "hurry", "hurry, before they catch on" }, { "afraid", "on alert" }, { "scared", "rightfully cautious" },
})

local thick = E.Compile({
  { "i am", "I am, allegedly," }, { "i will", "I will, quietly," }, { "that is", "that is, suspiciously," },
  { "i think", "I suspect" }, { "i believe", "I suspect" },
})

local openers = { "*looks around*", "Keep your voice down.", "Shh." }

local sentenceStyles = {
  question = { lead = { "Tell me the truth:", "Who told you to ask:" }, chance = 0.3 },
  exclamation = { tail = { "They're watching!", "Coincidence? I think not!" }, chance = 0.3 },
  suggestive = { lead = { "Quietly, we should", "Off the record, we could" }, chance = 0.3 },
  imperative = { tail = { "before they notice.", "and don't tell anyone." }, chance = 0.25 },
}

-- Tone only: no word swaps, just the lead/tail/opener flavor. Used both at the end of a full
-- Paranoid translation and, layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "paranoid", label = "Paranoid", kind = "personality", raceTokens = {}, levels = { "normal", "thick" },
  disclaimer = "Paranoid rewrites your message with suspicious, conspiracy-brained phrasing as your main voice - check the preview before sending anything important. Layered on top of a race/class voice, it only adds wary leads/tails and the odd glance over its shoulder.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("paranoid"))
    if level == "thick" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
