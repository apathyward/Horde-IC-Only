-- Priest: a class voice (not a race), available to any Horde priest regardless of race.
-- Calm, blessing-touched speech balancing Light and Shadow. Normal: serene vocabulary.
-- Thick: more overtly devotional, occasional soft blessing tacked on.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", child", ", Light keep you" },
  yes = { "Yes", "Indeed", "Blessed be, yes" },
  no = { "No", "I think not", "No, child" },
  ok = { "Very well", "As you wish", "So be it" },
  nice = { "Blessed", "How wonderful", "The Light shines on that", "Lovely" },
  laugh = { "*laughs softly*", "Hah", "Heh, bless you" },
  careful = { "Be careful", "Mind yourself", "Careful, I cannot heal the dead" },
  behind = { "Behind you" },
  heal = { "I need healing myself", "Even the healer bleeds, mend me", "Heal me" },
  mana = { "My mana runs low", "I need to drink", "Low on mana, hold" },
  back = { "I have returned", "Back, the flock is whole" },
  brb = { "Back shortly", "A moment of prayer" },
  afk = { "Away a moment", "Stepping away to pray" },
  wp = { "Well done", "Blessed work", "The Light is pleased" },
  yw = { "You are welcome", "The Light provides", "Think nothing of it" },
  idk = { "I do not know", "The Light has not revealed it" },
  agree = { "Agreed", "Indeed", "I share that view" },
  maybe = { "Perhaps", "Possibly" },
  ofcourse = { "Of course", "Certainly" },
  noway = { "Never", "Heavens, no" },
  really = { "Truly?", "Is that so?" },
  wow = { "By the Light", "Heavens" },
  damn = { "Light forgive me", "Oh dear", "Blast" },
  ohno = { "Oh no", "Light preserve us" },
  stop = { "Stop", "Hold, please" },
  go = { "Let us go", "Come, flock", "Onward" },
  attack = { "Strike", "Smite them", "Attack" },
  run = { "Fall back", "Retreat", "Run, I will shield you" },
  whatever = { "As you wish", "It matters little" },
  friend = { "friend", "child", "brother", "sister" },
  friends = { "friends", "my flock" },
  please = { "Please", "I ask you kindly" },
  wait = { "Wait", "A moment", "Patience" },
  help = { "Help", "Aid me", "I need help" },
  ready = { "Ready", "I am ready", "Prayers said, ready" },
  where = { "Where are you?", "Where is my flock?" },
  follow = { "Follow me", "Walk with me" },
  omw = { "On my way", "I come" },
  inc = { "Incoming", "They come, stay close" },
  sorry = { "Forgive me", "I am sorry", "My apologies" },
  wb = { "Welcome back", "You return, blessed be" },
  welcome = { "Welcome", "Welcome, child" },
  goodluck = { "Light bless you", "Good fortune" },
  gtg = { "I must go", "Duty calls me away" },
  fight = { "To battle", "Light guide us" },
  why = { "Why?", "For what reason?", "Tell me why, child" },
  what = { "What is it?", "What has happened?", "Speak" },
  howlong = { "How long?", "How much longer, Light give me patience?" },
  who = { "Who is that?", "Who goes there?" },
  anyone = { "Is anyone there?", "Anyone, in the Light's name?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Peace be with you", "Peace to you", "Light bless you", "Be welcome", "The Light finds you well", "Peace walk with you" }
