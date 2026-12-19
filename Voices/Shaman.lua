-- Shaman (class voice): elemental speech -- earth, fire, wind, water, and the ancestors broadly.
-- This is distinct from the Ghost Wolf form voice, which is specifically wind-and-wolf spirit
-- speech used only while shapeshifted; this one is the shaman's everyday, un-shifted voice.
-- Normal: elemental vocabulary. Thick: leans harder on totem/ancestor imagery.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", kin", ", the spirits agree" },
  yes = { "Yes", "The spirits say yes", "Indeed" },
  no = { "No", "The spirits say no", "It is not so" },
  ok = { "Very well", "The elements allow it", "So be it" },
  nice = { "The spirits are pleased", "Good, good", "The elements favor that" },
  laugh = { "Ha", "*laughs like thunder*", "Heh" },
  careful = { "Careful", "The winds warn you, careful", "Mind the elements" },
  behind = { "Behind you, the spirits warn" },
  heal = { "My spirit wanes, heal me", "I need mending", "Waters, mend me" },
  mana = { "My mana runs dry", "The elements tire, low on mana" },
  back = { "I have returned", "Back, the spirits guided me" },
  brb = { "Back shortly", "A moment with the spirits" },
  afk = { "Away a moment", "Communing a moment" },
  wp = { "Well done", "The elements are pleased", "The spirits honor you" },
  yw = { "You are welcome", "The spirits provide" },
  idk = { "I do not know", "The spirits are silent on that" },
  agree = { "Agreed", "The spirits agree", "Indeed, same" },
  maybe = { "Perhaps", "If the winds allow" },
  ofcourse = { "Of course", "Certainly" },
  noway = { "Never", "The elements forbid it" },
  really = { "Truly?", "Is that so?" },
  wow = { "By the elements", "Spirits above" },
  damn = { "Spirits curse it", "Blast", "Bah" },
  ohno = { "Spirits preserve us", "Oh no" },
  stop = { "Hold", "Still the storm, stop" },
  go = { "Let us go", "Come, like the wind", "Onward" },
  attack = { "Strike like lightning", "Attack", "Let the storm fall on them" },
  run = { "Fall back", "Flow away like water", "Retreat" },
  whatever = { "As the winds will", "It matters little" },
  friend = { "friend", "brother", "sister" },
  friends = { "friends", "everyone" },
  please = { "Please", "I ask you, friend" },
  wait = { "Wait", "A moment", "Patience, like stone" },
  help = { "Help", "Aid me", "Spirits, help" },
  ready = { "Ready", "Totems are set, ready", "The elements are ready" },
  where = { "Where are you?", "Where has everyone gone?" },
  follow = { "Follow me", "Walk with the wind, follow" },
  omw = { "On my way", "I come like the wind" },
  inc = { "Incoming", "The spirits warn, incoming" },
  sorry = { "Forgive me", "I am sorry", "My apologies" },
  wb = { "Welcome back", "You return, good" },
  welcome = { "Welcome", "The spirits welcome you" },
  goodluck = { "Spirits guide you", "Good fortune" },
  gtg = { "I must go", "The elements call me" },
  fight = { "To battle", "Let the storm break" },
  why = { "Why?", "What do the spirits say, why?", "For what reason?" },
  what = { "What?", "What has happened?", "What do you see?" },
  howlong = { "How long?", "How long must the elements wait?" },
  who = { "Who is that?", "Who walks there?" },
  anyone = { "Is anyone there?", "Anyone? The spirits are silent" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "The elements greet you", "Well met", "The spirits are with you", "The winds bring you well", "The ancestors greet you", "Balance to you, kin" }
local greetBye = { "Walk with the elements", "The earth hold you", "May the winds guide you", "The elements keep you steady", "Until the spirits bring us together" }
local greetMorning, greetEvening, greetNight = { "Good morning. The fire spirit wakes", "Morning. The winds are calm", "The earth wakes with you. Good morning" }, { "Good evening. The earth settles", "Evening. The fire spirit settles", "The water stills at dusk" }, { "Good night. The ancestors watch", "Rest. The spirits keep the fire", "The ancestors watch through the night", "Sleep; the earth holds you" }
local greetWhatNews = { "what do the elements say", "what troubles the spirits", "speak, what is wrong", "what do you need of me", "what stirs", "what do the ancestors say", "what calls for balance" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "kin" } }, -- yall / y'all / you guys arrive here as "you all"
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
  { "thank you", { "the elements thank you", "the spirits thank you", "the elements favor that kindness", "my thanks, kin" } }, { "thanks", { "the elements thank you", "the spirits thank you", "the elements favor that kindness", "my thanks, kin" } },
  { "sorry", "my apologies, kin" }, { "my apologies", "my apologies, kin" },
  { "good luck", "may the elements favor you" }, { "see you later", "until the elements bring us together again" },
  { "wow", "by earth and fire" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "kin" }, { "friends", "kin" }, { "enemy", "the unbalanced" }, { "enemies", "the unbalanced" },
  { "everyone", "all kin here" }, { "people", "kin" }, { "home", "the ancestral grounds" }, { "house", "the ancestral grounds" },
  { "fast", "swift as the wind" }, { "quickly", "swift as the wind" }, { "run", "move with the wind" },
  { "fight", "call upon the elements" }, { "kill", "lay to rest" }, { "angry", "turbulent" }, { "mad", "turbulent" },
  { "happy", "balanced and glad" }, { "tired", "spirit-worn" }, { "weary", "spirit-worn" },
  { "gold", "trinkets" }, { "money", "trinkets" }, { "hurry", "swiftly, kin" }, { "afraid", "unsettled" }, { "scared", "unsettled" },
  { "ritual", "rite" },
}))

local thick = E.Compile({
  { "i am", "I am, by earth and sky," }, { "i will", "I shall" }, { "i would", "I shall" },
  { "i think", "the ancestors tell me" }, { "please", "if the elements allow" },
  { "going to", "shall" }, { "want to", "wish to" },
})

local preface = { "As the Earthen Ring teaches,", "By earth and fire,", "The ancestors whisper:", "The spirits say:", "As the winds carry it," }

-- Elemental and ancestral: questions put to the elements, exclamations elemental, suggestions guided.
local sentenceStyles = {
  question = { lead = { "The elements ask:", "Tell me," }, chance = 0.25 },
  exclamation = { tail = { "By earth and fire!", "The elements stir!" }, chance = 0.2 },
  suggestive = { lead = { "I say we", "Let the elements guide us: we should" }, chance = 0.25 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "shaman", label = "Shaman", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("shaman"))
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
