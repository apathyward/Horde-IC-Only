-- Gnomeregan Gnome: fast, bright, technical. Everything is an experiment, a calculation or a prototype, exclamation
-- marks come easily and nothing is ever simply "good" when it could be "optimal". Normal: the vocabulary.
-- Thick: adds the engineer's jargon and the odd malfunction.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", obviously", ", for science" },
  yes = { "Affirmative", "Yes, yes", "Correct", "Absolutely" },
  no = { "Negative", "Nope, no", "That does not compute" },
  ok = { "Acceptable", "Okay, okay", "Proceeding", "Right then" },
  nice = { "Fascinating", "Oh, excellent", "Optimal", "Now that is clever" },
  laugh = { "Hee hee", "Ha, delightful", "*snorts with laughter*", "Heh heh" },
  careful = { "Caution, caution", "Careful, that is delicate", "Mind the blast radius" },
  behind = { "Behind you, look sharp" },
  heal = { "Structural integrity failing, heal me", "I require repairs, heal please", "Ow, ow, healing needed" },
  mana = { "Power cells depleted", "I am out of mana, recharging" },
  back = { "Systems back online", "I am back, did I miss anything" },
  brb = { "Back in a jiffy, recalibrating", "One moment, something is sparking", "Brief pause, back shortly" },
  afk = { "Stepping away, do not touch anything", "Away a moment, tinkering" },
  wp = { "Excellent work", "Optimal performance", "Splendidly executed", "That went exactly to plan" },
  yw = { "Happy to help", "No trouble at all", "Any time, any time" },
  idk = { "Insufficient data", "I have not calculated that yet", "Hm, unknown" },
  agree = { "Agreed", "My calculations concur", "Precisely" },
  maybe = { "Possibly", "Theoretically", "Pending further testing" },
  ofcourse = { "Of course", "Naturally", "Obviously" },
  noway = { "Impossible", "Not a chance", "Negative, negative" },
  really = { "Really?", "Fascinating, truly?", "Is that so?" },
  wow = { "Great gears", "Oh my", "Sprockets", "Remarkable" },
  damn = { "Blast it", "Rusty cogs", "Gears and gaskets" },
  ohno = { "Oh no, no, no", "Uh oh", "That was not supposed to happen" },
  stop = { "Stop, stop", "Halt", "Wait, do not touch that" },
  go = { "Let us go, go, go", "Onward", "Full speed", "Come along" },
  attack = { "For Gnomeregan", "Engage", "Fire everything", "Get them" },
  run = { "Run, run", "Evacuate", "Abort, abort" },
  whatever = { "Whatever you say", "Irrelevant", "Fine, fine" },
  friend = { "friend", "colleague", "sir", "madam" },
  friends = { "friends", "everyone", "colleagues" },
  please = { "Please", "Pretty please", "If you would" },
  wait = { "Wait, wait", "One moment", "Hold on a tick" },
  help = { "Help", "Assistance required", "A little help here" },
  ready = { "Ready", "All systems go", "Ready and calibrated" },
  where = { "Where did everyone go?", "Where are you? My tracker is broken" },
  follow = { "Follow me", "This way, this way", "Keep up" },
  omw = { "On my way", "En route", "Coming, coming" },
  inc = { "Incoming", "Hostiles detected", "Here they come" },
  sorry = { "Sorry, sorry", "My mistake", "Oops, apologies" },
  wb = { "Welcome back", "Oh good, you are back" },
  welcome = { "Welcome", "Welcome, welcome" },
  thanks = { "Thank you", "Thanks ever so", "Much appreciated" },
  goodluck = { "Good luck", "May your gears turn true", "Best of luck" },
  gtg = { "I have to go", "Must dash", "Duty calls, off I go" },
  fight = { "Let us fight", "Engage", "Weapons hot" },
  why = { "Why?", "But why?", "What is the reasoning?" },
  what = { "What?", "What happened?", "What is it now?" },
  howlong = { "How long?", "Estimated time?", "How much longer?" },
  who = { "Who is that?", "Who goes there?" },
  anyone = { "Anyone there?", "Hello? Anyone?" },
}
-- Greetings and partings in this voice's own idiom.
local greetHello = { "Hello, hello", "Greetings, friend", "Oh, hello there", "Well met", "Salutations", "Systems online! Hello!", "Hello! Right on schedule" }
local greetBye = { "Goodbye, goodbye", "Off I go", "Farewell, friend", "See you soon", "Keep your gears oiled", "Catch you on the next cycle", "Shutting down. Farewell!" }
local greetMorning, greetEvening, greetNight = { "Good morning", "A bright morning to you", "Morning diagnostics complete. Good morning" }, { "Good evening", "A fine evening to you" }, { "Good night", "Sleep well, power down", "Powering down for the night" }
local greetWhatNews = { "what is new", "any news", "what have you been up to", "what is the latest", "what news", "status report, please" }
local greetHowAreYou = { "how are you", "all systems nominal, and you", "doing splendidly, you", "fine, fine, and you", "running smoothly, you" }
local greetMeet = { "a pleasure to meet you", "oh, delighted to meet you", "well met, friend", "good to meet you", "welcome, welcome" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "everyone", "colleagues" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews }, { "what's up", greetWhatNews },
  { "how are you", greetHowAreYou }, { "how are you today", greetHowAreYou }, { "how are you doing", greetHowAreYou }, { "how's it going", greetHowAreYou },
  { "nice to meet you", greetMeet }, { "pleased to meet you", greetMeet },
  { "my name is", { "I am", "designation", "the name is", "you can call me", "I go by" } },
  -- address
  { "man", "friend" }, { "dude", "friend" }, { "bro", "friend" }, { "guys", "everyone" }, { "guy", "fellow" }, { "kid", "little one" }, { "kids", "little ones" }, { "friend", "friend" },
  -- gnome life
  { "god", "the Great Tinker" }, { "gods", "the makers" }, { "luck", "a favorable variable" }, { "lucky", "statistically fortunate" }, { "unlucky", "statistically unfortunate" }, { "luckily", "by a favorable variable" },
  { "home", "the workshop" }, { "house", "workshop" }, { "city", "Gnomeregan" }, { "town", "the settlement" }, { "work", "research" }, { "job", "project" }, { "boss", "the head engineer" },
  { "money", "funding" }, { "rich", "well funded" }, { "poor", "underfunded" }, { "buy", "acquire" }, { "sell", "liquidate" }, { "shop", "the parts dealer" }, { "shopping", "acquiring parts" },
  { "car", "mechanostrider" }, { "horse", "mechanostrider" }, { "mount", "mechanostrider" }, { "bike", "mechanostrider" }, { "gun", "blunderbuss" }, { "bomb", "explosive device" }, { "bombs", "explosive devices" },
  { "computer", "difference engine" }, { "machine", "contraption" }, { "machines", "contraptions" }, { "tool", "instrument" }, { "tools", "instruments" }, { "thing", "gizmo" }, { "things", "gizmos" }, { "stuff", "components" },
  { "food", "fuel" }, { "eat", "refuel" }, { "hungry", "low on fuel" }, { "sleep", "power down" }, { "tired", "running low" }, { "coffee", "high-octane fuel" }, { "beer", "sparkling brew" }, { "drink", "a tonic" },
  -- manner
  { "cool", "fascinating" }, { "awesome", "remarkable" }, { "amazing", "extraordinary" }, { "nice", "optimal" }, { "great", "excellent" }, { "good", "satisfactory", chance = 0.4 }, { "perfect", "precisely calibrated" },
  { "bad", "suboptimal" }, { "terrible", "catastrophic" }, { "broken", "malfunctioning" }, { "wrong", "miscalculated" }, { "weird", "anomalous" }, { "crazy", "unhinged" }, { "stupid", "inefficient" }, { "idiot", "defective unit" },
  { "angry", "overheating" }, { "happy", "delighted" }, { "sad", "deflated" }, { "sick", "malfunctioning" }, { "hurt", "damaged" }, { "dead", "decommissioned" }, { "die", "get decommissioned" }, { "kill", "neutralize" }, { "killed", "neutralized" },
  { "fast", "high-velocity" }, { "slow", "underclocked" }, { "big", "oversized" }, { "small", "compact" }, { "tiny", "micro" }, { "strong", "reinforced" }, { "weak", "flimsy" }, { "enemy", "hostile" }, { "enemies", "hostiles" },
  { "very", "extremely" }, { "really", "genuinely" }, { "probably", "in all probability" }, { "maybe", "theoretically" }, { "yes", "affirmative" }, { "yeah", "yes" }, { "yep", "yes" }, { "nope", "negative" },
  { "ha", "hee" }, { "ha ha", "hee hee" }, { "i think", "my hypothesis is" }, { "i don't know", "insufficient data" }, { "i do not know", "insufficient data" }, { "i know", "I have confirmed" },
  { "come on", "come along" }, { "calm down", "lower your voltage" }, { "relax", "power down a moment" }, { "be careful", "mind the blast radius" }, { "take care", "keep your gears oiled" },
  { "right now", "immediately" }, { "soon", "shortly" }, { "later", "at a later interval" }, { "look", "observe" }, { "watch", "observe" }, { "try", "test" }, { "tried", "tested" }, { "plan", "schematic" }, { "idea", "hypothesis" }, { "ideas", "hypotheses" },
  { "problem", "malfunction" }, { "problems", "malfunctions" }, { "fix", "repair" }, { "fixed", "repaired" }, { "build", "fabricate" }, { "make", "fabricate" }, { "made", "fabricated" },
  { "humans", "the tall folk" }, { "human", "tall one" },
  { "secret", "classified variable" }, { "rumor", "unverified data point" }, { "stranger", "unknown entity" },
  { "journey", "expedition" }, { "brave", "risk-tolerant" }, { "excuse me", "pardon the interruption" },
}))

