-- Paranoid: a personality voice, selectable instead of a race/class/form on any channel.
-- Suspicious of everything, convinced someone is always listening. Normal: a little guarded.
-- Thick: full conspiracy-brain, glancing over its own shoulder mid-sentence.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", keep your voice down", ", they're listening" },
  yes = { "Yes... but why do you ask", "Yes, I think, who wants to know" },
  no = { "No", "No, and don't ask again", "Absolutely not, it's a trap" },
  ok = { "Fine, but I'm watching", "Alright, cautiously", "Very well, I suppose" },
  nice = { "Nice... too nice", "Good, suspiciously good", "Hm, that's fine, I guess" },
  laugh = { "Heh, nervously", "Ha... was that a joke?", "*laughs, looking around*" },
  careful = { "Careful, they're watching", "Watch out, it's a trap", "Be careful, trust no one" },
  behind = { "Behind you, I knew it" },
  heal = { "Heal me, quickly, before they notice", "I'm hurt, don't tell anyone, heal me", "Need healing, discreetly" },
  mana = { "Out of mana, don't tell them", "Low on mana, they'll know" },
  back = { "I'm back, did anyone follow me", "Back, was anyone watching" },
  brb = { "Back shortly, don't let anyone in", "Stepping away, watch my back" },
  afk = { "Away a moment, trust no one", "Gone a second, stay alert" },
  wp = { "Well done... too easy", "Good work, but something's off", "Well played, I suppose, hm" },
  yw = { "You're welcome, I think", "Don't mention it, to anyone" },
  idk = { "I don't know, and that worries me", "No idea, which is suspicious" },
  agree = { "Agreed, cautiously", "Same, but keep it quiet", "I suppose, hm" },
  maybe = { "Maybe, it's hard to say", "Perhaps, but who's asking" },
  ofcourse = { "Of course... wait, why?", "Sure, I guess" },
  noway = { "No way, it's a trap", "Never, they'd know" },
  really = { "Really? Who told you?", "Is that so? How do you know?" },
  wow = { "Whoa, did you see that", "Hm, that's... unsettling" },
  damn = { "I knew it", "They're onto us", "Ugh, of course" },
  ohno = { "Oh no, they found us", "I knew this would happen" },
  stop = { "Stop, listen", "Stop, did you hear that" },
  go = { "Let's go, quietly", "Move, before they notice", "Hurry, stay low" },
  attack = { "Get them before they get us", "Attack, carefully", "Strike first" },
  run = { "Run, they're coming", "Flee, don't look back", "Get out, now" },
  whatever = { "Whatever, I don't trust it", "Fine, suspicious as it is" },
  friend = { "friend... I think" },
  friends = { "everyone, if we can trust them", "all of you, allegedly" },
  please = { "Please, quietly", "Please, before it's too late" },
  thanks = { "Many thanks. Keep this quiet." },
  wait = { "Wait, did you hear that", "Hold on, something's wrong", "One moment, let me check" },
  help = { "Help, they're here", "Help me, quietly", "I need help, trust me" },
  ready = { "Ready, I guess, are we sure", "Ready, stay alert", "I'm ready, watch the shadows" },
  where = { "Where are you? Were you followed?", "Where did everyone go? Too quiet" },
  follow = { "Follow me, stay low", "This way, quietly" },
  omw = { "On my way, carefully", "Coming, keeping to the shadows" },
  inc = { "Incoming, I told you", "They're here, I knew it" },
  sorry = { "Sorry, I was distracted, watching", "My bad, I thought I saw something" },
  wb = { "Welcome back, were you followed?", "You're back, anyone see you?" },
  welcome = { "Welcome, we don't get many visitors", "Welcome, cautiously" },
  goodluck = { "Good luck, watch your back", "Luck, you'll need it" },
  gtg = { "I have to go, they're watching", "Leaving, don't follow me" },
  fight = { "Fight, they're after us", "Let's fight, carefully" },
  why = { "Why? Why do you want to know?", "Why? Who's asking?", "Why? That's suspicious" },
  what = { "What? What did you hear?", "What now? They're watching", "What? Keep your voice down" },
  howlong = { "How long? Too long, they'll find us", "How long? We can't stay here" },
  who = { "Who's that? Don't trust them", "Who? Who sent them?" },
  anyone = { "Anyone there? I know you're there", "Anyone? Show yourself" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "who's asking", "keep your voice down, hi", "careful what you say, greetings", "were you followed" }
