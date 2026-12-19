-- Kaldorei Night Elf: ancient, solemn, unhurried. Elune in place of luck and gods, no contractions, the moon
-- and the forest everywhere, Darnassian phrases. Normal: the solemn register. Thick: adds the Darnassian words.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", friend", ", by Elune" },
  yes = { "It is so", "Yes", "Elune wills it", "Indeed" },
  no = { "No", "It is not so", "That cannot be" },
  ok = { "Very well", "So be it", "As Elune wills" },
  nice = { "Elune smiles on this", "How fine", "That is well", "A blessing" },
  laugh = { "*soft laugh*", "Ha, you amuse me", "*smiles faintly*", "Heh" },
  careful = { "Tread carefully", "Be watchful", "Caution, friend" },
  behind = { "Behind you, the shadows move" },
  heal = { "I need Elune's mercy, heal me", "My wounds are deep, mend me", "Healer, I have need of you" },
  mana = { "My power wanes", "I need a moment under the moon, I am drained" },
  back = { "I have returned", "I am here once more" },
  brb = { "I will return with the next moonrise", "A moment, I must step into the shadows", "I return shortly" },
  afk = { "I step away, the forest calls", "Away a moment" },
  wp = { "Well fought", "Elune honors you", "The ancients would be proud", "A worthy hunt" },
  yw = { "It was nothing", "Think nothing of it", "Elune guides us both" },
  idk = { "I do not know", "That is hidden from me", "Even the ancients cannot say" },
  agree = { "It is so", "I agree", "We are of one mind" },
  maybe = { "Perhaps", "Time will tell", "It may be" },
  ofcourse = { "Of course", "Naturally", "It shall be so" },
  noway = { "Never", "That cannot be" },
  really = { "Truly?", "Is that so?", "You surprise me" },
  wow = { "By Elune", "Elune be praised", "Goddess", "Astonishing" },
  damn = { "Curse this", "Elune give me patience", "A shadow on this day" },
  ohno = { "No", "Elune protect us", "This is ill" },
  stop = { "Hold", "Be still", "Stay your hand" },
  go = { "Let us go", "Onward", "Move swiftly", "Come" },
  attack = { "For Kalimdor", "Ande'thoras-ethil", "Strike now", "For the Kaldorei" },
  run = { "Fall back", "Into the trees", "Flee" },
  whatever = { "As you wish", "It is of no matter" },
  friend = { "friend", "young one", "brother", "sister" },
  friends = { "friends", "everyone", "all of you" },
  please = { "Please", "I ask this of you", "If you would" },
  wait = { "Wait", "Patience", "A moment" },
  help = { "I need aid", "Help me", "To my side" },
  ready = { "I am ready", "Ready", "The moon is high, I am ready" },
  where = { "Where are you, friend?", "Where has everyone gone?" },
  follow = { "Follow me", "Walk with me", "This way" },
  omw = { "I am coming", "I come", "On my way" },
  inc = { "They come", "Enemies approach", "Incoming" },
  sorry = { "Forgive me", "I am sorry", "My apologies" },
  wb = { "Welcome back, friend", "You return" },
  welcome = { "Welcome", "Ishnu-alah, welcome" },
  thanks = { "My thanks", "Thank you, friend", "Elune bless you for it" },
  goodluck = { "Elune be with you", "Elune-adore, go with her light", "May the moon light your path" },
  gtg = { "I must go", "The forest calls me away", "I take my leave" },
  fight = { "To battle", "Let us fight", "Draw your blades" },
  why = { "Why?", "For what purpose?", "And why is that?" },
  what = { "What is it?", "What has happened?", "Speak" },
  howlong = { "How long?", "How much longer must we wait?" },
  who = { "Who walks there?", "And who are you?" },
  anyone = { "Is anyone there?", "Does anyone hear me?" },
}
-- Greetings and partings in this voice's own idiom.
local greetHello = { "Ishnu-alah", "Elune-adore, friend", "Greetings, friend", "Well met, young one", "The moon lights your path, welcome", "The moon watches our meeting", "Be welcome under Elune's light" }
local greetBye = { "Ande'thoras-ethil", "Elune be with you", "Until the next moonrise", "Walk in Elune's light", "Farewell, friend", "Walk gently, friend", "Until the forest calls us together again" }
local greetMorning, greetEvening, greetNight = { "The sun rises, good morning", "A good morning to you", "The sun finds the ancient trees; good morning" }, { "Good evening, friend", "The moon rises, good evening", "The forest grows quiet; good evening" }, { "Elune watch over your rest", "Good night, friend" }
local greetWhatNews = { "what news from the forest", "what word do you bring", "what has the moon shown you", "what news", "how fares the world", "what does the forest whisper to you" }
local greetHowAreYou = { "how do you fare", "I am well, and you", "Elune keeps me, and you", "I fare well, friend", "well enough, young one" }
local greetMeet = { "ishnu-alah, friend", "it is good to meet you", "well met, friend", "Elune smiles on our meeting", "welcome, friend" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "friends" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews }, { "what's up", greetWhatNews }, { "what is up", greetWhatNews },
  { "how are you", greetHowAreYou }, { "how are you today", greetHowAreYou }, { "how are you doing", greetHowAreYou }, { "how's it going", greetHowAreYou },
  { "nice to meet you", greetMeet }, { "pleased to meet you", greetMeet },
  { "my name is", { "I am called", "I am", "I am known as", "the name I carry is", "you may call me" } },
  -- address
  { "man", "friend" }, { "dude", "friend" }, { "bro", "brother" }, { "guys", "friends" }, { "guy", "one" }, { "kid", "young one" }, { "kids", "young ones" }, { "child", "young one" }, { "children", "young ones" },
  { "girl", "young one" }, { "boy", "young one" }, { "everyone", "all of you" }, { "everybody", "all of you" }, { "old man", "elder" }, { "old woman", "elder" },
  -- Kaldorei life
  { "god", "Elune" }, { "gods", "Elune" }, { "goddess", "Elune" }, { "church", "the temple" }, { "pray", "pray to Elune" }, { "priest", "priestess" }, { "moon", "Elune's light" },
  { "luck", "Elune's favor" }, { "lucky", "favored by Elune" }, { "unlucky", "forsaken by Elune" }, { "luckily", "by Elune's grace" }, { "good luck", "Elune be with you" },
  { "home", "the forest" }, { "city", "the city" }, { "town", "the village" }, { "house", "dwelling" }, { "forest", "the ancient forest" }, { "tree", "ancient" }, { "trees", "ancients" }, { "woods", "the forest" },
  { "cat", "nightsaber" }, { "horse", "nightsaber" }, { "mount", "nightsaber" }, { "bird", "hippogryph" }, { "owl", "wise one" }, { "dog", "hound" },
  { "bow", "bow" }, { "arrow", "arrow" }, { "sword", "glaive" }, { "weapon", "glaive" }, { "knife", "blade" },
  { "night", "the hours of Elune" }, { "tonight", "this night" }, { "today", "this day" }, { "tomorrow", "when the moon next rises" }, { "later", "in time" }, { "soon", "ere long" },
  { "year", "season" }, { "years", "seasons" }, { "hour", "passing of the moon" }, { "minute", "moment" }, { "minutes", "moments" }, { "week", "turning of the moon" },
  { "beer", "moonberry wine" }, { "drink", "moonberry wine" }, { "alcohol", "moonberry wine" }, { "bar", "the inn" }, { "pub", "the inn" }, { "drunk", "wine-touched" }, { "food", "forest fare" },
  -- manner
  { "cool", "fine" }, { "awesome", "wondrous" }, { "amazing", "wondrous" }, { "nice", "fine" }, { "great", "great" }, { "beautiful", "radiant" }, { "pretty", "fair" },
  { "bad", "ill" }, { "terrible", "grievous" }, { "scary", "fell" }, { "weird", "strange" }, { "crazy", "touched by madness" }, { "stupid", "foolish" }, { "idiot", "foolish one" },
  { "angry", "wrathful" }, { "happy", "glad" }, { "sad", "sorrowful" }, { "tired", "weary" }, { "sick", "ailing" }, { "hurt", "wounded" }, { "dead", "returned to the earth" }, { "die", "pass into shadow" }, { "kill", "slay" }, { "killed", "slew" },
  { "fast", "swift" }, { "slow", "unhurried" }, { "strong", "mighty" }, { "brave", "valiant" }, { "coward", "craven" }, { "enemy", "foe" }, { "enemies", "foes" }, { "evil", "fel" }, { "demon", "demon" }, { "demons", "the Legion's spawn" },
  { "very", "most" }, { "really", "truly" }, { "probably", "likely" }, { "yes", "it is so" }, { "yeah", "yes" }, { "yep", "yes" }, { "nope", "no" },
  { "ha", "heh" }, { "i think", "I believe" }, { "i don't know", "I do not know" }, { "come on", "come" }, { "calm down", "be at peace" }, { "relax", "be at peace" },
  { "be careful", "tread carefully" }, { "take care", "Elune watch over you" }, { "right now", "at once" }, { "wait", "wait" }, { "hurry", "make haste" },
  { "new", "young" }, { "young", "young" }, { "old", "ancient" }, { "ancient", "ancient" }, { "long time", "an age" }, { "forever", "ten thousand years" }, { "ages", "ten thousand years" },
  { "humans", "the short-lived" }, { "human", "short-lived one" }, { "elf", "kaldorei" }, { "elves", "kaldorei" },
  { "stranger", "one unknown to me" }, { "courage", "valor" }, { "honest", "true of word" },
  { "secret", "hidden truth" }, { "rumor", "tale carried on the wind" }, { "journey", "long path" },
}))

