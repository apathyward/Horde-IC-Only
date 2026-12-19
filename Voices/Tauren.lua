-- Tauren: calm and unhurried, full sentences, the sun and moon for time, the Earth Mother for everything else.
-- Normal: measured wording. Thick: elder speech (shall and must, the long pause, Taur-ahe words).
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", friend", ", walk with the Earth Mother" },
  yes = { "Yes", "It is so", "The Earth Mother agrees" },
  no = { "No", "It is not so" },
  ok = { "Very well", "It shall be so", "That is good" },
  nice = { "That is good", "Well made", "The ancestors smile on that", "Good, good" },
  laugh = { "*rumbles a laugh*", "Ho ho ho", "Hmm, heh" },
  careful = { "Tread carefully", "Watch your step, friend", "Be wary" },
  behind = { "Behind you, friend" },
  heal = { "My wounds run deep, mend me", "Healer, I need your touch", "I need mending" },
  mana = { "My spirit runs thin", "My well runs dry" },
  back = { "I have returned to the herd", "I am back, friends" },
  brb = { "A moment, I return soon", "I step away but a moment" },
  afk = { "I must walk a while", "Away from the fire a moment" },
  wp = { "Well done, friend", "A good hunt", "You honor the ancestors", "The herd is proud" },
  yw = { "It was nothing, friend", "The Earth Mother provides" },
  idk = { "I do not know", "The winds have not told me" },
  agree = { "It is so", "I walk with you on this", "The herd agrees" },
  maybe = { "Perhaps", "The winds may change" },
  ofcourse = { "Of course, friend", "Naturally" },
  noway = { "That cannot be", "No, never" },
  really = { "Is that so?", "Truly?" },
  wow = { "By the Earth Mother", "An Shu'halo..." },
  damn = { "Bah", "The spirits frown" },
  ohno = { "Earth Mother protect us", "This is ill" },
  stop = { "Hold", "Be still" },
  go = { "Let us walk", "Come, friends", "Onward, slow and sure" },
  attack = { "Strike true", "Charge", "For the Earth Mother" },
  run = { "Fall back", "Away, quickly", "Retreat to the plains" },
  whatever = { "As the wind wills", "It matters little" },
  friend = { "friend", "brother", "sister" },
  friends = { "friends", "my herd" },
  please = { "I ask you, friend", "Please, friend" },
  wait = { "Hold a moment", "Patience, friend", "Wait, friend" },
  help = { "I need aid", "Help me, friends", "Lend me your strength" },
  ready = { "I am ready", "The herd is ready", "My totem stands ready" },
  where = { "Where do you walk, friend?", "Where is the herd?" },
  follow = { "Walk with me", "Follow, friends" },
  omw = { "I come", "I am on my way, slow and steady" },
  inc = { "They come", "Enemies approach" },
  sorry = { "Forgive me, friend", "I have erred", "My apologies, friend" },
  wb = { "Welcome back to the herd", "You return, good" },
  welcome = { "Be welcome, friend", "Welcome to the plains" },
  goodluck = { "May the Earth Mother watch you", "Walk with the ancestors" },
  gtg = { "I must walk on", "The plains call me" },
  fight = { "To battle", "Let us fight, friends" },
  why = { "Why, friend?", "For what reason?", "Tell me why" },
  what = { "What is it?", "What has happened?", "Speak, friend" },
  howlong = { "How long?", "How many sunrises?" },
  who = { "Who walks there?", "Who is that, friend?" },
  anyone = { "Is anyone there?", "Does the herd hear me?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Greetings, friend", "Well met beneath the sun", "May the Earth Mother smile on you", "Peace to you", "The Earth Mother sees you", "Peace walks with you" }
