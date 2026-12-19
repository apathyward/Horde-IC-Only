-- Hype Teammate: a personality voice, selectable instead of a race/class/form on any channel.
-- Relentlessly positive and encouraging, like the best cheerleader in the raid. Normal: upbeat.
-- Thick: full hype-squad energy, more exclamation and rallying cries.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", LET'S GO", ", team" },
  yes = { "YES", "Yes, let's go", "Absolutely" },
  no = { "No", "Nope, no way", "Nah" },
  ok = { "Okay, let's go", "Alright, alright", "Fine, let's do it" },
  nice = { "LET'S GO", "Huge", "That's insane", "Sick" },
  laugh = { "HAHA", "Hahaha, no way", "*loses it*" },
  careful = { "Watch out", "Careful, careful", "Heads up" },
  behind = { "Behind you, GO" },
  heal = { "Heals, heals", "Heal me, let's go", "Need healing, come on" },
  mana = { "Out of mana, hold up", "Need mana, one sec" },
  back = { "I'm BACK", "Back, let's go" },
  brb = { "Back in a sec", "Be right back, hold the hype" },
  afk = { "Away a sec", "Stepping away, keep the energy up" },
  wp = { "LET'S GO", "Huge, well done", "Massive" },
  yw = { "Any time", "You got it" },
  idk = { "No idea", "Who knows, let's find out" },
  agree = { "Same", "Exactly", "Hundred percent" },
  maybe = { "Maybe", "Could be, could be" },
  ofcourse = { "Of course", "Obviously" },
  noway = { "No way", "NO WAY" },
  really = { "Really?", "Wait, really?" },
  wow = { "WOW", "Oh my gosh" },
  damn = { "Ugh", "Dang", "Come on" },
  ohno = { "Oh no", "Oh no no no" },
  stop = { "Stop", "Hold up" },
  go = { "LET'S GO", "Come on, come on", "Move, move" },
  attack = { "GET THEM", "Attack, go, go", "Hit it" },
  run = { "RUN", "Go, go, go, out" },
  whatever = { "Whatever", "Eh" },
  friend = { "friend" },
  friends = { "everyone", "squad" },
  please = { "Please", "Come on, please" },
  thanks = { "Thanks! Let's keep going!" },
  wait = { "Wait", "Hold up", "One sec" },
  help = { "Help", "Help, help", "Need help here" },
  ready = { "READY", "Ready, let's go", "So ready" },
  where = { "Where are you?", "Where's everyone?" },
  follow = { "Follow me", "On me, go" },
  omw = { "On my way", "Coming, coming" },
  inc = { "INCOMING", "Here they come" },
  sorry = { "My bad", "Sorry, sorry" },
  wb = { "WELCOME BACK", "You're back, let's go" },
  welcome = { "Welcome", "Welcome, let's go" },
  goodluck = { "Good luck", "You got this" },
  gtg = { "Gotta go", "I'm out, peace" },
  fight = { "LET'S FIGHT", "Fight, fight" },
  why = { "WHY?", "Why though? Let's hear it", "Why? Tell me, tell me" },
  what = { "WHAT?", "What happened? Let's go", "What's up, what's up?" },
  howlong = { "How long? Let's GO", "How long? I'm ready now" },
  who = { "Who's that? Welcome", "Who is THAT?" },
  anyone = { "Anyone there? Let's go", "Anyone? I'm here" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "hey team", "hey hey", "hey everyone", "LET'S GO, hello" }
