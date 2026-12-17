-- Warrior: a class voice (not a race), available to any Horde warrior regardless of race.
-- Blunt, battle-worn, glory-and-scars speech. Normal: martial vocabulary. Thick: clipped
-- command-speech, dropped helper verbs, more exclamation.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Well met", "Well met, blade-kin", "Hail, warrior", "Steel and glory to you" }
local greetBye = { "To glory", "Keep your blade sharp", "Fight well", "To glory, blade-kin" }
local greetMorning, greetEvening, greetNight = { "A good morning to bleed for", "Up. The fight waits" }, { "Good evening. Rest your sword arm" }, { "Rest. The war is still there tomorrow", "Sleep with steel close" }
local greetWhatNews = { "speak your business", "what's the fight", "name the enemy", "what needs breaking", "state it" }
local normal = E.Compile({
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Well met, blade-kin" }, { "hello", "Well met" }, { "hi", "Well met" },
  { "greetings", "Well met, blade-kin" }, { "goodbye", "To glory" }, { "farewell", "To glory" }, { "bye", "To glory" },
  { "how are you", { "battle-ready", "scarred but standing", "fit for another fight", "unbroken", "ready to bleed for it" } },
  { "how are you today", { "battle-ready today", "scarred but standing today", "fit for another fight today", "unbroken today", "ready to bleed for it today" } },
  { "how are you doing", { "battle-ready", "scarred but standing", "fit for another fight", "unbroken", "ready to bleed for it" } },
  { "how's it going", { "battle-ready", "scarred but standing", "fit for another fight", "unbroken", "ready to bleed for it" } },
  { "what's up", { "speak your business", "what's the fight", "name the enemy", "what needs breaking", "state it" } },
  { "what is up", { "speak your business", "what's the fight", "name the enemy", "what needs breaking", "state it" } },
  { "nice to meet you", { "glad to have another blade", "well met, warrior", "good, more steel", "stand with us then", "welcome to the line" } },
  { "pleased to meet you", { "glad to have another blade", "well met, warrior", "good, more steel", "stand with us then", "welcome to the line" } },
  { "my name is", { "they call me", "I answer to", "name's", "known on the field as", "call me" } },
  { "yes", "aye" }, { "aye", "aye" }, { "ok", "done" }, { "okay", "done" }, { "very well", "so be it" },
  { "alright", "done" }, { "all right", "done" }, { "sure", "aye" }, { "indeed", "aye" }, { "no", "no" },
  { "thank you", "much obliged" }, { "thanks", "much obliged" },
  { "sorry", "my mistake" }, { "my apologies", "my mistake" },
  { "good luck", "fight well" }, { "see you later", "until the next fight" },
  { "wow", "by my scars" }, { "ha", "hah" }, { "ha ha", "hah" }, { "heh", "hah" },
  { "friend", function() return ns.PlayerIsFemale() and "shield-sister" or "shield-brother" end },
  { "friends", function() return ns.PlayerIsFemale() and "shield-sisters" or "shield-brothers" end },
  { "enemy", "foe" }, { "enemies", "foes" },
  { "everyone", "the whole line" }, { "people", "the line" }, { "home", "the hold" }, { "house", "the hold" },
  { "fast", "fast as a charge" }, { "quickly", "fast as a charge" }, { "run", "charge" }, { "fight", "battle" },
  { "kill", "strike down" }, { "angry", "wrathful" }, { "mad", "wrathful" }, { "happy", "fierce" },
  { "tired", "battle-worn" }, { "weary", "battle-worn" }, { "gold", "spoils" }, { "money", "spoils" },
  { "hurry", "move, now" }, { "afraid", "shaken" }, { "scared", "shaken" },
})

local thick = E.Compile({
  { "i am", "I" }, { "i will", "I'll" }, { "i would", "I" }, { "i think", "" }, { "i believe", "" },
  { "please", "" }, { "kindly", "" }, { "would you", "will you" }, { "could you", "can you" },
  { "going to", "gonna" }, { "want to", "wanna" }, { "that is", "that's" }, { "it is", "it's" },
})

local openers = { "Hah!", "Scars and all,", "By the blood," }

-- Blunt commands, war-cry exclamations, and calls to arms instead of soft suggestions.
local sentenceStyles = {
  question = { lead = { "Speak your need:", "Say it plain:" }, chance = 0.25 },
  exclamation = { tail = { "By my scars!", "To battle!" }, chance = 0.2 },
  suggestive = { lead = { "I say we", "The line should" }, chance = 0.25 },
  imperative = { tail = { "Now!" }, chance = 0.2 },
}

ns.RegisterVoice({
  key = "warrior", label = "Warrior", kind = "class", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("warrior"))
    if level == "thick" then
      s = E.Apply(s, thick)
      s = s:gsub("%.$", "!")
    end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" and math.random() < 0.15 then
      s = E.Pick(openers) .. " " .. s
    end
    return s
  end,
})