local greetBye = { "Walk with the Earth Mother", "May your path be gentle", "We will meet again beneath the sun", "May your hooves find steady ground", "Until the herd gathers again" }
local greetMorning, greetEvening, greetNight = { "May the sun greet you", "An'she rises; good morning", "An'she greets the plains" }, { "The sun walks low; good evening", "The herd rests as the sun falls" }, { "May the moon watch over you", "Rest beneath Mu'sha" }
local greetWhatNews = { "what troubles you", "what weighs on you", "what brings you to me", "what do you seek", "what is on your mind", "what has the wind carried to you" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "my friends", "the herd" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "greetings" }, { "hello", "greetings" }, { "hi", "greetings" }, { "hey", "greetings" },
  { "how are you", { "how do you fare", "how walks the day with you", "the Earth Mother keeps me well", "I stand steady, and you", "all is calm with me" } },
  { "how are you today", { "how fares this sun with you", "how walks this day with you", "the Earth Mother keeps me well today", "I stand steady this day", "all is calm with me today" } },
  { "how are you doing", { "how do you fare", "the Earth Mother keeps me well", "I stand steady, and you", "all is calm with me", "how walks the day with you" } },
  { "how's it going", { "how do you fare", "the Earth Mother keeps me well", "I stand steady, and you", "all is calm with me", "how walks the day with you" } },
  { "what's up", { "what troubles you", "what weighs on you", "what brings you to me", "what do you seek", "what is on your mind" } },
  { "what is up", { "what troubles you", "what weighs on you", "what brings you to me", "what do you seek", "what is on your mind" } },
  { "nice to meet you", { "it is good to walk beside you", "the Earth Mother smiles on this meeting", "I am glad to know you", "well met, friend", "it is good to share this path" } },
  { "pleased to meet you", { "it is good to walk beside you", "the Earth Mother smiles on this meeting", "I am glad to know you", "well met, friend", "it is good to share this path" } },
  { "my name is", { "I am known as", "I am called", "they name me", "you may call me", "my name is" } },
  { "goodbye", "walk with the Earth Mother" }, { "farewell", "walk with the Earth Mother" },
  { "bye", "walk with the Earth Mother" }, { "see you", "we will meet again beneath the sun" },
  { "thank you very much", "you honor me" }, { "thank you", { "my thanks", "I thank you" } },
  { "thanks", "my thanks" }, { "good luck", "may the winds be at your back" },
  { "good morning", "may the sun greet you" }, { "good night", "may the moon watch over you" },
  { "hurry up", "make haste" }, { "hurry", "make haste" },
  { "years", "winters" }, { "year", "winter" }, { "months", "moons" }, { "month", "moon" },
  { "horse", "kodo" }, { "horses", "kodos" }, { "family", "tribe" }, { "awesome", "wondrous" },
  { "amazing", "wondrous" }, { "great", "fine" }, { "wow", "such wonder" },
  { "friend", "friend" }, { "friends", "friends" },
  { "oh my god", "by the Earth Mother" }, { "good heavens", "by the Earth Mother" },
  { "very well", "so be it" }, { "ok", "so be it" }, { "okay", "so be it" }, { "alright", "so be it" },
  { "sure", "so be it" },
  { "ha", "hoh" }, { "ha ha", "hoh hoh" }, { "hah", "hoh" }, { "heh", "hoh" },
  { "quickly", "swiftly" }, { "fast", "swift" }, { "slow", "patient" }, { "angry", "troubled" },
  { "mad", "troubled" }, { "scared", "uneasy" }, { "afraid", "uneasy" }, { "crazy", "wild" },
  { "monster", "beast" }, { "monsters", "beasts" }, { "tired", "weary" },
  { "tomorrow", "when the sun rises again" }, { "yesterday", "before the last sunrise" },
  -- time by the sun and moon
  { "morning", "sunrise" }, { "evening", "dusk" }, { "noon", "high sun" }, { "midnight", "deep moon" },
  { "week", "seven suns" }, { "minute", "moment" }, { "later", "when the sun has moved" },
  { "forever", "until the sun fades" }, { "always", "beneath every sun", chance = 0.5 },
  -- family and people
  { "kid", "calf" }, { "kids", "calves" }, { "baby", "calf" }, { "child", "calf" }, { "children", "calves" },
  { "younglings", "calves" }, { "youngling", "calf" }, { "i understand", "I hear your words" },
  { "see you later", "we will meet again beneath the sun" },
  { "boy", "young one" }, { "girl", "young one" }, { "mom", "mother" }, { "mum", "mother" }, { "dad", "father" },
  { "people", "folk" }, { "old man", "elder" }, { "old woman", "elder" }, { "leader", "chieftain" },
  { "boss", "chieftain" }, { "enemy", "foe" }, { "enemies", "foes" },
  -- manner
  { "sorry", "forgive me" }, { "my apologies", "forgive me" }, { "no problem", "it is no burden" },
  { "problem", "burden" }, { "idea", "thought" }, { "careful", "watchful" }, { "be careful", "walk with care" },
  { "calm down", "find peace" }, { "relax", "find peace" }, { "wait", "be patient" },
  { "dangerous", "perilous" }, { "danger", "peril" }, { "stop", "halt" }, { "please", "if it pleases the Earth Mother", chance = 0.3 },
  { "very", "truly", chance = 0.5 }, { "big", "great" }, { "huge", "mighty" }, { "food", "sustenance" },
  { "sleep", "rest" }, { "died", "returned to the Earth Mother" }, { "dead", "gone to the spirits" },
  { "i do not know", "the winds have not told me", chance = 0.6 }, { "maybe", "perhaps" },
  { "luck", "fortune" }, { "lucky", "fortunate" }, { "bored", "restless" }, { "boring", "wearying" },
  -- the Earth Mother's way
  { "city", "settlement" }, { "town", "camp" }, { "house", "lodge" }, { "home", "hearth" },
  { "job", "calling" }, { "work", "labor" }, { "learn", "gain wisdom" }, { "teach", "share wisdom" },
  { "smart", "wise" }, { "stupid", "unwise" }, { "old", "venerable" }, { "quiet", "still" },
  { "busy", "occupied" }, { "fun", "joyful" }, { "party", "gathering" }, { "meeting", "council" },
  { "important", "of great weight" }, { "cheat", "deceive" }, { "steal", "take what is not yours" },
  { "lie", "speak falsely" }, { "liar", "false-tongue" }, { "honest", "true of word" }, { "truth", "truth" },
  { "peace", "balance" }, { "calm", "at peace" }, { "angry", "troubled" }, { "grass", "grass" },
  { "hurry", "make haste" }, { "rush", "haste" }, { "wise", "wise" }, { "forest", "wood" },
  { "gold", "coin" }, { "fight", "fight" }, { "enough", "enough" }, { "sit", "rest" }, { "stand", "rise" },
  { "yell", "call out" }, { "shout", "call out" }, { "talk", "speak" }, { "chat", "speak" },
  { "dance", "dance" }, { "cook", "prepare the meal" }, { "healing", "mending" }, { "heal", "mend" },
  { "they say", "the elders say", chance = 0.4 },
  -- formal register: hedging and casual filler become measured speech
  { "i guess", "I suppose" }, { "i suppose", "I suppose" }, { "kind of", "somewhat" }, { "sort of", "somewhat" },
  { "a bit", "somewhat" }, { "stuff", "things" }, { "you need to", "you must" }, { "i need to", "I must" },
  { "if i were you", "were I in your place" }, { "whatever you want", "as you wish" },
  { "no matter what", "whatever comes" }, { "why don't you", "would you not consider" },
  { "you should", "you would do well to" }, { "i'd say", "I would say" },
  { "secret", "hidden truth" }, { "journey", "long walk" }, { "stranger", "wanderer" },
  { "brave", "strong of heart" }, { "coward", "fearful one" }, { "harsh", "unkind" },
  { "rumor", "whisper on the wind" },
}))

