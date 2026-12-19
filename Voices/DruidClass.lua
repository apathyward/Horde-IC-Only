-- Druid (class voice): calm, nature-and-balance speech used while NOT shapeshifted.
-- This is distinct from the Bear/Cat/Walrus/Chicken form voices, which take over
-- automatically while shapeshifted (see Data/Settings.lua's ns.FormVoice()); this is the
-- druid's everyday, humanoid-form voice.
-- Normal: nature vocabulary. Thick: leans harder on growth/season imagery.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", friend", ", as the wilds will it" },
  yes = { "Yes", "Indeed", "Nature agrees" },
  no = { "No", "Nature says no", "It is not so" },
  ok = { "Very well", "As nature wills", "So be it" },
  nice = { "Nature smiles on that", "Good, good", "Wild and wonderful", "Well grown" },
  laugh = { "Ha", "*laughs like rustling leaves*", "Heh" },
  careful = { "Careful", "Tread lightly", "Mind the wilds" },
  behind = { "Behind you" },
  heal = { "I need healing", "Mend me, the roots run thin", "Heal me, friend" },
  mana = { "My mana runs low", "I must drink", "Low on mana" },
  back = { "I have returned", "Back from the wilds" },
  brb = { "Back shortly", "A moment with the trees" },
  afk = { "Away a moment", "Wandering a moment" },
  wp = { "Well done", "Nature is pleased", "Good growth" },
  yw = { "You are welcome", "Nature provides" },
  idk = { "I do not know", "The wilds have not told me" },
  agree = { "Agreed", "Nature agrees", "Indeed, same" },
  maybe = { "Perhaps", "As the seasons turn, perhaps" },
  ofcourse = { "Of course", "Naturally" },
  noway = { "Never", "Nature forbids it" },
  really = { "Truly?", "Is that so?" },
  wow = { "By the wilds", "Elune's light" },
  damn = { "Thorns", "Blast", "Bah" },
  ohno = { "Oh no", "Nature protect us" },
  stop = { "Hold", "Stop, be still" },
  go = { "Let us go", "Come, friends", "Onward, like the wind" },
  attack = { "Attack", "Let the wilds take them", "Strike" },
  run = { "Fall back", "Retreat", "Run, like the deer" },
  whatever = { "As nature wills", "It matters little" },
  friend = { "friend", "brother", "sister" },
  friends = { "friends", "everyone" },
  please = { "Please", "I ask you, friend" },
  wait = { "Wait", "A moment", "Patience, like the oak" },
  help = { "Help", "Aid me", "I need aid" },
  ready = { "Ready", "Rooted and ready", "I am ready" },
  where = { "Where are you?", "Where has everyone gone?" },
  follow = { "Follow me", "Walk the wild path with me" },
  omw = { "On my way", "I come" },
  inc = { "Incoming", "They come" },
  sorry = { "Forgive me", "I am sorry", "My apologies" },
  wb = { "Welcome back", "You return, good" },
  welcome = { "Welcome", "Nature welcomes you" },
  goodluck = { "Nature guide you", "Good fortune" },
  gtg = { "I must go", "The wilds call me" },
  fight = { "To battle", "Let the wilds loose" },
  why = { "Why?", "Why, friend?", "For what reason?" },
  what = { "What is it?", "What has happened?", "What stirs?" },
  howlong = { "How long?", "How many turnings of the moon?" },
  who = { "Who walks there?", "Who is that?" },
  anyone = { "Is anyone there?", "Anyone? The wilds are quiet" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Nature's greetings", "Well met", "The grove welcomes you", "Peace of the wilds to you", "The wild turns its eye to you", "Peace among the roots" }
local greetBye = { "Grow well", "Walk gently", "The wilds keep you", "May your roots run deep" }
local greetMorning, greetEvening, greetNight = { "Good morning. The grove stirs", "Good morning. The dew still clings to the leaves" }, { "Good evening. The wilds settle", "Good evening. The canopy settles" }, { "Good night. Sleep beneath the stars", "Rest in the grove's shade", "Good night. The owls keep their watch" }
local greetWhatNews = { "what does the wild tell you", "what troubles the grove", "speak, what do you need", "what stirs in you", "what is it", "what does the grove ask of you", "tell me what stirs" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "friends" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Nature's greetings" }, { "hello", "Nature's greetings" }, { "hi", "Well met" },
  { "greetings", "Nature's greetings" }, { "goodbye", "Grow well" }, { "farewell", "Grow well" }, { "bye", "Grow well" },
  { "how are you", { "rooted and well", "growing steady", "in balance with the wild", "well, and you", "at peace with the seasons" } },
  { "how are you today", { "rooted and well today", "growing steady today", "in balance with the wild today", "well today, and you", "at peace with the seasons today" } },
  { "how are you doing", { "rooted and well", "growing steady", "in balance with the wild", "well, and you", "at peace with the seasons" } },
  { "how's it going", { "rooted and well", "growing steady", "in balance with the wild", "well, and you", "at peace with the seasons" } },
  { "what's up", { "what does the wild tell you", "what troubles the grove", "speak, what do you need", "what stirs in you", "what is it" } },
  { "what is up", { "what does the wild tell you", "what troubles the grove", "speak, what do you need", "what stirs in you", "what is it" } },
  { "nice to meet you", { "the grove welcomes you", "well met, under the old trees", "glad our roots crossed", "welcome, kin of the wild", "a fine new growth, this" } },
  { "pleased to meet you", { "the grove welcomes you", "well met, under the old trees", "glad our roots crossed", "welcome, kin of the wild", "a fine new growth, this" } },
  { "my name is", { "the grove knows me as", "I am called", "my name, among the trees, is", "I go by", "call me" } },
  { "yes", "aye" }, { "aye", "aye" }, { "ok", "the grove agrees" }, { "okay", "the grove agrees" },
  { "very well", "the grove agrees" }, { "alright", "the grove agrees" }, { "all right", "the grove agrees" },
  { "sure", "aye" }, { "indeed", "aye" }, { "no", "the balance forbids it" },
  { "thank you", "the grove thanks you" }, { "thanks", "the grove thanks you" },
  { "sorry", "my apologies, kin" }, { "my apologies", "my apologies, kin" },
  { "good luck", "may you grow strong" }, { "see you later", "until our roots cross again" },
  { "wow", "how the wild surprises" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "kin of the wild" }, { "friends", "kin of the wild" }, { "enemy", "the blighted" }, { "enemies", "the blighted" },
  { "everyone", "all the grove" }, { "people", "kin" }, { "home", "the grove" }, { "house", "the grove" },
  { "fast", "swift as the wind through leaves" }, { "quickly", "swift as the wind through leaves" },
  { "run", "race the wind" }, { "fight", "defend the balance" }, { "kill", "fell" },
  { "angry", "stormy" }, { "mad", "stormy" }, { "happy", "in full bloom" }, { "tired", "wilted" }, { "weary", "wilted" },
  { "gold", "offerings" }, { "money", "offerings" }, { "hurry", "swiftly, kin" }, { "afraid", "unsettled" }, { "scared", "unsettled" },
  { "danger", "peril" }, { "forest", "deep wood" }, { "season", "turning" },
}))

local thick = E.Compile({
  { "i am", "I am, as the seasons turn," }, { "i will", "I shall" }, { "i think", "the wild tells me" },
  { "please", "if the balance allows" }, { "going to", "shall" }, { "want to", "wish to" },
})

local preface = { "As the Druids of the Claw teach,", "As the seasons turn,", "The Wilds remember:", "The grove bears witness:" }

-- Calm and rooted: questions asked gently, exclamations in wonder, suggestions as counsel.
local sentenceStyles = {
  question = { lead = { "Tell me, kin,", "The grove asks:" }, chance = 0.25 },
  exclamation = { tail = { "The wild rejoices!", "How the seasons turn!" }, chance = 0.2 },
  suggestive = { lead = { "I counsel that we", "Let the grove guide: we should" }, chance = 0.25 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "druidclass", label = "Druid (out of form)", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("druidclass"))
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
