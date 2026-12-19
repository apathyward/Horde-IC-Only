-- Gloomy: a personality voice, selectable instead of a race/class/form on any channel.
-- Resigned, deflated, perpetually expecting the worst - in the spirit of a certain gloomy
-- donkey, but in its own words. Normal: a tired sigh under everything. Thick: fully deflated,
-- exclamation points lose their nerve and trail off into "...".
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", not that it matters", ", for all the good it does" },
  yes = { "Yes, I suppose", "If we must", "Yes... sigh" },
  no = { "No", "No, as expected", "Of course not" },
  ok = { "Fine", "Very well, whatever", "If it must be so" },
  nice = { "How nice, I suppose", "Good, for now", "That's... something" },
  laugh = { "Heh", "Ha, I suppose", "*sighs, almost smiles*" },
  careful = { "Careful, not that it helps", "Watch out, for all the good it does", "Careful" },
  behind = { "Behind you, naturally" },
  heal = { "Heal me, if you care to", "I'm dying, as usual", "Healing would be nice, I suppose" },
  mana = { "Out of mana, of course", "Empty, like everything" },
  back = { "I'm back, sadly", "Back. Did anyone notice" },
  brb = { "Back shortly, probably", "Stepping away, not that it matters" },
  afk = { "Away a moment", "Gone a while, you won't miss me" },
  wp = { "Well done, I suppose", "Good work, for once", "It could have been worse" },
  yw = { "Don't mention it", "It was nothing, like most things" },
  idk = { "I don't know. I rarely do", "No idea, as always" },
  agree = { "Agreed, sadly", "Same, unfortunately", "I suppose so" },
  maybe = { "Maybe. Probably not", "Perhaps, but I doubt it" },
  ofcourse = { "Of course", "Naturally" },
  noway = { "No way", "Never, obviously" },
  really = { "Really?", "Oh, really" },
  wow = { "Huh", "Well. That happened", "Huh. Figures." },
  damn = { "Of course", "Typical", "Ugh" },
  ohno = { "Oh no. Naturally", "Of course this happens" },
  stop = { "Stop", "Stop, please" },
  go = { "Let's go, I suppose", "Come on, if we must", "Fine, let's move" },
  attack = { "Attack, for all the good it does", "Get them, I suppose" },
  run = { "Run, as usual", "Flee, we always do" },
  whatever = { "Whatever", "Does it matter" },
  friend = { "friend, I suppose" },
  friends = { "everyone, such as we are" },
  please = { "Please", "Please, if it's not too much" },
  thanks = { "Many thanks, I suppose." },
  wait = { "Wait", "Hold on, a moment", "One moment, sigh" },
  help = { "Help, if anyone cares", "Help me, I suppose" },
  ready = { "Ready, I suppose", "As ready as I'll ever be" },
  where = { "Where are you?", "Where did everyone go? Typical" },
  follow = { "Follow me, if you like", "This way, I think" },
  omw = { "On my way, slowly", "Coming, I suppose" },
  inc = { "Incoming, of course", "Here they come. Wonderful" },
  sorry = { "Sorry", "Sorry, as always", "My fault, naturally" },
  wb = { "Welcome back, I suppose", "You're back. Good, I think" },
  welcome = { "Welcome, for what it's worth", "Welcome" },
  goodluck = { "Good luck, you'll need it", "Luck. Ha" },
  gtg = { "I have to go", "Leaving now, not that it matters" },
  fight = { "Fight, I suppose", "Let's get this over with" },
  why = { "Why? Does it matter?", "Why indeed", "Why? It won't help" },
  what = { "What now?", "What is it this time?", "What? More bad news?" },
  howlong = { "How long? Forever, probably", "How much longer? Not that it matters" },
  who = { "Who's that? Probably bad news", "Who? Oh. Someone" },
  anyone = { "Anyone there? No, of course not", "Anyone? Didn't think so" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "oh. hello", "hi, if you must", "greetings, for what it's worth", "oh. it's you" }