local greetBye = { "you've got this, bye", "stay awesome, bye", "later, champ" }
local greetMorning, greetEvening, greetNight = { "GOOD MORNING TEAM", "rise and grind" }, { "good evening, let's finish strong" }, { "good night, champ, rest up", "sleep hard, win harder" }
local greetWhatNews = { "ready to go, team", "what's the plan, let's do this", "just hyped for whatever's next", "locked in, what do we need", "let's make it happen" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "the squad", "all of you legends", "team" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "hey team" }, { "hello", "hey team" }, { "hi", "hey hey" },
  { "greetings", "hey everyone" }, { "goodbye", "you've got this, bye" }, { "farewell", "stay awesome, bye" },
  { "bye", "later, champ" },
  { "how are you", { "feeling great, let's go", "pumped and ready", "never better, team", "amazing, thanks for asking", "ready to crush it" } },
  { "how are you today", { "feeling great today, let's go", "pumped and ready today", "never better today, team", "amazing today, thanks for asking", "ready to crush it today" } },
  { "how are you doing", { "feeling great, let's go", "pumped and ready", "never better, team", "amazing, thanks for asking", "ready to crush it" } },
  { "how's it going", { "feeling great, let's go", "pumped and ready", "never better, team", "amazing, thanks for asking", "ready to crush it" } },
  { "what's up", { "ready to go, team", "what's the plan, let's do this", "just hyped for whatever's next", "locked in, what do we need", "let's make it happen" } },
  { "what is up", { "ready to go, team", "what's the plan, let's do this", "just hyped for whatever's next", "locked in, what do we need", "let's make it happen" } },
  { "nice to meet you", { "awesome to have you", "let's do great things together", "so glad you're here", "welcome to the team", "this is gonna be great" } },
  { "pleased to meet you", { "awesome to have you", "let's do great things together", "so glad you're here", "welcome to the team", "this is gonna be great" } },
  { "my name is", { "you can call me", "I'm", "name's", "it's", "glad to say I'm" } },
  { "yes", "absolutely" }, { "aye", "absolutely" }, { "ok", "you got it" }, { "okay", "you got it" },
  { "very well", "you got it" }, { "alright", "you got it" }, { "all right", "you got it" },
  { "sure", "count me in" }, { "indeed", "for sure" }, { "no", "not this time, but good effort" },
  { "thank you", { "thank YOU, team", "Thanks, team!" } }, { "thanks", { "appreciate you", "Thanks, team!" } },
  { "sorry", "my bad, let's keep going" }, { "my apologies", "my bad, let's keep going" },
  { "good luck", "you've got this" }, { "see you later", "see you soon, champ" },
  { "wow", "whoa, nice" }, { "ha", "haha, love it" }, { "ha ha", "haha, love it" }, { "heh", "haha" },
  { "friend", "teammate" }, { "friends", "teammates" }, { "enemy", "challenge" }, { "enemies", "challenges" },
  { "everyone", "team" }, { "people", "team" }, { "home", "home base" }, { "house", "home base" },
  { "fast", "lightning fast" }, { "quickly", "lightning fast" }, { "run", "sprint" }, { "fight", "give it our all" },
  { "kill", "take down, nice work" }, { "angry", "fired up" }, { "mad", "fired up" }, { "happy", "pumped" },
  { "tired", "worn out, but worth it" }, { "weary", "worn out, but worth it" },
  { "gold", "rewards" }, { "money", "rewards" }, { "hurry", "let's go, let's go" },
  { "afraid", "a little nervous, but ready" }, { "scared", "nervous, but we've got this" },
}))

local thick = E.Compile({
  { "i am", "I am, totally," }, { "i will", "I'll, no doubt," }, { "good", "amazing" }, { "nice", "awesome" },
  { "that is", "that's, seriously," },
})

local openers = { "Hey team!", "Alright, let's do this.", "Woo!", "Let's run it back!", "Big moment!" }

local sentenceStyles = {
  question = { lead = { "Quick question, team:", "Hey, real talk:" }, chance = 0.25 },
  exclamation = { tail = { "Let's go!!", "We've got this!", "That's the energy!" }, chance = 0.25 },
  suggestive = { lead = { "Team, how about we", "Let's all" }, chance = 0.3 },
  imperative = { tail = { "Let's gooo!", "You've got this!" }, chance = 0.25 },
}

-- Tone only: no word swaps, just the punctuation shift (thick forces a period into an
-- exclamation) plus lead/tail/opener flavor. Used both at the end of a full Hype translation
-- and, layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if level == "heavy" then s = s:gsub("%.$", "!") end
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "hype", label = "Hype Teammate", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Hype Teammate rewrites your message with relentless cheerleader energy as your main voice - check the preview before anything serious goes out. Layered on top of a race/class voice, it only adds hype leads/tails and exclamation points.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("hype"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
