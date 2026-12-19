-- Rogue: a class voice (not a race), available to any Horde rogue regardless of race.
-- Hushed, shadow-leaning speech, dry and a little smug. Normal: cautious vocabulary.
-- Thick: clipped, trailing-off sentences, like speaking from the shadows.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", quietly", ", if anyone asks" },
  yes = { "Yeah", "Sure", "Mm-hm" },
  no = { "No", "Nope", "Not happening" },
  ok = { "Fine", "Alright", "Works for me" },
  nice = { "Nice", "Slick", "Clean", "Not bad at all" },
  laugh = { "Heh", "*smirks*", "Ha, cute" },
  careful = { "Careful", "Watch the shadows", "Eyes open" },
  behind = { "Behind you, don't move" },
  heal = { "Bleeding here, heal me", "Patch me up, quietly", "I'm hurt" },
  mana = { "Out of energy", "Running dry" },
  back = { "Back", "I'm back, miss me?" },
  brb = { "Back in a sec", "Slipping out a moment" },
  afk = { "Vanishing a moment", "Away, don't wait up" },
  wp = { "Clean work", "Nicely done", "Smooth" },
  yw = { "No trouble", "Don't mention it, seriously" },
  idk = { "Couldn't say", "No idea", "Not my problem" },
  agree = { "Agreed", "Same", "Yeah, same" },
  maybe = { "Maybe", "Perhaps, for the right price" },
  ofcourse = { "Of course", "Obviously" },
  noway = { "No way", "Not a chance" },
  really = { "Really?", "Oh really?" },
  wow = { "Well, well", "Huh, impressive" },
  damn = { "Damn", "Blast", "Ugh" },
  ohno = { "Oh, that's bad", "Uh oh" },
  stop = { "Stop", "Hold it" },
  go = { "Let's go", "Move, quietly", "Come on" },
  attack = { "Strike", "Get them", "Now, hit them" },
  run = { "Vanish", "Scatter", "Get out" },
  whatever = { "Whatever", "Don't care" },
  friend = { "friend", "partner", "brother", "sister" },
  friends = { "friends", "everyone" },
  please = { "Please", "Do me a favor" },
  wait = { "Wait", "Hold on", "Hang back" },
  help = { "Help", "Need a hand", "Cover me" },
  ready = { "Ready", "Blades ready", "In position" },
  where = { "Where are you?", "Where'd everyone go?" },
  follow = { "Follow me", "Stay in my shadow", "This way" },
  omw = { "On my way", "Coming, quietly" },
  inc = { "Incoming", "Company coming" },
  sorry = { "Sorry", "My bad", "Oops" },
  wb = { "Welcome back", "Back already?" },
  welcome = { "Welcome", "Welcome to the shadows" },
  goodluck = { "Good luck", "Stay sharp" },
  gtg = { "Gotta go", "Vanishing, see you" },
  fight = { "Let's fight", "Blades out" },
  why = { "Why?", "Why's that?", "And why would I?" },
  what = { "What?", "What now?", "What'd I miss?" },
  howlong = { "How long?", "How long are we standing around?" },
  who = { "Who's that?", "Who's asking?" },
  anyone = { "Anyone there?", "Anyone? No? Good" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Evening", "Didn't see me, did you", "Hush. Hello", "Psst", "Quiet now, hello", "Didn't hear me coming, did you" }
local greetBye = { "Gone", "*vanishes*", "You never saw me", "Later. Watch your pockets", "Keep to the shadows", "Gone before you blink" }
local greetMorning, greetEvening, greetNight = { "Morning. Too bright for my liking", "Morning. Already miss the dark" }, { "Evening. My hour", "Dusk. Time to work" }, { "Night. Sleep light, lock your door", "*melts into the shadows* night", "Lock your door, for safety", "Night's mine now. Sleep well" }
local greetWhatNews = { "keep your voice down, what is it", "what's the job", "spit it out, quietly", "what do you need", "what's the catch", "what's the take", "who's paying" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "the lot of you" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Didn't see me, did you" }, { "hello", "Evening" }, { "hi", "Evening" },
  { "greetings", "Didn't see me, did you" }, { "goodbye", "Gone" }, { "farewell", "Gone" }, { "bye", "Gone" },
  { "how are you", { "unseen and unbothered", "quiet, which is good", "sharp as a blade", "fine, keep it down", "still breathing, luckily" } },
  { "how are you today", { "unseen and unbothered today", "quiet today, which is good", "sharp as a blade today", "fine today, keep it down", "still breathing today, luckily" } },
  { "how are you doing", { "unseen and unbothered", "quiet, which is good", "sharp as a blade", "fine, keep it down", "still breathing, luckily" } },
  { "how's it going", { "unseen and unbothered", "quiet, which is good", "sharp as a blade", "fine, keep it down", "still breathing, luckily" } },
  { "what's up", { "keep your voice down, what is it", "what's the job", "spit it out, quietly", "what do you need", "what's the catch" } },
  { "what is up", { "keep your voice down, what is it", "what's the job", "spit it out, quietly", "what do you need", "what's the catch" } },
  { "nice to meet you", { "didn't expect company, but fine", "you'll do", "quiet one, I like that", "welcome, keep it between us", "good, another pair of hands" } },
  { "pleased to meet you", { "didn't expect company, but fine", "you'll do", "quiet one, I like that", "welcome, keep it between us", "good, another pair of hands" } },
  { "my name is", { "you can call me", "they know me as", "name's", "around here, I go by", "I'm called" } },
  { "yes", "aye, quietly" }, { "aye", "aye, quietly" }, { "ok", "fine" }, { "okay", "fine" }, { "very well", "fine, done" },
  { "alright", "fine" }, { "all right", "fine" }, { "sure", "aye" }, { "indeed", "aye" }, { "no", "not a chance" },
  { "thank you", { "much appreciated", "owe you one", "noted, quietly" } }, { "thanks", { "much appreciated", "owe you one", "noted, quietly" } },
  { "sorry", "my mistake, won't happen again" }, { "my apologies", "my mistake, won't happen again" },
  { "good luck", "don't get caught" }, { "see you later", "you won't see me go" },
  { "wow", "well, well" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "partner" }, { "friends", "partners" }, { "enemy", "mark" }, { "enemies", "marks" },
  { "everyone", "the whole crew" }, { "people", "the crew" }, { "home", "the hideout" }, { "house", "the hideout" },
  { "fast", "silent and fast" }, { "quickly", "silently and fast" }, { "run", "slip away" }, { "fight", "settle it" },
  { "kill", "finish" }, { "angry", "ready to settle a score" }, { "mad", "ready to settle a score" },
  { "happy", "pleased with the take" }, { "tired", "worn thin" }, { "weary", "worn thin" },
  { "gold", "the take" }, { "money", "the take" }, { "hurry", "move, quiet" }, { "afraid", "on edge" }, { "scared", "on edge" },
  { "careless", "sloppy" },
}))

local thick = E.Compile({
  { "i am", "" }, { "i will", "will" }, { "i would", "would" }, { "i think", "figure" }, { "i believe", "figure" },
  { "please", "" }, { "really", "" }, { "just", "" }, { "that is", "that's" }, { "it is", "it's" },
})

-- Hushed and dry: questions asked quietly, exclamations undercut, suggestions pitched as a job.
local sentenceStyles = {
  question = { lead = { "Keep it quiet:", "Quietly now," }, chance = 0.25 },
  exclamation = { tail = { "Keep your voice down.", "Don't make a scene.", "Not so loud." }, chance = 0.2 },
  suggestive = { lead = { "Here's the job:", "I say we", "The job's simple:" }, chance = 0.25 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "rogue", label = "Rogue", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("rogue"))
    if level == "heavy" then
      s = E.Apply(s, thick)
    end
    if ctx.extras and E.EndsWithMark(s) and math.random() < (level == "heavy" and 0.2 or 0.04) then
      s = s:gsub("[%.!%?]$", "...")
    end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
