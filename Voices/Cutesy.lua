-- Cutesy: a personality voice, selectable instead of a race/class/form on any channel.
-- Bubbly, diminutive, giggly. Normal: a light sprinkle of cute. Thick: full baby-talk energy
-- with more "~" and giggles tacked on.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", teehee", ", okie" },
  yes = { "Yesss", "Yep, yep", "Mhm" },
  no = { "Nooo", "Nope, nope", "No thank you" },
  ok = { "Okie", "Okie dokie", "Alrighty" },
  nice = { "Yay", "So cute", "Aww, nice", "Adorable" },
  laugh = { "Hehe", "Teehee", "*giggles*" },
  careful = { "Careful, please", "Oh, be careful", "Watch out, okay?" },
  behind = { "Eep, behind you" },
  heal = { "Ouchie, heal me", "Boo boo, heal please", "Heal me, pretty please" },
  mana = { "Out of sparkles", "Need mana, oopsie" },
  back = { "I'm baaack", "Back, hi hi" },
  brb = { "Back in a jiffy", "Be right back, don't miss me too much" },
  afk = { "Away for a teeny moment", "Stepping away, hugs" },
  wp = { "Yay, good job", "So well done", "You did it" },
  yw = { "You're welcome, hugs", "Aww, any time" },
  idk = { "I dunno", "No idea, hehe" },
  agree = { "Same", "Me too", "Yes, yes" },
  maybe = { "Maybe", "Mayyybe" },
  ofcourse = { "Of course", "Totes" },
  noway = { "No wayyy", "Nuh uh" },
  really = { "Really?", "For realsies?" },
  wow = { "Wowie", "Oooh" },
  damn = { "Oh, fiddlesticks", "Aw, poop", "Ugh" },
  ohno = { "Oh noes", "Uh oh" },
  stop = { "Stop it", "Nooo, stop" },
  go = { "Let's gooo", "C'mon", "Hurry, hurry" },
  attack = { "Get 'em", "Attack, pew pew", "Boop them" },
  run = { "Ruuun", "Eep, run" },
  whatever = { "Whatevs", "Meh" },
  friend = { "friend", "buddy" },
  friends = { "friends", "buddies" },
  please = { "Pretty please", "Pleeease" },
  thanks = { "Thank youuu!" },
  wait = { "Wait, wait", "Hold on, hehe", "One sec" },
  help = { "Help, please", "Heeelp", "Help me, pretty please" },
  ready = { "Ready", "Ready, yay", "All set" },
  where = { "Where are you?", "Where'd everyone go?" },
  follow = { "Follow me", "This way, c'mon" },
  omw = { "On my way", "Coming, coming" },
  inc = { "Incoming, eep", "Here they come" },
  sorry = { "Sowwy", "Oopsie, sorry", "So sorry" },
  wb = { "Welcome back, yay", "You're back, hi" },
  welcome = { "Welcome, hi hi", "Welcome, friend" },
  goodluck = { "Good luck, hugs", "Luck, luck" },
  gtg = { "Gotta go, bye bye", "Off I go" },
  fight = { "Fight, fight", "Let's go, pew pew" },
  why = { "Why?", "But why though?", "Why, why, why?" },
  what = { "What?", "What is it?", "Whatcha got?" },
  howlong = { "How long?", "How much longer, pretty please?" },
  who = { "Who's that?", "Ooh, who's that?" },
  anyone = { "Anyone there?", "Hello? Anyone? Yoo-hoo" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "hiiii", "hewwo", "hiiii everyone", "hai hai~" }
