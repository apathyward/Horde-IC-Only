-- Aggressive: a personality voice, selectable instead of a race/class/form on any channel.
-- Blunt, confrontational, short on patience. Normal: terse and a little sharp. Thick: dialed
-- up to full confrontation, with softeners stripped and exclamation everywhere.
-- DISCLAIMER (shown in the settings UI): this voice dramatically rewrites tone and can make a
-- harmless line read like a threat or a challenge, so it is not picked by default for any
-- channel and the UI nudges players to check the preview before using it.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", now", ", and don't make me repeat it" },
  yes = { "Yeah", "Damn right", "Yes, obviously" },
  no = { "No", "Hell no", "Not happening" },
  ok = { "Fine", "Whatever, fine", "Alright, alright" },
  nice = { "Finally", "About time", "Not bad, for once" },
  laugh = { "Ha", "Hah, pathetic", "*snorts*" },
  careful = { "Watch it", "Don't screw this up", "Careful, idiot" },
  behind = { "Behind you, move" },
  heal = { "Heal me, now", "Where are my heals", "Heal me, damn it" },
  mana = { "Out of mana, hold on", "Need mana, wait" },
  back = { "Back. Miss me?", "I'm back, move" },
  brb = { "Back in a sec, don't die", "Hold on, back shortly" },
  afk = { "Stepping away, don't touch anything", "Away a sec" },
  wp = { "Good. Finally", "About damn time", "Not bad" },
  yw = { "Yeah, yeah", "Don't mention it. Ever" },
  idk = { "How should I know", "No idea, figure it out" },
  agree = { "Obviously", "Yeah, same", "For once, agreed" },
  maybe = { "Maybe", "Doubt it" },
  ofcourse = { "Of course", "Obviously" },
  noway = { "No way", "Not a chance in hell" },
  really = { "Really?", "Seriously?" },
  wow = { "Huh", "Well, damn" },
  damn = { "Damn it", "Ugh", "Blast" },
  ohno = { "Great, just great", "Oh, perfect" },
  stop = { "Stop", "Knock it off" },
  go = { "Move it", "Let's go, now", "Hurry up" },
  attack = { "Kill it", "Get them", "Attack, now" },
  run = { "Run", "Get out, now", "Move" },
  whatever = { "Whatever", "Don't care" },
  friend = { "pal" },
  friends = { "everyone", "you lot" },
  please = { "Oh, manners. There, I said it", "Just do it", "Do it. Now." },
  thanks = { "Thanks. Don't make it weird." },
  wait = { "Wait", "Hold on", "Hang on, damn it" },
  help = { "Help, now", "Need a hand here", "Help me, come on" },
  ready = { "Ready", "Been ready", "Ready, let's go" },
  where = { "Where the hell are you?", "Where is everyone?" },
  follow = { "Follow me", "On me, now", "Keep up" },
  omw = { "On my way", "Coming, hold on" },
  inc = { "Incoming", "Here they come" },
  sorry = { "Fine, sorry", "My bad, okay?" },
  wb = { "Back already?", "About time you're back" },
  welcome = { "Welcome, don't slow us down", "Welcome" },
  goodluck = { "Good luck, you'll need it", "Don't die" },
  gtg = { "Gotta go", "I'm out" },
  fight = { "Let's fight", "Bring it" },
  why = { "Why?", "Why? Spit it out", "Give me one good reason" },
  what = { "What?", "What now?", "What do you want?" },
  howlong = { "How long?", "How long are we going to stand around?" },
  who = { "Who's that?", "Who wants to know?" },
  anyone = { "Anyone there?", "Anyone? Speak up" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "yeah", "what do you want", "what", "yeah, what" }