local greetBye = { "watch your back, bye", "stay vigilant, farewell", "bye, trust no one" }
local greetMorning, greetEvening, greetNight = { "morning. did you check the locks" }, { "evening. they come out at dusk" }, { "good night. sleep with one eye open", "night. check under the bed" }
local greetWhatNews = { "who wants to know", "the walls have ears, so hush", "something's off, I can feel it", "can't say, might be listening", "not much, allegedly" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "every one of you", "you people" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "who's asking" }, { "hello", "who's asking" }, { "hi", "keep your voice down, hi" },
  { "greetings", "careful what you say, greetings" }, { "goodbye", "watch your back, bye" },
  { "farewell", "stay vigilant, farewell" }, { "bye", "bye, trust no one" },
  { "how are you", { "still being watched, but fine", "can't be too careful, but ok", "alert as always", "holding up, they haven't got me yet", "fine, probably bugged" } },
  { "how are you today", { "still being watched today, but fine", "can't be too careful today, but ok", "alert as always today", "holding up today, they haven't got me yet", "fine today, probably bugged" } },
  { "how are you doing", { "still being watched, but fine", "can't be too careful, but ok", "alert as always", "holding up, they haven't got me yet", "fine, probably bugged" } },
  { "how's it going", { "still being watched, but fine", "can't be too careful, but ok", "alert as always", "holding up, they haven't got me yet", "fine, probably bugged" } },
  { "what's up", { "who wants to know", "the walls have ears, so hush", "something's off, I can feel it", "can't say, might be listening", "not much, allegedly" } },
  { "what is up", { "who wants to know", "the walls have ears, so hush", "something's off, I can feel it", "can't say, might be listening", "not much, allegedly" } },
  { "nice to meet you", { "how do I know you're really you", "we'll see about that", "suspicious, but nice to meet you", "can't be too careful, nice to meet you", "noted, nice to meet you, I suppose" } },
  { "pleased to meet you", { "how do I know you're really you", "we'll see about that", "suspicious, but nice to meet you", "can't be too careful, nice to meet you", "noted, nice to meet you, I suppose" } },
  { "my name is", { "that's classified, but it's", "officially, it's", "don't repeat this, it's", "allegedly, it's", "for the record, it's" } },
  { "yes", "yes, allegedly" }, { "aye", "yes, allegedly" }, { "ok", "fine, but I'm watching" },
  { "okay", "fine, but I'm watching" }, { "very well", "fine, but I'm watching" }, { "alright", "fine, but I'm watching" },
  { "all right", "fine, but I'm watching" }, { "sure", "sure, if that's really what's happening" },
  { "indeed", "exactly as I suspected" }, { "no", "no, and don't ask why" },
  { "thank you", "thanks, I guess, stay alert" }, { "thanks", { "thanks, noted", "Thanks. Who's listening?" } },
  { "sorry", "sorry, didn't mean to be seen" }, { "my apologies", "sorry, didn't mean to be seen" },
  { "good luck", "watch yourself out there" }, { "see you later", "if I'm still around, see you later" },
  { "wow", "suspicious" }, { "ha", "funny, real funny" }, { "ha ha", "funny, real funny" }, { "heh", "heh, right" },
  { "friend", "ally (for now)" }, { "friends", "allies (for now)" }, { "enemy", "the one behind this, probably" },
  { "enemies", "the ones behind this, probably" }, { "everyone", "everyone, allegedly" }, { "people", "people, allegedly" },
  { "home", "my safehouse" }, { "house", "my safehouse" },
  { "fast", "fast, before they notice" }, { "quickly", "fast, before they notice" }, { "run", "move, quietly" },
  { "fight", "confront, carefully" }, { "kill", "eliminate, quietly" }, { "angry", "on edge" },
  { "mad", "on edge" }, { "happy", "cautiously pleased" },
  { "tired", "tired of watching my back" }, { "weary", "tired of watching my back" },
  { "gold", "resources (don't flaunt it)" }, { "money", "resources (don't flaunt it)" },
  { "hurry", "hurry, before they catch on" }, { "afraid", "on alert" }, { "scared", "rightfully cautious" },
}))

local thick = E.Compile({
  { "i am", "I am, allegedly," }, { "i will", "I will, quietly," }, { "that is", "that is, suspiciously," },
  { "i think", "I suspect" }, { "i believe", "I suspect" },
})

local openers = { "*looks around*", "Keep your voice down.", "Shh.", "Who told you that?", "*checks the door*" }

local sentenceStyles = {
  question = { lead = { "Tell me the truth:", "Who told you to ask:" }, chance = 0.3 },
  exclamation = { tail = { "They're watching!", "Coincidence? I think not!", "Mark my words!" }, chance = 0.3 },
  suggestive = { lead = { "Quietly, we should", "Off the record, we could" }, chance = 0.3 },
  imperative = { tail = { "before they notice.", "and don't tell anyone." }, chance = 0.25 },
}

-- Tone only: no word swaps, just the lead/tail/opener flavor. Used both at the end of a full
-- Paranoid translation and, layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "paranoid", label = "Paranoid", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Paranoid rewrites your message with suspicious, conspiracy-brained phrasing as your main voice - check the preview before sending anything important. Layered on top of a race/class voice, it only adds wary leads/tails and the odd glance over its shoulder.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("paranoid"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
