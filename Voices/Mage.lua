-- Mage: a class voice (not a race), available to any Horde mage regardless of race.
-- Arcane, academic, precise diction. Normal: scholarly vocabulary. Thick: pompous,
-- over-explains with arcane theory, occasionally mid-sentence.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", evidently", ", as I calculated" },
  yes = { "Yes", "Indeed", "Quite" },
  no = { "No", "Certainly not", "I think not" },
  ok = { "Very well", "Acceptable", "Fine" },
  nice = { "Fascinating", "Splendid", "Most impressive", "Elegant" },
  laugh = { "Ha", "*chuckles dryly*", "How amusing" },
  careful = { "Careful", "Do mind yourself", "Caution" },
  behind = { "Behind you" },
  heal = { "I require healing", "Mend me, please", "Healing, if you would" },
  mana = { "My mana is depleted", "I must conjure water", "Out of mana" },
  back = { "I have returned", "Back, the portal was smooth" },
  brb = { "Back momentarily", "A moment, research calls" },
  afk = { "Away a moment", "Stepping away, do not touch anything" },
  wp = { "Well done", "Competent work", "Splendid", "Well executed" },
  yw = { "You are welcome", "Think nothing of it" },
  idk = { "I do not know", "Unknown, fascinating", "I could not say" },
  agree = { "Agreed", "Quite so", "Precisely" },
  maybe = { "Perhaps", "Theoretically" },
  ofcourse = { "Of course", "Naturally", "Obviously" },
  noway = { "Impossible", "Absolutely not" },
  really = { "Really?", "Is that so?" },
  wow = { "Remarkable", "Fascinating", "My word" },
  damn = { "Blast", "Confound it", "Ugh" },
  ohno = { "Oh dear", "That is... problematic" },
  stop = { "Stop", "Hold" },
  go = { "Let us go", "Come along", "Hurry" },
  attack = { "Attack", "Burn them", "Unleash the arcane" },
  run = { "Blink away", "Retreat", "Fall back" },
  whatever = { "Whatever", "Irrelevant" },
  friend = { "friend", "colleague", "sir", "madam" },
  friends = { "friends", "colleagues" },
  please = { "Please", "If you would" },
  wait = { "Wait", "One moment", "Patience" },
  help = { "Help", "Assistance, please", "Aid me" },
  ready = { "Ready", "Spells prepared, ready", "Quite ready" },
  where = { "Where are you?", "Where has everyone gone?" },
  follow = { "Follow me", "This way" },
  omw = { "On my way", "Teleporting shortly" },
  inc = { "Incoming", "They approach" },
  sorry = { "My apologies", "Forgive me", "A miscalculation, sorry" },
  wb = { "Welcome back", "You return" },
  welcome = { "Welcome", "Welcome, colleague" },
  goodluck = { "Good fortune", "May your spells land true" },
  gtg = { "I must go", "Research calls" },
  fight = { "To battle", "Let the arcane fly" },
  why = { "Why?", "And the reasoning?", "Why, precisely?" },
  what = { "What?", "What is it now?", "Elaborate" },
  howlong = { "How long?", "How much longer? I have research waiting" },
  who = { "Who is that?", "And you are?" },
  anyone = { "Is anyone there?", "Anyone? Honestly" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Arcane greetings", "Greetings, fellow scholar", "Well met, colleague", "A fascinating meeting", "Greetings, a logical start", "Well met, fellow scholar" }
local greetBye = { "Until our paths recombine", "Farewell. Mind the portal", "Until the next lecture", "Until the next experiment", "Farewell; the data stands" }
local greetMorning, greetEvening, greetNight = { "Good morning. The ley lines hum", "Good morning, as calculated", "Morning. The ley lines are humming" }, { "Good evening. A fine hour for study", "Evening. A fine hour to review notes", "The day's results are in. Good evening" }, { "Good night. Sleep is a necessary inefficiency", "Rest well; the tomes will wait", "Good night; the hypothesis can wait", "Rest; the calculations can wait" }
local greetWhatNews = { "what is the variable in question", "state your query", "what requires my attention", "what do you need calculated", "speak your query", "specify the parameters", "what is the anomaly" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "the rest of you" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Arcane greetings" }, { "hello", "Arcane greetings" }, { "hi", "Greetings" },
  { "greetings", "Arcane greetings" }, { "goodbye", "Until our paths recombine" }, { "farewell", "Until our paths recombine" },
  { "bye", "Until our paths recombine" },
  { "how are you", { "theoretically well", "stable, as calculated", "my mana is replenished, thank you", "quite well, and you", "functioning within expected parameters" } },
  { "how are you today", { "theoretically well today", "stable today, as calculated", "my mana is replenished today, thank you", "quite well today, and you", "functioning within expected parameters today" } },
  { "how are you doing", { "theoretically well", "stable, as calculated", "my mana is replenished, thank you", "quite well, and you", "functioning within expected parameters" } },
  { "how's it going", { "theoretically well", "stable, as calculated", "my mana is replenished, thank you", "quite well, and you", "functioning within expected parameters" } },
  { "what's up", { "what is the variable in question", "state your query", "what requires my attention", "what do you need calculated", "speak your query" } },
  { "what is up", { "what is the variable in question", "state your query", "what requires my attention", "what do you need calculated", "speak your query" } },
  { "nice to meet you", { "a pleasure, academically speaking", "well met, fellow scholar", "an intriguing introduction", "glad to make your acquaintance", "welcome, I'm sure you'll prove interesting" } },
  { "pleased to meet you", { "a pleasure, academically speaking", "well met, fellow scholar", "an intriguing introduction", "glad to make your acquaintance", "welcome, I'm sure you'll prove interesting" } },
  { "my name is", { "I am designated", "the archives know me as", "my name, for the record, is", "I am called", "you may refer to me as" } },
  { "yes", "correct" }, { "aye", "correct" }, { "ok", "acceptable" }, { "okay", "acceptable" },
  { "very well", "acceptable" }, { "alright", "acceptable" }, { "all right", "acceptable" },
  { "sure", "certainly" }, { "indeed", "precisely" }, { "no", "incorrect" },
  { "thank you", { "much appreciated, colleague", "noted, with gratitude", "you have my thanks" } }, { "thanks", { "much appreciated, colleague", "noted, with gratitude", "you have my thanks" } },
  { "sorry", "a calculation error on my part" }, { "my apologies", "a calculation error on my part" },
  { "good luck", "may your variables align" }, { "see you later", "until our equations intersect again" },
  { "wow", "fascinating" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "colleague" }, { "friends", "colleagues" }, { "enemy", "the uninformed" }, { "enemies", "the uninformed" },
  { "everyone", "the whole faculty" }, { "people", "scholars" }, { "home", "the tower" }, { "house", "the tower" },
  { "fast", "instantaneous" }, { "quickly", "instantaneously" }, { "run", "teleport, figuratively" },
  { "fight", "engage theoretically" }, { "kill", "neutralize" }, { "angry", "destabilized" }, { "mad", "destabilized" },
  { "happy", "intellectually satisfied" }, { "tired", "mana-depleted" }, { "weary", "mana-depleted" },
  { "gold", "research funding" }, { "money", "research funding" }, { "hurry", "with haste, precisely" },
  { "afraid", "uncertain of the outcome" }, { "scared", "uncertain of the outcome" },
  { "obvious", "self-evident" },
}))

