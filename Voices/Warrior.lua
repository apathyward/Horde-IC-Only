-- Warrior: a class voice (not a race), available to any Horde warrior regardless of race.
-- Blunt, battle-worn, glory-and-scars speech. Normal: martial vocabulary. Thick: clipped
-- command-speech, dropped helper verbs, more exclamation.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", soldier", ", steel ready" },
  yes = { "Aye", "Yes, to battle", "Aye, that's right" },
  no = { "No", "Not a chance", "No, soldier" },
  ok = { "Fine", "Very well, soldier", "Understood" },
  nice = { "Well struck", "Solid", "Good steel", "That'll do" },
  laugh = { "HAH", "Ha, good one", "*barks a laugh*" },
  careful = { "Shields up", "Watch your guard", "Careful, soldier" },
  behind = { "Behind you, shield up" },
  heal = { "Healer, I'm bleeding out", "Patch me up", "Need a healer here" },
  mana = { "My rage is spent", "Running on empty" },
  back = { "Back on the line", "I've returned" },
  brb = { "Back shortly, hold the line", "A moment, hold position" },
  afk = { "Stepping off the line a moment", "Away a moment, hold the line" },
  wp = { "Well fought", "Good steel, soldier", "Fine work on the field" },
  yw = { "Think nothing of it", "Any time, soldier" },
  idk = { "Couldn't say", "No idea, soldier" },
  agree = { "Agreed", "Aye, same", "Right you are" },
  maybe = { "Maybe", "Perhaps" },
  ofcourse = { "Of course", "Naturally, soldier" },
  noway = { "Not a chance", "Never" },
  really = { "Really?", "Is that so?" },
  wow = { "By the blade", "Well, I'll be" },
  damn = { "Damn", "Blast it", "Bah" },
  ohno = { "Oh, that's bad", "Brace yourselves" },
  stop = { "Hold", "Halt" },
  go = { "Charge", "Forward, soldiers", "Move, move" },
  attack = { "Attack", "Cut them down", "Charge" },
  run = { "Fall back", "Retreat", "Regroup" },
  whatever = { "Whatever", "Doesn't matter" },
  friend = { "friend", "soldier" },
  friends = { "soldiers", "everyone" },
  please = { "Please", "Do it, soldier" },
  wait = { "Hold", "Hold position", "One moment" },
  help = { "Need backup", "Help, soldiers", "Cover me" },
  ready = { "Ready", "Steel's ready", "Ready for battle" },
  where = { "Where are you?", "Where's the line?" },
  follow = { "Follow me", "On me", "Form up on me" },
  omw = { "On my way", "Coming" },
  inc = { "Incoming", "Enemies inbound, shields up" },
  sorry = { "My mistake", "Sorry, soldier", "My fault" },
  wb = { "Welcome back to the line", "Good, you're back" },
  welcome = { "Welcome", "Welcome to the ranks" },
  goodluck = { "Good luck", "Fight well" },
  gtg = { "I must go", "Duty calls" },
  fight = { "To battle", "Charge" },
  why = { "Why?", "Speak plainly, why?", "For what reason?" },
  what = { "What?", "What now?", "Report" },
  howlong = { "How long?", "How long must we stand here?" },
  who = { "Who goes there?", "Name yourself" },
  anyone = { "Anyone there?", "Sound off, anyone?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Well met", "Well met, blade-kin", "Hail, warrior", "Steel and glory to you", "Hail, steel in hand", "Scars and all, well met" }
local greetBye = { "To glory", "Keep your blade sharp", "Fight well", "To glory, blade-kin", "Steel stays sharp", "Until the next line" }
local greetMorning, greetEvening, greetNight = { "A good morning to bleed for", "Up. The fight waits", "Up before the horn. Good" }, { "Good evening. Rest your sword arm", "Day's done. Mind your wounds" }, { "Rest. The war is still there tomorrow", "Sleep with steel close", "Sheathe it and sleep", "Rest easy. The camp holds" }
local greetWhatNews = { "speak your business", "what's the fight", "name the enemy", "what needs breaking", "state it", "report", "what's the order" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "soldiers" } }, -- yall / y'all / you guys arrive here as "you all"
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
  { "thank you", { "much obliged", "appreciated", "owe you one, soldier" } }, { "thanks", { "much obliged", "appreciated", "owe you one, soldier" } },
  { "sorry", "my mistake" }, { "my apologies", "my mistake" },
  { "good luck", "fight well" }, { "see you later", "until the next fight" },
  { "wow", "by my scars" }, { "ha", "hah" }, { "ha ha", "hah" }, { "heh", "hah" },
  { "friend", function()
    local g = ns.PlayerGender()
    return g == "female" and "shield-sister" or g == "neutral" and "shield-sibling" or "shield-brother"
  end },
  { "friends", function()
    local g = ns.PlayerGender()
    return g == "female" and "shield-sisters" or g == "neutral" and "shield-siblings" or "shield-brothers"
  end },
  { "enemy", "foe" }, { "enemies", "foes" },
  { "everyone", "the whole line" }, { "people", "the line" }, { "home", "the hold" }, { "house", "the hold" },
  { "fast", "fast as a charge" }, { "quickly", "fast as a charge" }, { "run", "charge" }, { "fight", "battle" },
  { "kill", "strike down" }, { "angry", "wrathful" }, { "mad", "wrathful" }, { "happy", "fierce" },
  { "tired", "battle-worn" }, { "weary", "battle-worn" }, { "gold", "spoils" }, { "money", "spoils" },
  { "hurry", "move, now" }, { "afraid", "shaken" }, { "scared", "shaken" },
  { "team", "squad" },
}))

local thick = E.Compile({
  { "i am", "I'm" }, { "i will", "I'll" }, { "i would", "I" }, { "i think", "" }, { "i believe", "" },
  { "please", "" }, { "kindly", "" }, { "would you", "will you" }, { "could you", "can you" },
  { "going to", "gonna" }, { "want to", "wanna" }, { "that is", "that's" }, { "it is", "it's" },
})

local openers = { "Hah!", "Scars and all,", "By the blood,", "Blood for blood,", "Steel doesn't lie," }

-- Blunt commands, war-cry exclamations, and calls to arms instead of soft suggestions.
local sentenceStyles = {
  question = { lead = { "Speak your need:", "Say it plain:" }, chance = 0.25 },
  exclamation = { tail = { "By my scars!", "To battle!" }, chance = 0.2 },
  suggestive = { lead = { "I say we", "The line should" }, chance = 0.25 },
  imperative = { tail = { "Now!", "Move!", "At once!" }, chance = 0.2 },
}

ns.RegisterVoice({
  key = "warrior", label = "Warrior", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("warrior"))
    if level == "heavy" then
      s = E.Apply(s, thick)
      s = s:gsub("%.$", "!")
    end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and math.random() < (level == "heavy" and 0.15 or 0.03) then
      s = E.Pick(openers) .. " " .. s
    end
    return s
  end,
})
