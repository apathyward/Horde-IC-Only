-- Chaotic: a personality voice, selectable instead of a race/class/form on any channel.
-- Gleeful, unhinged, treats everything like a joke it's dying to tell you the punchline of.
-- Normal: a giggle here and there. Thick: cackles everywhere, nothing is taken seriously.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", hehe", ", HAHAHA" },
  yes = { "Yes! Or no! Yes", "YES, probably", "Yep, maybe, yes" },
  no = { "No! Wait, no", "Nope, nuh uh, nope", "No, no, a thousand times, maybe" },
  ok = { "Okay, okay, okay", "Fine, sure, whatever", "Alrighty then" },
  nice = { "OOH shiny", "Nice, nice, nice", "Wheee", "Spicy" },
  laugh = { "AHAHAHA", "Hehehehe", "*cackles*" },
  careful = { "Careful! Or don't", "Watch out, or do, surprise", "Eyes everywhere" },
  behind = { "BEHIND YOU, or in front, who knows" },
  heal = { "Heal me, I'm leaking", "Ouch, ouch, heal, heal", "Fix me, please, fast" },
  mana = { "Out of sparkly juice", "No mana, tragic" },
  back = { "I'M BACK, did you miss the chaos", "Back, what did I miss, everything?" },
  brb = { "Back in a flash, or a bang", "Be right back, don't touch the explosives" },
  afk = { "Away a sec, don't blow anything up without me", "Stepping away, chaos pauses" },
  wp = { "Nicely chaotic", "Well done, surprisingly", "Good job, nobody died, right?" },
  yw = { "Welcome, welcome, welcome", "Any time, any place, any dimension" },
  idk = { "No idea, isn't it great", "Who knows! Not me" },
  agree = { "Same, same, same", "Agreed, chaotically", "Yes, exactly, probably" },
  maybe = { "Maybe, maybe not, maybe both", "Perhaps, flip a coin" },
  ofcourse = { "Of course, obviously, duh", "Sure, why not" },
  noway = { "No way, way, no way", "Never, unless" },
  really = { "Really? REALLY?", "Wait, what, really?" },
  wow = { "WOW", "Whoa, whoa, whoa" },
  damn = { "Oops", "Well, THAT happened", "Drat" },
  ohno = { "Oh no, oh yes, oh no", "Uh oh, fun" },
  stop = { "Stop! Or go! Stop", "Halt, maybe" },
  go = { "GO, GO, GO", "Let's gooo, this way, no that way", "Hurry, chaos waits for no one" },
  attack = { "ATTACK EVERYTHING", "Get them, get them all", "Charge, randomly" },
  run = { "RUN, scatter, run", "Flee! In all directions" },
  whatever = { "Whatever, wheee", "Eh, chaos" },
  friend = { "friend-o" },
  friends = { "everyone, everyone, everyone", "you wonderful chaos" },
  please = { "Please, please, please", "Pretty please with chaos on top" },
  thanks = { "Thanks! The chaos approves." },
  wait = { "Wait, wait, no, wait", "Hold on, hold on", "One sec, or two, or ten" },
  help = { "HELP, fun kind", "Help me, help me, help" },
  ready = { "Ready, so ready, too ready", "Ready! Probably" },
  where = { "Where are you? Where am I?", "Where did everyone go? Hide and seek?" },
  follow = { "Follow me, I have no plan", "This way, trust me, don't" },
  omw = { "On my way, somehow", "Coming, zig zag style" },
  inc = { "INCOMING, surprise", "Here they come, party time" },
  sorry = { "Oops, sorry, not sorry, sorry", "My bad, probably" },
  wb = { "Welcome back to the chaos", "You're back, things got weird" },
  welcome = { "Welcome to the madness", "Welcome, welcome" },
  goodluck = { "Good luck, you'll need it, hehe", "Luck! Chaos! Both" },
  gtg = { "Gotta go, bye, bye, bye", "Poof, I'm gone" },
  fight = { "FIGHT, yay", "Let's fight, randomly" },
  why = { "Why? Why not?", "WHY? Hahaha", "Why? Because, hehe" },
  what = { "What? WHAT? Hehe", "What happened? Tell me everything", "What? Something exploded?" },
  howlong = { "How long? Who cares, hehe", "How long? Forever and a day" },
  who = { "Who's that? Ooh, new friend", "Who? WHO? Hehe" },
  anyone = { "Anyone there? Hehe, hello", "Anybody? Hellooo? Hehe" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "well helloooo", "heyyy", "oh look who it is", "HELLO hello hello" }
