-- Paladin: a class voice (not a race), available to any Horde paladin regardless of race.
-- Formal, devout, Light-themed speech. Normal: courteous vocabulary. Thick: devout phrasing
-- with an occasional "by the Light" preface.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", friend", ", Light willing" },
  yes = { "Yes", "Indeed", "By the Light, yes" },
  no = { "No", "The Light says no", "I cannot allow it" },
  ok = { "Very well", "So be it", "As the Light wills" },
  nice = { "Praise the Light", "Righteous", "Glorious" },
  laugh = { "Ha", "*laughs warmly*", "Hah, bless you" },
  careful = { "Be careful", "The Light guard you, careful", "Watch yourself" },
  behind = { "Behind you, the Light warns" },
  heal = { "The Light fades from me, heal me", "I need healing", "Mend me, friend" },
  mana = { "My Light runs low", "I need mana" },
  back = { "I have returned", "Back, Light be praised" },
  brb = { "Back shortly, Light keep you", "A moment, I return" },
  afk = { "Away a moment", "A moment of prayer, away" },
  wp = { "Well done, by the Light", "Righteous work", "The Light is pleased" },
  yw = { "You are welcome", "The Light provides", "Think nothing of it" },
  idk = { "I do not know", "The Light has not shown me" },
  agree = { "Agreed", "The Light agrees", "Indeed, same" },
  maybe = { "Perhaps", "If the Light wills" },
  ofcourse = { "Of course", "Certainly, friend" },
  noway = { "Never", "The Light forbids it" },
  really = { "Truly?", "Is that so?" },
  wow = { "By the Light", "Light preserve us" },
  damn = { "Light forgive me", "Blast", "Confound it" },
  ohno = { "Light preserve us", "Oh no" },
  stop = { "Hold", "Stop, in the Light's name" },
  go = { "Forward, for the Light", "Come, friends", "Onward" },
  attack = { "For the Light", "Strike them down", "Attack, with righteous fury" },
  run = { "Fall back", "Retreat, Light guide us" },
  whatever = { "As you will", "It matters little" },
  friend = { "friend", "brother in the Light", "sister in the Light" },
  friends = { "friends", "faithful" },
  please = { "Please", "I ask you, friend" },
  wait = { "Wait", "Hold a moment", "Patience, friend" },
  help = { "Help", "Aid me, friends", "I need aid" },
  ready = { "Ready", "The Light is ready", "I stand ready" },
  where = { "Where are you?", "Where are you, friends?" },
  follow = { "Follow me", "With me, in the Light" },
  omw = { "On my way", "I come" },
  inc = { "Incoming", "They come, Light guard us" },
  sorry = { "Forgive me", "I am sorry, friend", "My apologies" },
  wb = { "Welcome back, Light be praised", "You return" },
  welcome = { "Welcome", "Welcome, in the Light" },
  goodluck = { "Light guide you", "Good fortune" },
  gtg = { "I must go", "The Light calls me away" },
  fight = { "To battle", "For the Light" },
  why = { "Why?", "For what reason, friend?", "Tell me why" },
  what = { "What is it?", "What has happened?", "Speak, friend" },
  howlong = { "How long?", "How much longer must we wait?" },
  who = { "Who goes there?", "Who is that?" },
  anyone = { "Is anyone there?", "Anyone?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "The Light's greetings", "Well met", "Light be with you", "The Light shines on our meeting", "Light's blessing on you", "Well met, in the Light's name" }
local greetBye = { "The Light guide you", "Walk in the Light", "Light protect you", "The Light watch over your path", "Until the Light brings us together" }
local greetMorning, greetEvening, greetNight = { "The Light rises with the sun; good morning", "The Light greets the dawn with you", "Morning prayers, then to work" }, { "Good evening. The Light does not set", "Evening. May the Light grant you rest" }, { "Rest in the Light", "Good night. The Light keeps watch", "The Light stands watch tonight", "Sleep; the Light does not" }
local greetWhatNews = { "what troubles you", "how may I serve", "speak, and be heard", "what do you ask of me", "what weighs on you", "what burden do you carry", "speak your need" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "brothers and sisters" } }, -- yall / y'all / you guys arrive here as "you all"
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
  { "thank you", { "the Light thanks you", "the Light thanks you, friend", "you have my gratitude", "blessings for that" } }, { "thanks", { "the Light thanks you", "the Light thanks you, friend", "you have my gratitude", "blessings for that" } },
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
}))

local thick = E.Compile({
  { "i am", "I am, by the Light," }, { "i will", "I shall" }, { "i would", "I shall" }, { "i think", "I believe" },
  { "please", "if the Light wills it" }, { "would you", "would you kindly" },
  { "going to", "shall" }, { "want to", "wish to" },
})

local preface = { "By the Light,", "The Light wills it:", "In the Light's name,", "As the Sunwalkers teach,", "The Light provides:", "As I have sworn," }

-- Devout and formal: questions are asked gently, exclamations are blessed, suggestions are counsel.
local sentenceStyles = {
  question = { lead = { "Speak, and be heard:", "Tell me," }, chance = 0.25 },
  exclamation = { tail = { "The Light be praised!", "By the Light's grace!" }, chance = 0.2 },
  suggestive = { lead = { "I counsel that we", "Let us, in the Light," }, chance = 0.25 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "paladin", label = "Paladin", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("paladin"))
    if level == "heavy" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and math.random() < (level == "heavy" and 0.15 or 0.03) then
      s = E.Pick(preface) .. " " .. E.LowerFirst(s)
    end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
