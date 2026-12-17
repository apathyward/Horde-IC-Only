-- Rogue: a class voice (not a race), available to any Horde rogue regardless of race.
-- Hushed, shadow-leaning speech, dry and a little smug. Normal: cautious vocabulary.
-- Thick: clipped, trailing-off sentences, like speaking from the shadows.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Evening", "Didn't see me, did you", "Hush. Hello", "Psst" }
local greetBye = { "Gone", "*vanishes*", "You never saw me", "Later. Watch your pockets" }
local greetMorning, greetEvening, greetNight = { "Morning. Too bright for my liking" }, { "Evening. My hour" }, { "Night. Sleep light, lock your door", "*melts into the shadows* night" }
local greetWhatNews = { "keep your voice down, what is it", "what's the job", "spit it out, quietly", "what do you need", "what's the catch" }
local normal = E.Compile({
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
  { "thank you", "much appreciated" }, { "thanks", "much appreciated" },
  { "sorry", "my mistake, won't happen again" }, { "my apologies", "my mistake, won't happen again" },
  { "good luck", "don't get caught" }, { "see you later", "you won't see me go" },
  { "wow", "well, well" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "partner" }, { "friends", "partners" }, { "enemy", "mark" }, { "enemies", "marks" },
  { "everyone", "the whole crew" }, { "people", "the crew" }, { "home", "the hideout" }, { "house", "the hideout" },
  { "fast", "silent and fast" }, { "quickly", "silently and fast" }, { "run", "slip away" }, { "fight", "settle it" },
  { "kill", "finish" }, { "angry", "ready to settle a score" }, { "mad", "ready to settle a score" },
  { "happy", "pleased with the take" }, { "tired", "worn thin" }, { "weary", "worn thin" },
  { "gold", "the take" }, { "money", "the take" }, { "hurry", "move, quiet" }, { "afraid", "on edge" }, { "scared", "on edge" },
})

local thick = E.Compile({
  { "i am", "" }, { "i will", "will" }, { "i would", "would" }, { "i think", "figure" }, { "i believe", "figure" },
  { "please", "" }, { "really", "" }, { "just", "" }, { "that is", "that's" }, { "it is", "it's" },
})

-- Hushed and dry: questions asked quietly, exclamations undercut, suggestions pitched as a job.
local sentenceStyles = {
  question = { lead = { "Keep it quiet:", "Quietly now," }, chance = 0.25 },
  exclamation = { tail = { "Keep your voice down.", "Don't make a scene." }, chance = 0.2 },
  suggestive = { lead = { "Here's the job:", "I say we" }, chance = 0.25 },
}

ns.RegisterVoice({
  key = "rogue", label = "Rogue", kind = "class", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("rogue"))
    if level == "thick" then
      s = E.Apply(s, thick)
      if ctx.extras and math.random() < 0.2 and E.EndsWithMark(s) then
        s = s:gsub("[%.!%?]$", "...")
      end
    end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    return s
  end,
})