local thick = E.Compile({
  { "hello", "greetings and salutations" }, { "goodbye", "powering down, goodbye" }, { "okay", "confirmed" }, { "ok", "confirmed" }, { "alright", "confirmed" },
  { "friend", "esteemed colleague" }, { "friends", "esteemed colleagues" }, { "everyone", "all units" }, { "everybody", "all units" }, { "team", "the research team" }, { "group", "the research team" },
  { "go", "proceed" }, { "come", "approach" }, { "run", "execute evasive maneuvers" }, { "stop", "cease" }, { "wait", "stand by" }, { "help", "render assistance" },
  { "talk", "confer" }, { "say", "state" }, { "said", "stated" }, { "tell", "inform" }, { "ask", "query" }, { "question", "query" }, { "answer", "output" },
  { "see", "detect", chance = 0.4 }, { "find", "locate" }, { "found", "located" }, { "lost", "misplaced" }, { "start", "initiate" }, { "begin", "initiate" }, { "finish", "finalize" }, { "done", "complete" },
  { "orc", "oversized green specimen" }, { "orcs", "oversized green specimens" }, { "troll", "lanky specimen" }, { "trolls", "lanky specimens" }, { "monster", "unidentified specimen" }, { "monsters", "unidentified specimens" },
  { "magic", "arcane engineering" }, { "spell", "arcane procedure" }, { "spells", "arcane procedures" }, { "sword", "blade apparatus" }, { "weapon", "apparatus" }, { "armor", "plating" },
  { "wow", "great gears of Gnomeregan" }, { "oh", "oh my" }, { "ouch", "structural damage" }, { "ow", "structural damage" }, { "afraid", "experiencing elevated caution" }, { "scared", "experiencing elevated caution" },
  { "love", "am highly compatible with" }, { "hate", "am highly incompatible with" }, { "like", "approve of", chance = 0.5 }, { "want", "require" }, { "need", "require" },
  { "mistake", "calculation error" }, { "secret", "classified data" },
})

local openers = { "Eureka!", "Fascinating.", "Right!" }

-- Engineer's cadence: questions get an inquisitive lead, exclamations a sparking tail.
local sentenceStyles = {
  question = { lead = { "Query:", "Tell me, tell me," }, chance = 0.25 },
  exclamation = { tail = { "For Gnomeregan!", "Science!", "It works, it works!" }, chance = 0.2 },
  suggestive = { lead = { "Hypothesis: we should", "I propose we" }, chance = 0.25 },
  imperative = { tail = { "Quickly now." }, chance = 0.15 },
}

local genderSwaps = {
  female = { sir = "madam" },
  male = { madam = "sir" },
}

ns.RegisterVoice({
  key = "gnome", label = "Gnome", kind = "race", raceTokens = { "Gnome", "Mechagnome" }, faction = "Alliance", levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = text
    -- Nicknames run first so race-name words aren't shadowed by Gnome's own single-word swaps.
    s = E.Apply(s, E.Nicknames("gnome"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "heavy" and math.random() < 0.2 then s = E.Pick(openers) .. " " .. s end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