local greetBye = { "get lost then", "whatever, I'm out", "later" }
local greetMorning, greetEvening, greetNight = { "morning. don't talk to me yet" }, { "evening. what" }, { "night. finally", "go to bed already" }
local greetWhatNews = { "what do you want", "spit it out", "say your piece", "what now", "talk fast" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "the lot of you", "every one of you" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "what do you want" }, { "hello", "yeah" }, { "hi", "yeah" },
  { "greetings", "what" }, { "goodbye", "get lost then" }, { "farewell", "whatever, I'm out" }, { "bye", "later" },
  { "how are you", { "ready to fight, what about you", "fine, why do you care", "still standing, obviously", "never better, bring it on", "good enough to wreck something" } },
  { "how are you today", { "ready to fight today, what about you", "fine today, why do you care", "still standing today, obviously", "never better today, bring it on", "good enough today to wreck something" } },
  { "how are you doing", { "ready to fight, what about you", "fine, why do you care", "still standing, obviously", "never better, bring it on", "good enough to wreck something" } },
  { "how's it going", { "ready to fight, what about you", "fine, why do you care", "still standing, obviously", "never better, bring it on", "good enough to wreck something" } },
  { "what's up", { "what do you want", "spit it out", "say your piece", "what now", "talk fast" } },
  { "what is up", { "what do you want", "spit it out", "say your piece", "what now", "talk fast" } },
  { "nice to meet you", { "don't waste my time", "we'll see if you're worth it", "hmph, fine", "try not to disappoint me", "good, now prove it" } },
  { "pleased to meet you", { "don't waste my time", "we'll see if you're worth it", "hmph, fine", "try not to disappoint me", "good, now prove it" } },
  { "my name is", { "name's", "the name's", "remember it:", "they call me", "it's" } },
  { "yes", "obviously" }, { "aye", "obviously" }, { "ok", "fine, whatever" }, { "okay", "fine, whatever" },
  { "very well", "fine" }, { "alright", "fine" }, { "all right", "fine" }, { "sure", "fine" },
  { "indeed", "obviously" }, { "no", "no, end of discussion" },
  { "thank you", { "yeah, whatever, thanks", "Yeah, thanks." } }, { "thanks", { "yeah, thanks", "Yeah, thanks." } },
  { "sorry", "tch, my bad" }, { "my apologies", "tch, my bad" },
  { "good luck", "don't screw it up" }, { "see you later", "later" },
  { "wow", "huh" }, { "ha", "ha" }, { "ha ha", "ha" }, { "heh", "heh" },
  { "friend", "ally, don't push it" }, { "friends", "allies, don't push it" },
  { "enemy", "target" }, { "enemies", "targets" }, { "everyone", "all of you" }, { "people", "lot of you" },
  { "home", "base" }, { "house", "base" }, { "fast", "fast, obviously" }, { "quickly", "fast, obviously" },
  { "run", "move" }, { "fight", "fight" }, { "kill", "crush" }, { "angry", "furious" }, { "mad", "furious" },
  { "happy", "fired up" }, { "tired", "still standing" }, { "weary", "still standing" },
  { "gold", "spoils" }, { "money", "spoils" }, { "hurry", "move it" }, { "afraid", "on edge, not scared" },
  { "scared", "on edge" },
}))

local thick = E.Compile({
  { "please", "" }, { "kindly", "" }, { "i think", "" }, { "i believe", "" },
  { "would you", "will you" }, { "could you", "can you" }, { "i am", "I'm" }, { "i would", "I" },
})

local openers = { "Tch.", "Hmph.", "Grr.", "Enough.", "Move." }

local sentenceStyles = {
  question = { lead = { "Answer me:", "Spit it out:", "Cut to it:", "Make it quick:" }, chance = 0.3 },
  exclamation = { tail = { "Don't test me!", "Deal with it!" }, chance = 0.25 },
  suggestive = { lead = { "We're doing this:", "Here's the plan, like it or not:" }, chance = 0.3 },
  imperative = { tail = { "Now!", "Move!", "No excuses!" }, chance = 0.3 },
}

-- Tone only: no word swaps, just the punctuation shift (thick forces a period into an
-- exclamation) plus lead/tail/opener flavor. Used both at the end of a full Aggressive
-- translation and, layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if level == "heavy" then s = s:gsub("%.$", "!") end
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and level == "heavy" and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "aggressive", label = "Aggressive", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Aggressive rewrites your message with a sharp, confrontational edge as your main voice - check the preview before sending anything you don't want to sound like a threat. Layered on top of a race/class voice, it only adds blunt leads/tails and sharper punctuation.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("aggressive"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