local greetBye = { "byeee", "see ya~", "bye bye~" }
local greetMorning, greetEvening, greetNight = { "good morning~", "morning sunshine~" }, { "good evening~" }, { "nini~", "good night~ sweet dreams" }
local greetWhatNews = { "just vibing~", "nothing much, hehe", "just being cute, obviously", "what's good~", "just here being adorable" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "everybody", "you cuties" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "hiiii" }, { "hello", "hiiii" }, { "hi", "hewwo" },
  { "greetings", "hiiii everyone" }, { "goodbye", "byeee" }, { "farewell", "see ya~" }, { "bye", "byeee" },
  { "how are you", { "super duper good, teehee", "feeling bubbly today", "great, thanks for asking~", "just peachy", "all smiles today" } },
  { "how are you today", { "super duper good today, teehee", "feeling bubbly today", "great today, thanks for asking~", "just peachy today", "all smiles today" } },
  { "how are you doing", { "super duper good, teehee", "feeling bubbly today", "great, thanks for asking~", "just peachy", "all smiles today" } },
  { "how's it going", { "super duper good, teehee", "feeling bubbly today", "great, thanks for asking~", "just peachy", "all smiles today" } },
  { "what's up", { "just vibing~", "nothing much, hehe", "just being cute, obviously", "what's good~", "just here being adorable" } },
  { "what is up", { "just vibing~", "nothing much, hehe", "just being cute, obviously", "what's good~", "just here being adorable" } },
  { "nice to meet you", { "yay, new friend", "eeee, hi", "so happy to meet you~", "yay, so happy", "new buddy, hooray" } },
  { "pleased to meet you", { "yay, new friend", "eeee, hi", "so happy to meet you~", "yay, so happy", "new buddy, hooray" } },
  { "my name is", { "you can call me", "it's", "hehe, it's", "people call me", "my name's" } },
  { "yes", "yesss~" }, { "aye", "yesss~" }, { "ok", "okie dokie" }, { "okay", "okie dokie" },
  { "very well", "okie dokie" }, { "alright", "okie dokie" }, { "all right", "okie dokie" },
  { "sure", "sure thing~" }, { "indeed", "yup yup" }, { "no", "nuh-uh" },
  { "thank you", "thank you sooo much~" }, { "thanks", { "thanks~", "Thankies!" } },
  { "sorry", "oopsie, sorry~" }, { "my apologies", "oopsie, sorry~" },
  { "good luck", "good luck, you got this~" }, { "see you later", "see ya later~" },
  { "wow", "woooow" }, { "ha", "hehe" }, { "ha ha", "hehe" }, { "heh", "hehe" },
  { "friend", "bestie" }, { "friends", "besties" }, { "enemy", "meanie" }, { "enemies", "meanies" },
  { "everyone", "everyone~" }, { "people", "people~" }, { "home", "cozy spot" }, { "house", "cozy spot" },
  { "fast", "zoom zoom" }, { "quickly", "zoom zoom" }, { "run", "zoom" }, { "fight", "scuffle" },
  { "kill", "squish" }, { "angry", "grumpy" }, { "mad", "grumpy" }, { "happy", "super happy" },
  { "tired", "sleepy" }, { "weary", "sleepy" }, { "gold", "shinies" }, { "money", "shinies" },
  { "hurry", "hurry hurry~" }, { "afraid", "a lil scared" }, { "scared", "eek, scared" },
}))

local thick = E.Compile({
  { "i am", "I am, hehe," }, { "i will", "I'll, yay," }, { "that is", "that's, teehee," },
  { "you are", "you're, hehe," },
})

local openers = { "Hehe~", "Teehee~", "Ooh~", "Eee~", "Yay~" }

local sentenceStyles = {
  question = { tail = { "pwease?", "hehe~" }, chance = 0.25 },
  exclamation = { tail = { "yay!!", "teehee!" }, chance = 0.25 },
  suggestive = { lead = { "ooh, let's", "hehe, how about we" }, chance = 0.3 },
  imperative = { tail = { "pwease~", "kay~" }, chance = 0.2 },
}

-- Tone only: no word swaps, just the punctuation shift (thick turns a period into "~") plus
-- lead/tail/opener flavor. Used both at the end of a full Cutesy translation and, layered on
-- top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if level == "heavy" then s = s:gsub("%.$", "~") end
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.12 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "cutesy", label = "Cutesy", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  allLower = true,
  disclaimer = "Cutesy rewrites your message with giggly baby-talk as your main voice - check the preview if you want to stay readable. Layered on top of a race/class voice, it only adds the odd giggle, tilde and soft tail.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("cutesy"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