local thick = E.Compile({
  { "thank you", "ishnu-dal-dieb" }, { "thanks", "ishnu-dal-dieb" }, { "friend", "dalah'surfal" }, { "friends", "dalah'surfal" },
  { "goodbye", "ande'thoras-ethil" }, { "farewell", "ande'thoras-ethil" }, { "hello", "ishnu-alah" }, { "greetings", "ishnu-alah" },
  { "good luck", "Elune-adore" }, { "blessing", "Elune's blessing" }, { "the forest", "Ashenvale" }, { "forest", "Ashenvale" },
  { "warrior", "sentinel" }, { "warriors", "sentinels" }, { "soldier", "sentinel" }, { "soldiers", "sentinels" }, { "guard", "sentinel" }, { "guards", "sentinels" },
  { "hunter", "huntress" }, { "druid", "shan'do" }, { "teacher", "shan'do" }, { "master", "shan'do" }, { "student", "thero'shan" }, { "apprentice", "thero'shan" },
  { "orc", "green-skinned despoiler" }, { "orcs", "green-skinned despoilers" },
  -- "the horde" is matched first so it wins over the single-word rule below and doesn't
  -- double up into "the the Horde".
  { "the horde", "the Horde" }, { "horde", "the Horde" }, { "monster", "fell beast" }, { "monsters", "fell beasts" },
  { "world", "Azeroth" }, { "earth", "the world-soul" }, { "ground", "the earth" }, { "sky", "the heavens" }, { "stars", "Elune's tears" }, { "star", "Elune's tear" },
  { "i am", "I am" }, { "want", "wish" }, { "need", "have need of" }, { "look", "behold" }, { "see", "behold", chance = 0.3 }, { "big", "vast" }, { "small", "slight" },
  { "afraid", "fearful" }, { "scared", "fearful" }, { "remember", "recall" }, { "forget", "let fade" }, { "wrong", "amiss" }, { "fine", "well" },
  { "temple", "Temple of Elune" }, { "priestess", "Sister of Elune" }, { "night sky", "Elune's veil" },
})

local openers = { "Hm.", "Elune guide us.", "Listen." }

-- Solemn cadence: questions get a quiet lead, exclamations an Elune tail.
local sentenceStyles = {
  question = { lead = { "Tell me,", "I would know," }, chance = 0.25 },
  exclamation = { tail = { "Elune be praised!", "For Kalimdor!", "The ancients stir!" }, chance = 0.2 },
  suggestive = { lead = { "I would counsel that we", "Let us" }, chance = 0.25 },
  imperative = { tail = { "Go, and be swift." }, chance = 0.1 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "nightelf", label = "Night Elf", kind = "race", raceTokens = { "NightElf" }, faction = "Alliance", levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    -- Nicknames run first so race-name words aren't shadowed by Night Elf's own single-word swaps.
    s = E.Apply(s, E.Nicknames("nightelf"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "heavy" and math.random() < 0.15 then s = E.Pick(openers) .. " " .. s end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