local greetBye = { "Go in peace", "Light keep you", "Peace, until we meet again", "May your burdens lighten", "Until peace brings us together again" }
local greetMorning, greetEvening, greetNight = { "Good morning. May the Light greet you", "The Light wakes with you", "Morning prayers are said. Good morning" }, { "Good evening. Peace upon your rest", "Evening. Lay your burdens down", "Peace settle with the dusk" }, { "Good night. Rest in the Light", "Peace, and sleep well", "The spirits keep you tonight", "Sleep; you are watched over" }
local greetWhatNews = { "what weighs on your spirit", "how may I ease your burden", "what troubles you", "speak, I am listening", "what do you need", "what burden can I ease", "speak, and find peace in it" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "children" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Peace be with you" }, { "hello", "Peace be with you" }, { "hi", "Peace to you" },
  { "greetings", "Peace be with you" }, { "goodbye", "Go in peace" }, { "farewell", "Go in peace" }, { "bye", "Go in peace" },
  { "how are you", { "at peace", "calm, thank you", "well-rested in spirit", "steady, and you", "well, blessings to you" } },
  { "how are you today", { "at peace today", "calm today, thank you", "well-rested in spirit today", "steady today, and you", "well today, blessings to you" } },
  { "how are you doing", { "at peace", "calm, thank you", "well-rested in spirit", "steady, and you", "well, blessings to you" } },
  { "how's it going", { "at peace", "calm, thank you", "well-rested in spirit", "steady, and you", "well, blessings to you" } },
  { "what's up", { "what weighs on your spirit", "how may I ease your burden", "what troubles you", "speak, I am listening", "what do you need" } },
  { "what is up", { "what weighs on your spirit", "how may I ease your burden", "what troubles you", "speak, I am listening", "what do you need" } },
  { "nice to meet you", { "peace upon our meeting", "well met, and blessed be", "glad to know you", "a calm meeting, this", "welcome, friend" } },
  { "pleased to meet you", { "peace upon our meeting", "well met, and blessed be", "glad to know you", "a calm meeting, this", "welcome, friend" } },
  { "my name is", { "I am known as", "they call me", "my name, in peace, is", "I go by", "call me" } },
  { "yes", "yes, truly" }, { "aye", "yes, truly" }, { "ok", "very well" }, { "okay", "very well" },
  { "very well", "very well" }, { "alright", "very well" }, { "all right", "very well" }, { "sure", "gladly" },
  { "indeed", "truly" }, { "no", "I cannot" },
  { "thank you", { "blessings upon you", "blessings upon you for that", "the Light thanks you", "you have my gratitude" } }, { "thanks", { "blessings upon you", "blessings upon you for that", "the Light thanks you", "you have my gratitude" } },
  { "sorry", "forgive me" }, { "my apologies", "forgive me" },
  { "good luck", "peace walk with you" }, { "see you later", "until our paths meet again in peace" },
  { "wow", "merciful spirits" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "kindred spirit" }, { "friends", "kindred spirits" }, { "enemy", "the troubled soul" }, { "enemies", "the troubled souls" },
  { "everyone", "all souls here" }, { "people", "the faithful" }, { "home", "the sanctuary" }, { "house", "the sanctuary" },
  { "fast", "swift" }, { "quickly", "swiftly" }, { "run", "hasten" }, { "fight", "stand firm" },
  { "kill", "grant peace to" }, { "angry", "troubled" }, { "mad", "troubled" }, { "happy", "at peace" },
  { "tired", "weary in spirit" }, { "weary", "weary in spirit" }, { "gold", "offerings" }, { "money", "offerings" },
  { "hurry", "swiftly, now" }, { "afraid", "uneasy" }, { "scared", "uneasy" },
  { "comfort", "solace" },
}))

local thick = E.Compile({
  { "i am", "I am, by grace," }, { "i will", "I shall" }, { "i would", "I shall" }, { "i think", "I sense" },
  { "please", "if you would allow it" }, { "going to", "shall" }, { "want to", "wish to" },
})

local blessings = { "Peace be with you.", "May the spirits watch over you.", "Blessed be.", "Rest in that peace." }

-- Gentle and pastoral: questions asked with care, exclamations blessed, suggestions offered as counsel.
local sentenceStyles = {
  question = { lead = { "Tell me,", "Speak, child," }, chance = 0.25 },
  exclamation = { tail = { "Blessed be.", "The Light provides." }, chance = 0.2 },
  suggestive = { lead = { "I counsel that we", "Let us, in peace," }, chance = 0.25 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "priest", label = "Priest", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("priest"))
    if level == "heavy" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and math.random() < (level == "heavy" and 0.12 or 0.03) then
      s = s .. " " .. E.Pick(blessings)
    end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