local greetBye = { "goodbye, I guess", "farewell, not that it changes much", "bye, I suppose" }
local greetMorning, greetEvening, greetNight = { "good morning. allegedly", "morning. another one" }, { "good evening. it got dark again" }, { "good night. not that I'll sleep", "night. whatever" }
local greetWhatNews = { "nothing good, probably", "not much, as usual", "the same gray sky, I suppose", "oh, nothing worth mentioning", "just getting through it" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "the rest of you" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "oh. hello, I suppose" }, { "hello", "oh. hello" }, { "hi", "hi, if you must" },
  { "greetings", "greetings, for what it's worth" }, { "goodbye", "goodbye, I guess" },
  { "farewell", "farewell, not that it changes much" }, { "bye", "bye, I suppose" },
  { "how are you", { "oh, the usual", "could be worse, probably", "still here, somehow", "about as well as can be expected", "same as always, unfortunately" } },
  { "how are you today", { "the usual today", "could be worse today, probably", "still here today, somehow", "about as well as can be expected today", "same as always today, unfortunately" } },
  { "how are you doing", { "oh, the usual", "could be worse, probably", "still here, somehow", "about as well as can be expected", "same as always, unfortunately" } },
  { "how's it going", { "oh, the usual", "could be worse, probably", "still here, somehow", "about as well as can be expected", "same as always, unfortunately" } },
  { "what's up", { "nothing good, probably", "not much, as usual", "the same gray sky, I suppose", "oh, nothing worth mentioning", "just getting through it" } },
  { "what is up", { "nothing good, probably", "not much, as usual", "the same gray sky, I suppose", "oh, nothing worth mentioning", "just getting through it" } },
  { "nice to meet you", { "nice to meet you too, I suppose", "well, that's something, I guess", "hope it works out better than usual", "nice of you to say, anyway", "a pleasure, for now" } },
  { "pleased to meet you", { "nice to meet you too, I suppose", "well, that's something, I guess", "hope it works out better than usual", "nice of you to say, anyway", "a pleasure, for now" } },
  { "my name is", { "they call me", "it's, for what it's worth", "I'm", "I suppose I'm", "I go by" } },
  { "yes", "yes, unfortunately" }, { "aye", "aye, for what little it's worth" }, { "ok", "fine, so be it" }, { "okay", "fine, so be it" },
  { "very well", "fine, so be it" }, { "alright", "fine, so be it" }, { "all right", "fine, so be it" },
  { "sure", "if you insist" }, { "indeed", "indeed, apparently" }, { "no", "no, probably for the best" },
  { "thank you", "oh, thanks, I suppose" }, { "thanks", { "thanks, for what it's worth", "Thanks, I suppose." } },
  { "sorry", "sorry, as usual" }, { "my apologies", "sorry, as usual" },
  { "good luck", "good luck, for all the good it'll do" }, { "see you later", "see you later, I suppose" },
  { "wow", "huh. figures" }, { "ha", "hah, sure" }, { "ha ha", "hah, sure" }, { "heh", "heh" },
  { "friend", "the one who puts up with me" }, { "friends", "the few who put up with me" },
  { "enemy", "another thing going wrong" }, { "enemies", "more things going wrong" },
  { "everyone", "everyone, apparently" }, { "people", "everyone, apparently" },
  { "home", "wherever I end up" }, { "house", "wherever I end up" },
  { "fast", "fast, not that it helps" }, { "quickly", "fast, not that it helps" }, { "run", "shuffle along" },
  { "fight", "deal with it, somehow" }, { "kill", "deal with, eventually" }, { "angry", "tired of it, mostly" },
  { "mad", "tired of it, mostly" }, { "happy", "not unhappy, for once" },
  { "tired", "always tired, really" }, { "weary", "always tired, really" },
  { "gold", "a little something, I guess" }, { "money", "a little something, I guess" },
  { "hurry", "hurry, I suppose, if it matters" }, { "afraid", "resigned to it" }, { "scared", "it was bound to happen" },
}))

local thick = E.Compile({
  { "i am", "I am, for what it's worth," }, { "i will", "I suppose I will" }, { "i would", "I suppose I would" },
  { "that is", "that is, I guess," }, { "i think", "I suppose" }, { "i believe", "I suppose" },
})

local openers = { "Oh.", "Well.", "Hm.", "Ugh.", "Figures." }

local sentenceStyles = {
  question = { tail = { "not that it matters, but...", "for what it's worth." }, chance = 0.3 },
  exclamation = { tail = { "I suppose that's something.", "well, there it is." }, chance = 0.3 },
  suggestive = { lead = { "I suppose we could", "not that it'll help, but we could" }, chance = 0.3 },
  imperative = { tail = { "if that even helps.", "for all the good it'll do.", "Not that it'll help." }, chance = 0.25 },
}

-- Tone only: no word swaps, just the punctuation shift (thick drains an exclamation into
-- "...") plus lead/tail/opener flavor. Used both at the end of a full Gloomy translation and,
-- layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  -- deflated energy: an exclamation loses its nerve and trails off
  if level == "heavy" then s = s:gsub("!$", "...") end
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "gloomy", label = "Gloomy", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Gloomy rewrites your message with resigned, deflated phrasing as your main voice - check the preview if you want the point to still land. Layered on top of a race/class voice, it only adds sighing leads/tails and trailing punctuation.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("gloomy"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
