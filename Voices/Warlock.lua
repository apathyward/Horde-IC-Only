-- Warlock: a class voice (not a race), available to any Horde warlock regardless of race.
-- Dark, pact-bound, politely sinister speech. Normal: fel/demonic vocabulary. Thick:
-- more overtly menacing, with an occasional cold chuckle.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", mortal", ", the shadows agree" },
  yes = { "Yes", "Oh, yes", "Indeed" },
  no = { "No", "I think not", "No, pet" },
  ok = { "Very well", "As you wish", "Fine" },
  nice = { "Delicious", "Delightful", "How wicked", "Most pleasing" },
  laugh = { "Heh heh", "*laughs darkly*", "Hah" },
  careful = { "Careful", "Mind yourself, the shadows bite", "Caution" },
  behind = { "Behind you, mortal" },
  heal = { "I require healing", "Mend me, I have souls to collect", "Heal me, mortal" },
  mana = { "My mana wanes", "I need to tap", "Low on mana, a moment" },
  back = { "I have returned", "Back from the Nether" },
  brb = { "Back shortly, the demons can wait", "A moment" },
  afk = { "Away a moment", "Stepping into the shadows a moment" },
  wp = { "Well done", "Wicked work", "The void is pleased" },
  yw = { "You are welcome", "Think nothing of it, mortal" },
  idk = { "I do not know", "Even the demons do not know" },
  agree = { "Agreed", "Indeed", "Quite so" },
  maybe = { "Perhaps", "For a price, perhaps" },
  ofcourse = { "Of course", "Naturally" },
  noway = { "Never", "Not even for a soul" },
  really = { "Really?", "Oh, really?" },
  wow = { "My, my", "The void stirs" },
  damn = { "Curses", "Blast", "Nether take it" },
  ohno = { "Oh dear", "This bodes ill" },
  stop = { "Stop", "Hold, mortal" },
  go = { "Let us go", "Come, the shadows wait", "Onward" },
  attack = { "Attack", "Burn them", "Let the shadows feast" },
  run = { "Fall back", "Retreat", "Flee, mortals" },
  whatever = { "Whatever", "It matters not to the void" },
  friend = { "friend", "mortal", "brother", "sister" },
  friends = { "friends", "mortals" },
  please = { "Please", "If you would, mortal" },
  wait = { "Wait", "One moment", "Patience" },
  help = { "Help", "Aid me", "I require assistance" },
  ready = { "Ready", "The demons are ready", "Prepared" },
  where = { "Where are you?", "Where have you all gone?" },
  follow = { "Follow me", "This way, mortals" },
  omw = { "On my way", "I come" },
  inc = { "Incoming", "They approach, fresh souls" },
  sorry = { "My apologies", "Forgive me", "A regrettable error" },
  wb = { "Welcome back", "You return, good" },
  welcome = { "Welcome", "Welcome to the shadows" },
  goodluck = { "Good fortune", "May the void favor you" },
  gtg = { "I must go", "The Nether calls" },
  fight = { "To battle", "Let the shadows loose" },
  why = { "Why?", "Why indeed?", "Explain yourself" },
  what = { "What?", "What now?", "What has happened, hm?" },
  howlong = { "How long?", "How long must I suffer this wait?" },
  who = { "Who is that?", "Who dares?" },
  anyone = { "Is anyone there?", "Anyone? Or only the shadows?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "A pleasure, I'm sure", "Greetings, mortal", "Ah, another soul", "Well met... for now", "Ah, you've come", "Welcome to my circle, mortal" }
local greetBye = { "Until the pact calls again", "Farewell. Guard your soul", "Go. The void remembers you", "The pact remembers you", "Until the shadows call again" }
local greetMorning, greetEvening, greetNight = { "Good morning, though the dark suits me better", "Morning; the dark lingers a while yet", "Good morning, such as it is" }, { "Good evening. The shadows lengthen beautifully", "Evening; finally, comfortable", "The shadows stretch. Good evening" }, { "Good night. Something always watches", "Rest, if you dare", "Sleep, if the shadows allow it", "Good night; something is always watching" }
local greetWhatNews = { "what do you want of me", "speak your bargain", "what brings you to my circle", "what is it now", "name your price", "what's your offer", "what do you seek from the void" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "the lot of you" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "A pleasure, I'm sure" }, { "hello", "A pleasure, I'm sure" }, { "hi", "Greetings" },
  { "greetings", "A pleasure, I'm sure" }, { "goodbye", "Until the pact calls again" }, { "farewell", "Until the pact calls again" },
  { "bye", "Until the pact calls again" },
  { "how are you", { "thriving, as always", "my power holds steady", "quite content, thank you", "well, and you", "never better, truly" } },
  { "how are you today", { "thriving today, as always", "my power holds steady today", "quite content today, thank you", "well today, and you", "never better today, truly" } },
  { "how are you doing", { "thriving, as always", "my power holds steady", "quite content, thank you", "well, and you", "never better, truly" } },
  { "how's it going", { "thriving, as always", "my power holds steady", "quite content, thank you", "well, and you", "never better, truly" } },
  { "what's up", { "what do you want of me", "speak your bargain", "what brings you to my circle", "what is it now", "name your price" } },
  { "what is up", { "what do you want of me", "speak your bargain", "what brings you to my circle", "what is it now", "name your price" } },
  { "nice to meet you", { "how delightful, another soul", "a pleasure, truly", "welcome to my circle", "well, aren't you interesting", "a fine new acquaintance" } },
  { "pleased to meet you", { "how delightful, another soul", "a pleasure, truly", "welcome to my circle", "well, aren't you interesting", "a fine new acquaintance" } },
  { "my name is", { "you may call me", "the pact knows me as", "I am named", "my name, for now, is", "I go by" } },
  { "yes", "but of course" }, { "aye", "but of course" }, { "ok", "agreed" }, { "okay", "agreed" },
  { "very well", "agreed" }, { "alright", "agreed" }, { "all right", "agreed" },
  { "sure", "but of course" }, { "indeed", "quite so" }, { "no", "I refuse" },
  { "thank you", { "how generous of you", "my thanks, for what it's worth", "noted, mortal" } }, { "thanks", { "how generous of you", "my thanks, for what it's worth", "noted, mortal" } },
  { "sorry", "a small miscalculation" }, { "my apologies", "a small miscalculation" },
  { "good luck", "may your pacts hold" }, { "see you later", "until our paths bind again" },
  { "wow", "how delicious" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "ally of convenience" }, { "friends", "allies of convenience" }, { "enemy", "prey" }, { "enemies", "prey" },
  { "everyone", "all present" }, { "people", "souls" }, { "home", "my sanctum" }, { "house", "my sanctum" },
  { "fast", "swift as fel fire" }, { "quickly", "swiftly as fel fire" }, { "run", "flee, if you must" },
  { "fight", "unleash the fel" }, { "kill", "consume" }, { "angry", "seething" }, { "mad", "seething" },
  { "happy", "delighted, truly" }, { "tired", "drained" }, { "weary", "drained" },
  { "gold", "tribute" }, { "money", "tribute" }, { "hurry", "swiftly, before I lose patience" },
  { "afraid", "wary, as you should be" }, { "scared", "wary, as you should be" },
}))

local thick = E.Compile({
  { "i am", "I am, by my pact," }, { "i will", "I shall" }, { "i think", "my sources tell me" },
  { "please", "if you insist" }, { "going to", "intend to" }, { "want to", "desire to" },
})

local chuckles = { "Heh heh.", "A pleasant arrangement.", "The pact is pleased.", "How deliciously predictable.", "The void takes note." }

-- Sly and transactional: questions probe for leverage, exclamations are relished, suggestions a bargain.
local sentenceStyles = {
  question = { lead = { "Name your query:", "Speak your bargain:" }, chance = 0.25 },
  exclamation = { tail = { "How delicious.", "The pact is pleased." }, chance = 0.2 },
  suggestive = { lead = { "I propose we", "Let us, by the pact," }, chance = 0.25 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "warlock", label = "Warlock", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("warlock"))
    if level == "heavy" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and math.random() < (level == "heavy" and 0.12 or 0.03) then
      s = s .. " " .. E.Pick(chuckles)
    end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