local greetBye = { "ta-ta", "toodle-oo", "byyyee", "poof, gone" }
local greetMorning, greetEvening, greetNight = { "GOOD morning, is it though", "mooorning, chaos awaits" }, { "good eeevening, the fun hour" }, { "nighty night, don't let the bedbugs win", "good night, sleep is optional" }
local greetWhatNews = { "oh, just stirring the pot", "plotting something delightful", "nothing, yet", "the usual mayhem", "a little chaos, nothing major" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "you beautiful disasters", "the whole circus" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "well helloooo there" }, { "hello", "well helloooo" }, { "hi", "heyyy" },
  { "greetings", "oh look who it is" }, { "goodbye", "ta-ta" }, { "farewell", "toodle-oo" }, { "bye", "byyyee" },
  { "how are you", { "oh, I'm a riot", "never better, truly", "feeling delightfully unhinged", "fantastic, chaos agrees with me", "wonderful, who's laughing now" } },
  { "how are you today", { "oh, I'm a riot today", "never better today, truly", "feeling delightfully unhinged today", "fantastic today, chaos agrees with me", "wonderful today, who's laughing now" } },
  { "how are you doing", { "oh, I'm a riot", "never better, truly", "feeling delightfully unhinged", "fantastic, chaos agrees with me", "wonderful, who's laughing now" } },
  { "how's it going", { "oh, I'm a riot", "never better, truly", "feeling delightfully unhinged", "fantastic, chaos agrees with me", "wonderful, who's laughing now" } },
  { "what's up", { "oh, just stirring the pot", "plotting something delightful", "nothing, yet", "the usual mayhem", "a little chaos, nothing major" } },
  { "what is up", { "oh, just stirring the pot", "plotting something delightful", "nothing, yet", "the usual mayhem", "a little chaos, nothing major" } },
  { "nice to meet you", { "ooh, fresh blood", "a new playmate, how fun", "delighted, truly", "oh, this'll be good", "wonderful, a new audience" } },
  { "pleased to meet you", { "ooh, fresh blood", "a new playmate, how fun", "delighted, truly", "oh, this'll be good", "wonderful, a new audience" } },
  { "my name is", { "they call me", "the name's", "you can call me", "folks know me as", "it's" } },
  { "yes", "ohhh yes" }, { "aye", "ohhh yes" }, { "ok", "sure, why not, let's go" }, { "okay", "sure, why not, let's go" },
  { "very well", "oh, very well then" }, { "alright", "alright, alright" }, { "all right", "alright, alright" },
  { "sure", "but of course" }, { "indeed", "but of course" }, { "no", "no? wrong answer" },
  { "thank you", "oh, you flatter me" }, { "thanks", { "much obliged", "Thanks! Chaos approves." } },
  { "sorry", "oops, my mistake, truly" }, { "my apologies", "oops, my mistake, truly" },
  { "good luck", "you'll need it" }, { "see you later", "until next time" },
  { "wow", "oh, delightful" }, { "ha", "ha" }, { "ha ha", "ha ha" }, { "heh", "heh" },
  { "friend", "partner in crime" }, { "friends", "partners in crime" },
  { "enemy", "the best part of the joke" }, { "enemies", "the best parts of the joke" },
  { "everyone", "the whole audience" }, { "people", "the audience" },
  { "home", "my little hideout" }, { "house", "my little hideout" },
  { "fast", "faster than the punchline" }, { "quickly", "faster than the punchline" },
  { "run", "scramble" }, { "fight", "the fun part" }, { "kill", "finish the bit" },
  { "angry", "delightfully cross" }, { "mad", "delightfully cross" }, { "happy", "giddy" },
  { "tired", "worn out from all the fun" }, { "weary", "worn out from all the fun" },
  { "gold", "chips for the game" }, { "money", "chips for the game" }, { "hurry", "chop chop, show's starting" },
  { "afraid", "deliciously on edge" }, { "scared", "deliciously on edge" },
  { "plan", "little scheme" }, { "plans", "little schemes" }, { "boss", "punchline" }, { "champion", "punchline" },
}))

local thick = E.Compile({
  { "i am", "oh, I am," }, { "i will", "oh, I will," }, { "that is", "that is, truly," },
  { "serious", "hilarious" }, { "important", "hilarious, frankly" },
})

local laughs = { "HAHAHA", "hehehe", "ahahaha", "*cackles*" }
local openers = { "Oh, this is good.", "Ladies and gentlemen.", "*giggles*", "Plot twist.", "Surprise!" }

local sentenceStyles = {
  question = { tail = { "hehehe?", "isn't that funny?" }, chance = 0.3 },
  exclamation = { tail = { "HAHAHA!", "best joke all day!" }, chance = 0.3 },
  suggestive = { lead = { "Ooh, here's an idea, let's", "Why not, let's" }, chance = 0.3 },
  imperative = { tail = { "or else it's not funny anymore.", "HAHA, go on!" }, chance = 0.25 },
}

-- Tone only: no word swaps, just the lead/tail/opener flavor plus the occasional laugh dropped
-- in. Used both at the end of a full Chaotic translation and, layered on top of another voice,
-- on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < (level == "heavy" and 0.35 or 0.15) then
    if not E.EndsWithMark(s) then s = s .. "." end
    s = s .. " " .. E.Pick(laughs) .. "!"
  end
  if ctx.extras and level == "heavy" and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "chaotic", label = "Chaotic", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Chaotic rewrites your message with manic glee and bursts of laughter as your main voice - check the preview, since it can come across as unhinged or threatening out of context, and group chat is not the place to find out the hard way. Layered on top of a race/class voice, it only adds the occasional laugh, lead/tail and giddy opener.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("chaotic"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