local thick = E.Compile({
  { "i am", "I am, as my calculations show," }, { "i will", "I shall, theoretically" }, { "i think", "my hypothesis is" },
  { "please", "if you would be so precise as to" }, { "going to", "intend to" }, { "want to", "desire to" },
})

-- Precise and clinical: questions demand clarification, exclamations read as findings,
-- suggestions as logical proposals.
local sentenceStyles = {
  question = { lead = { "State the problem:", "Clarify:" }, chance = 0.25 },
  exclamation = { tail = { "Fascinating.", "A noteworthy result." }, chance = 0.2 },
  suggestive = { lead = { "I propose we", "Logically, we should" }, chance = 0.25 },
}

-- Academic footnotes: the Kirin Tor habit of hedging every claim with a precise qualifier.
local footnotes = { "(approximately)", "(per my calculations)", "(assuming standard conditions)", "(pending peer review)", "(citation needed)", "(within acceptable margin of error)" }

local genderSwaps = {
  female = { sir = "madam" },
  male = { madam = "sir" },
}

ns.RegisterVoice({
  key = "mage", label = "Mage", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("mage"))
    if level == "heavy" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and math.random() < (level == "heavy" and 0.12 or 0.03) then
      s = s .. " " .. E.Pick(footnotes)
    end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
