-- Stormwind Human: plain, courteous and a little knightly. "By the Light", "good sir", "m'lady", "aye".
-- Normal: courtly turns of phrase. Thick: full Stormwind guardsman - "halt, citizen", "the King's", "ser".
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", friend", ", by the Light" },
  yes = { "Aye", "Yes, indeed", "It shall be done", "Aye, friend" },
  no = { "No", "I think not", "Nay" },
  ok = { "Very well", "As you say", "Fair enough" },
  nice = { "Splendid", "Well, that is fine indeed", "By the Light, that is good", "Excellent" },
  laugh = { "Ha", "Ha ha", "*laughs heartily*", "Well said" },
  careful = { "Have a care", "Careful, friend", "Mind yourself" },
  behind = { "Behind you, friend" },
  heal = { "I need the Light's mercy, heal me", "Healer, to me", "I am wounded, mend me" },
  mana = { "My reserves run dry", "I need a moment for mana" },
  back = { "I have returned", "Back at my post" },
  brb = { "A moment, I shall return", "Back shortly, hold the line", "I will return presently" },
  afk = { "Away from my post a moment", "Stepping away briefly" },
  wp = { "Well fought", "Honor to you", "Stormwind would be proud", "Bravely done" },
  yw = { "Think nothing of it", "It was my honor", "Any time, friend" },
  idk = { "I could not say", "I do not know", "The Light only knows" },
  agree = { "I agree", "As do I", "Just so" },
  maybe = { "Perhaps", "It may be so", "Possibly" },
  ofcourse = { "Of course", "Certainly", "Without question" },
  noway = { "Surely not", "Never" },
  really = { "Truly?", "Is that so?", "You jest" },
  wow = { "By the Light", "Light preserve us", "Heavens", "Remarkable" },
  damn = { "Blast", "Curse it", "Light give me patience" },
  ohno = { "Oh no", "Light help us", "That is ill news" },
  stop = { "Halt", "Hold there", "Stay your hand" },
  go = { "Onward", "Let us go", "Make haste", "With me" },
  attack = { "For Stormwind", "Charge", "Have at them", "For the Alliance" },
  run = { "Fall back", "Retreat", "Run" },
  whatever = { "As you like", "It matters not to me" },
  friend = { "friend", "good sir" },
  friends = { "friends", "everyone", "good people" },
  please = { "Please", "If you would", "I ask you" },
  wait = { "Hold a moment", "Wait, friend", "A moment, please" },
  help = { "Help", "I need aid", "To me, friends" },
  ready = { "Ready", "I stand ready", "At your command" },
  where = { "Where are you, friend?", "Where has everyone gone?" },
  follow = { "Follow me", "With me, friends", "This way" },
  omw = { "On my way", "I am coming", "I ride to you" },
  inc = { "Incoming", "Enemies approach", "They come" },
  sorry = { "Forgive me", "My apologies", "I am sorry" },
  wb = { "Welcome back, friend", "Good to have you back" },
  welcome = { "Welcome", "Welcome, friend" },
  thanks = { "My thanks", "Thank you, friend", "You have my gratitude" },
  goodluck = { "Light be with you", "Good fortune, friend", "May the Light guide you" },
  gtg = { "I must take my leave", "Duty calls, I must go", "I must be off" },
  fight = { "To battle", "Let us fight", "Steel yourselves" },
  why = { "Why?", "And why is that?", "For what reason?" },
  what = { "What is it?", "What now?", "What has happened?" },
  howlong = { "How long?", "How much longer must we wait?" },
  who = { "Who goes there?", "And who might you be?" },
  anyone = { "Is anyone there?", "Anyone about?" },
}
-- Greetings and partings in this voice's own idiom.
local greetHello = { "Well met", "Greetings, friend", "Good day to you", "Hail, friend", "Light be with you", "Well met, by the Light", "A good day to you, friend" }
local greetBye = { "Farewell, friend", "Light be with you", "Safe travels", "Until we meet again", "Go with the Light", "The Light watch over you", "Ride safely" }
local greetMorning, greetEvening, greetNight = { "Good morning, friend", "A fine morning to you", "The Light's blessing on your morning" }, { "Good evening, friend", "A pleasant evening to you", "A quiet evening to you, friend" }, { "Good night, friend", "Rest well, the Light keeps watch" }
local greetWhatNews = { "what news", "what word from the city", "what news do you bring", "how goes it", "what is the word", "what tidings do you carry" }
local greetHowAreYou = { "how do you fare", "I am well, and you", "quite well, thank you", "the Light keeps me, and you", "I fare well, friend" }
local greetMeet = { "well met, friend", "a pleasure to make your acquaintance", "an honor, friend", "good to meet you", "welcome, friend" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "you good people", "friends" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews }, { "what's up", greetWhatNews },
  { "how are you", greetHowAreYou }, { "how are you today", greetHowAreYou }, { "how are you doing", greetHowAreYou }, { "how's it going", greetHowAreYou },
  { "nice to meet you", greetMeet }, { "pleased to meet you", greetMeet },
  { "my name is", { "I am called", "my name is", "they call me", "I am", "you may call me" } },
  -- address
  { "man", "good sir" }, { "dude", "friend" }, { "bro", "brother" }, { "guys", "friends" }, { "guy", "fellow" }, { "lady", "m'lady" }, { "girl", "young lady" }, { "boy", "young man" },
  { "everyone", "everyone" }, { "everybody", "good people" }, { "kid", "child" }, { "kids", "children" },
  -- Stormwind life
  { "god", "the Light" }, { "gods", "the Light" }, { "church", "the Cathedral" }, { "priest", "priest of the Light" }, { "pray", "pray to the Light" }, { "prayer", "prayer" },
  { "king", "the King" }, { "boss", "my captain" }, { "job", "duty" }, { "work", "duty", chance = 0.5 }, { "city", "the city" }, { "home", "home" }, { "castle", "the Keep" },
  { "soldier", "footman" }, { "soldiers", "footmen" }, { "guard", "guardsman" }, { "guards", "guardsmen" }, { "army", "the King's army" }, { "horse", "charger" },
  { "money", "coin" }, { "rich", "wealthy" }, { "poor", "of modest means" }, { "food", "a meal" }, { "beer", "ale" }, { "drink", "ale" }, { "bar", "the tavern" }, { "pub", "the tavern" },
  { "forest", "Elwynn's woods" }, { "farm", "the farmstead" }, { "farmer", "farmhand" }, { "ship", "vessel" }, { "road", "the King's road" },
  -- manner
  { "cool", "splendid" }, { "awesome", "splendid" }, { "amazing", "remarkable" }, { "nice", "fine" }, { "great", "excellent" }, { "good", "good" },
  { "bad", "ill" }, { "terrible", "dreadful" }, { "scary", "fearsome" }, { "weird", "peculiar" }, { "crazy", "mad" }, { "stupid", "foolish" }, { "idiot", "fool" },
  { "angry", "wroth" }, { "happy", "glad" }, { "sad", "sorrowful" }, { "tired", "weary" }, { "sick", "ill" }, { "hurt", "wounded" }, { "dead", "slain" }, { "die", "fall" }, { "kill", "slay" }, { "killed", "slew" },
  { "fast", "swift" }, { "slow", "slow" }, { "strong", "stout" }, { "brave", "valiant" }, { "coward", "craven" }, { "enemy", "foe" }, { "enemies", "foes" }, { "evil", "wicked" },
  { "luck", "fortune" }, { "lucky", "fortunate" }, { "unlucky", "ill-fated" }, { "luckily", "by good fortune" }, { "probably", "likely" }, { "very", "most" }, { "really", "truly" },
  { "yes", "aye" }, { "yeah", "aye" }, { "yep", "aye" }, { "nope", "nay" }, { "ha", "ha" },
  { "i think", "I believe" }, { "i don't know", "I could not say" }, { "i do not know", "I could not say" }, { "come on", "come, friends" },
  { "calm down", "steady yourself" }, { "relax", "be at ease" }, { "be careful", "have a care" }, { "take care", "Light keep you" },
  { "right now", "at once" }, { "soon", "ere long" }, { "tomorrow", "on the morrow" }, { "tonight", "this night" }, { "later", "anon" }, { "now", "now" },
  { "sword", "blade" }, { "weapon", "arms" }, { "armor", "mail" }, { "shield", "shield" },
  { "rumor", "word on the street" }, { "honest", "true" }, { "excuse me", "beg your pardon" },
  { "secret", "quiet matter" }, { "stranger", "stranger to these parts" }, { "journey", "road" },
}))

