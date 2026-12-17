-- Cutesy: a personality voice, selectable instead of a race/class/form on any channel.
-- Bubbly, diminutive, giggly. Normal: a light sprinkle of cute. Thick: full baby-talk energy
-- with more "~" and giggles tacked on.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "hiiii", "hewwo", "hiiii everyone", "hai hai~" }
local greetBye = { "byeee", "see ya~", "bye bye~" }
local greetMorning, greetEvening, greetNight = { "good morning~", "morning sunshine~" }, { "good evening~" }, { "nini~", "good night~ sweet dreams" }
local greetWhatNews = { "just vibing~", "nothing much, hehe", "just being cute, obviously", "what's good~", "just here being adorable" }
local normal = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "hiiii" }, { "hello", "hiiii" }, { "hi", "hewwo" },
  { "greetings", "hiiii everyone" }, { "goodbye", "byeee" }, { "farewell", "see ya~" }, { "bye", "byeee" },
  { "how are you", { "super duper good, teehee", "feeling bubbly today", "great, thanks for asking~", "just peachy", "all smiles today" } },
  { "how are you today", { "super duper good today, teehee", "feeling bubbly today", "great today, thanks for asking~", "just peachy today", "all smiles today" } },
  { "how are you doing", { "super duper good, teehee", "feeling bubbly today", "great, thanks for asking~", "just peachy", "all smiles today" } },
  { "how's it going", { "super duper good, teehee", "feeling bubbly today", "great, thanks for asking~", "just peachy", "all smiles today" } },
  { "what's up", { "just vibing~", "nothing much, hehe", "just being cute, obviously", "what's good~", "just here being adorable" } },
  { "what is up", { "just vibing~", "nothing much, hehe", "just being cute, obviously", "what's good~", "just here being adorable" } },
  { "nice to meet you", { "yay, new friend", "eeee, hi", "so happy to meet you~", "yay, so happy", "new buddy, hooray" } },
  { "pleased to meet you", { "yay, new friend", "eeee, hi", "so happy to meet you~", "yay, so happy", "new buddy, hooray" } },
  { "my name is", { "you can call me", "it's", "hehe, it's", "people call me", "my name's" } },
  { "yes", "yesss~" }, { "aye", "yesss~" }, { "ok", "okie dokie" }, { "okay", "okie dokie" },
  { "very well", "okie dokie" }, { "alright", "okie dokie" }, { "all right", "okie dokie" },
  { "sure", "sure thing~" }, { "indeed", "yup yup" }, { "no", "nuh-uh" },
  { "thank you", "thank you sooo much~" }, { "thanks", "thanks~" },
  { "sorry", "oopsie, sorry~" }, { "my apologies", "oopsie, sorry~" },
  { "good luck", "good luck, you got this~" }, { "see you later", "see ya later~" },
  { "wow", "woooow" }, { "ha", "hehe" }, { "ha ha", "hehe" }, { "heh", "hehe" },
  { "friend", "bestie" }, { "friends", "besties" }, { "enemy", "meanie" }, { "enemies", "meanies" },
  { "everyone", "everyone~" }, { "people", "people~" }, { "home", "cozy spot" }, { "house", "cozy spot" },
  { "fast", "zoom zoom" }, { "quickly", "zoom zoom" }, { "run", "zoom" }, { "fight", "scuffle" },
  { "kill", "squish" }, { "angry", "grumpy" }, { "mad", "grumpy" }, { "happy", "super happy" },
  { "tired", "sleepy" }, { "weary", "sleepy" }, { "gold", "shinies" }, { "money", "shinies" },
  { "hurry", "hurry hurry~" }, { "afraid", "a lil scared" }, { "scared", "eek, scared" },
})

local thick = E.Compile({
  { "i am", "I am, hehe," }, { "i will", "I'll, yay," }, { "that is", "that's, teehee," },
  { "you are", "you're, hehe," },
})

local openers = { "Hehe~", "Teehee~", "Ooh~" }

local sentenceStyles = {
  question = { tail = { "pwease?", "hehe~" }, chance = 0.25 },
  exclamation = { tail = { "yay!!", "teehee!" }, chance = 0.25 },
  suggestive = { lead = { "ooh, let's", "hehe, how about we" }, chance = 0.3 },
  imperative = { tail = { "pwease~" }, chance = 0.2 },
}

-- Tone only: no word swaps, just the punctuation shift (thick turns a period into "~") plus
-- lead/tail/opener flavor. Used both at the end of a full Cutesy translation and, layered on
-- top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if level == "thick" then s = s:gsub("%.$", "~") end
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.12 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "cutesy", label = "Cutesy", kind = "personality", raceTokens = {}, levels = { "normal", "thick" },
  allLower = true,
  disclaimer = "Cutesy rewrites your message with giggly baby-talk as your main voice - check the preview if you want to stay readable. Layered on top of a race/class voice, it only adds the odd giggle, tilde and soft tail.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("cutesy"))
    if level == "thick" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