local thick = E.Compile({
  { "thank you so much", "nechi owachi" }, { "thank you", "nechi owachi" }, { "thanks", "nechi owachi" },
  { "farewell", "ish-ne-alo por-ah" }, { "goodbye", "ish-ne-alo por-ah" },
  { "so be it", "theia-shoush ahmen" }, { "yes", { "yes", "aho" } }, { "aye", "aho" },
  { "the sun", "An'she" }, { "the moon", "Mu'sha" }, { "today", "this sun" },
  { "days", "suns" }, { "tonight", "this night" }, { "day", "sun" }, { "night", "moon" },
  { "i think", "my heart tells me" }, { "i believe", "my heart tells me" },
  { "i will", "I shall" }, { "we will", "we shall" }, { "you will", "you shall" },
  { "you should", "you would do well to" }, { "we should", "we must" }, { "i should", "I must" },
  { "i want to", "I wish to" }, { "want to", "wish to" }, { "need to", "must" },
  { "can you", "might you" }, { "can i", "may I" }, { "could you", "would you be so kind as to" },
  { "kill", "bring down" }, { "killed", "brought down" }, { "fight", "hunt" }, { "run", "race" },
  { "really", "truly", chance = 0.5 }, { "now", "this moment" }, { "soon", "before the next sunrise" },
  { "elder", "wise one" }, { "ritual", "rite of the ancestors" },
})

local openers = { "Hmm.", "Ah.", "Hm." }

-- Calm and measured: questions get a gentle lead-in, exclamations are softened rather than
-- amplified, and suggestions are framed as counsel rather than command.
local sentenceStyles = {
  question = { lead = { "Tell me, young one,", "The Earth Mother asks:" }, chance = 0.25 },
  exclamation = { tail = { "The spirits hear you.", "So the Earth Mother wills it." }, chance = 0.2 },
  suggestive = { lead = { "Perhaps the herd should", "I counsel that we" }, chance = 0.25 },
}

-- Thick elders pause often: one comma or the gap after a short first clause becomes "...".
local function pause(s)
  local spots = {}
  for a, b in s:gmatch("(),%s+()") do spots[#spots + 1] = { a, b } end
  if #spots == 0 then return s end
  local p = E.Pick(spots)
  return s:sub(1, p[1] - 1) .. "... " .. s:sub(p[2])
end

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "tauren", label = "Tauren", kind = "race", raceTokens = { "Tauren" }, faction = "Horde", levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    -- Nicknames run first so a multi-word race name (e.g. "night elf") is locked in before
    -- Tauren's own single-word swaps below (e.g. "night" -> "moon") can break it up.
    s = E.Apply(s, E.Nicknames("tauren"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    if level == "heavy" and ctx.extras and math.random() < 0.6 then s = pause(s) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if level == "heavy" and ctx.extras and math.random() < 0.15 then s = E.Pick(openers) .. " " .. s end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