local thick = E.Compile({
  { "sir", "ser" }, { "good sir", "good ser" }, { "friend", "citizen" }, { "friends", "citizens" }, { "you", "you" },
  { "stop", "halt, citizen" }, { "hey", "you there" }, { "hello", "hail, citizen" }, { "goodbye", "the Light keep you" },
  { "okay", "very good" }, { "ok", "very good" }, { "alright", "very good" }, { "yes", "aye, ser" }, { "no", "nay" },
  { "i think", "it is my judgment" }, { "i want", "I desire" }, { "need", "require" },
  { "look", "behold" }, { "see", "behold", chance = 0.3 }, { "go", "proceed" }, { "come", "approach" }, { "give", "render" },
  { "ask", "entreat" }, { "tell", "inform" }, { "say", "declare" }, { "said", "declared" }, { "thing", "matter" }, { "things", "matters" },
  { "ale", "a flagon" }, { "monster", "beast" }, { "monsters", "beasts" }, { "thief", "cutpurse" }, { "thieves", "cutpurses" },
  { "defias", "the Defias scum" }, { "orcs", "the greenskins" }, { "orc", "greenskin" },
  -- "the horde" is matched first so it wins over the single-word rule below and doesn't
  -- double up into "the the Horde".
  { "the horde", "the Horde" }, { "horde", "the Horde" },
  { "big", "great" }, { "little", "small" }, { "lots of", "a great many" }, { "a lot of", "a great many" }, { "many", "a great many" },
  { "afraid", "afeared" }, { "scared", "afeared" }, { "forget", "forget" }, { "remember", "recall" }, { "wrong", "amiss" },
  { "citizen", "good citizen" }, { "trouble", "disturbance" },
})

local openers = { "Hark!", "Indeed.", "By the Light." }

-- Courtly cadence: questions get a polite lead, exclamations a Light-blessed tail.
local sentenceStyles = {
  question = { lead = { "Pray,", "Tell me," }, chance = 0.25 },
  exclamation = { tail = { "For the Alliance!", "Light be praised!", "For Stormwind!" }, chance = 0.2 },
  suggestive = { lead = { "I would propose we", "Might I suggest we" }, chance = 0.25 },
  imperative = { tail = { "If you please." }, chance = 0.15 },
}

ns.RegisterVoice({
  key = "human", label = "Human", kind = "race", raceTokens = { "Human", "KulTiran" }, faction = "Alliance", levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = text
    -- Nicknames run first so race-name words aren't shadowed by Human's own single-word swaps.
    s = E.Apply(s, E.Nicknames("human"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "heavy" and math.random() < 0.15 then s = E.Pick(openers) .. " " .. s end
    return s
  end,
})
