-- Flirty: a personality voice, selectable instead of a race/class/form on any channel.
-- Leans on pet names and euphemism rather than grammar changes. Normal: a light flirtatious
-- touch. Thick: full-on, over-the-top flirting with more pet names and winks.
-- DISCLAIMER (shown in the settings UI): this voice dramatically rewrites tone and can turn an
-- ordinary line into something far more suggestive than intended, so it is not picked by
-- default for any channel and the UI nudges players to check the preview before using it.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", darling", ", gorgeous" },
  yes = { "Yes, darling", "Mm, yes", "Anything for you" },
  no = { "No, sweetie", "Not tonight, darling", "Oh, no no" },
  ok = { "Fine, gorgeous", "Alright, cutie", "If you insist, darling" },
  nice = { "Ooh, I like that", "Gorgeous", "Now that's attractive", "Mm, lovely" },
  laugh = { "*giggles*", "Hah, you're adorable", "*laughs, touching your arm*" },
  careful = { "Careful, I'd hate to see you hurt", "Watch yourself, handsome", "Easy there, darling" },
  behind = { "Behind you, gorgeous" },
  heal = { "Kiss it better? Heal me", "I need a healer's touch", "Heal me, darling" },
  mana = { "I'm spent, darling", "Running low, sweetie" },
  back = { "Miss me? I'm back", "Back, darling" },
  brb = { "Don't go anywhere, back soon", "Back in a moment, gorgeous" },
  afk = { "Stepping away, think of me", "Away a moment, darling" },
  wp = { "Well done, handsome", "Impressive, darling", "Mm, nicely done" },
  yw = { "Any time, gorgeous", "For you? Always" },
  idk = { "No idea, darling", "Couldn't say, cutie" },
  agree = { "Mm, agreed", "Same, darling", "You read my mind" },
  maybe = { "Maybe, if you ask nicely", "Perhaps, darling" },
  ofcourse = { "Of course, darling", "Obviously, gorgeous" },
  noway = { "No way, sweetie", "Oh, never" },
  really = { "Really, darling?", "Oh really?" },
  wow = { "Oh my", "Well, hello" },
  damn = { "Ugh, darling", "Oh, bother" },
  ohno = { "Oh no, sweetie", "Oh dear, darling" },
  stop = { "Stop, naughty", "Easy, darling" },
  go = { "Come with me, gorgeous", "Let's go, darling", "Hurry, cutie" },
  attack = { "Get them, handsome", "Show me what you've got", "Attack, darling" },
  run = { "Run, sweetie", "Let's get out of here, darling" },
  whatever = { "Whatever you say, darling", "If you like, sweetie" },
  friend = { "darling", "sweetie" },
  friends = { "darlings", "lovelies" },
  please = { "Please, darling", "Pretty please" },
  thanks = { "Oh, you're too kind", "Such a charmer" },
  wait = { "Wait for me, gorgeous", "One moment, darling", "Hold on, sweetie" },
  help = { "Help a girl out", "Help me, handsome", "I need you" },
  ready = { "Ready when you are, darling", "Ready, gorgeous" },
  where = { "Where are you, darling?", "Where did everyone go, sweetie?" },
  follow = { "Follow me, gorgeous", "This way, darling" },
  omw = { "On my way, darling", "Coming, sweetie" },
  inc = { "Incoming, darling", "Company, gorgeous" },
  sorry = { "Sorry, darling", "Forgive me, sweetie" },
  wb = { "Welcome back, gorgeous", "Missed you, darling" },
  welcome = { "Welcome, darling", "Well, welcome" },
  goodluck = { "Good luck, handsome", "Luck be with you, darling" },
  gtg = { "I have to go, darling", "Must dash, sweetie" },
  fight = { "Let's fight, gorgeous", "Show me, darling" },
  why = { "Why, darling?", "Oh, why?", "Tell me why, sweetheart" },
  what = { "What is it, love?", "What now, darling?", "Yes, sweetheart?" },
  howlong = { "How long, darling?", "How much longer do I have to wait for you?" },
  who = { "Who's that, handsome?", "And who might you be, gorgeous?" },
  anyone = { "Anyone there, darling?", "Is anybody lonely out there?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "well hello", "well hello there", "hey there", "hey there, gorgeous" }
local greetBye = { "until next time, darling", "until we meet again, gorgeous", "bye for now, cutie" }
local greetMorning, greetEvening, greetNight = { "good morning, sunshine", "morning, gorgeous" }, { "good evening, darling" }, { "good night, sweet thing", "sweet dreams, cutie" }
local greetWhatNews = { "just thinking about you", "nothing much, just admiring the view", "oh, just being irresistible", "what's on your mind, handsome", "just here looking fabulous" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you darlings", "my darlings", "you lovely lot" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "well hello there" }, { "hello", "well hello" }, { "hi", "hey there" },
  { "greetings", "well hello there" }, { "goodbye", "until next time, darling" },
  { "farewell", "until we meet again, gorgeous" }, { "bye", "bye for now, cutie" },
  { "how are you", { "all the better now that you're here", "feeling quite charming, thanks for asking", "wonderful, especially now", "delightful, and you", "simply smitten today" } },
  { "how are you today", { "all the better now that you're here today", "feeling quite charming today, thanks for asking", "wonderful today, especially now", "delightful today, and you", "simply smitten today" } },
  { "how are you doing", { "all the better now that you're here", "feeling quite charming, thanks for asking", "wonderful, especially now", "delightful, and you", "simply smitten today" } },
  { "how's it going", { "all the better now that you're here", "feeling quite charming, thanks for asking", "wonderful, especially now", "delightful, and you", "simply smitten today" } },
  { "what's up", { "just thinking about you", "nothing much, just admiring the view", "oh, just being irresistible", "what's on your mind, handsome", "just here looking fabulous" } },
  { "what is up", { "just thinking about you", "nothing much, just admiring the view", "oh, just being irresistible", "what's on your mind, handsome", "just here looking fabulous" } },
  { "nice to meet you", { "the pleasure is all mine, darling", "what a sight you are", "charmed, truly", "what a delight you are", "finally, someone worth meeting" } },
  { "pleased to meet you", { "the pleasure is all mine, darling", "what a sight you are", "charmed, truly", "what a delight you are", "finally, someone worth meeting" } },
  { "my name is", { "you may call me", "they call me", "the name's", "if you must know, it's", "darling, it's" } },
  { "yes", "of course, darling" }, { "aye", "of course, darling" }, { "ok", "anything for you" },
  { "okay", "anything for you" }, { "very well", "anything for you" }, { "alright", "anything for you" },
  { "all right", "anything for you" }, { "sure", "for you? always" }, { "indeed", "truly, darling" },
  { "no", "not today, sorry darling" },
  { "thank you", "you flatter me" }, { "thanks", { "much obliged, sweetheart", "Oh, you're too kind", "Such a charmer" } },
  { "later", "Until then, darling.", whole = true },
  { "sorry", "forgive me, darling" }, { "my apologies", "forgive me, darling" },
  { "good luck", "go get 'em, gorgeous" }, { "see you later", "until next time, darling" },
  { "wow", "my, my" }, { "ha", "heh, you're charming" }, { "ha ha", "heh, you're charming" }, { "heh", "heh" },
  { "friend", "darling" }, { "friends", "darlings" }, { "enemy", "rival (and not a very interesting one)" },
  { "enemies", "rivals (none very interesting)" }, { "everyone", "all you lovely people" }, { "people", "lovely people" },
  { "home", "my humble abode" }, { "house", "my humble abode" },
  { "fast", "swift as a wink" }, { "quickly", "swift as a wink" }, { "run", "dash off" },
  { "fight", "scuffle" }, { "kill", "dispatch, with style" }, { "angry", "a little hot-headed" },
  { "mad", "a little hot-headed" }, { "happy", "positively glowing" },
  { "tired", "worn out, but still radiant" }, { "weary", "worn out, but still radiant" },
  { "gold", "a little something" }, { "money", "a little something" },
  { "hurry", "quickly now, darling" }, { "afraid", "a little flustered" }, { "scared", "a bit weak in the knees" },
  -- Playful, PG-13 misreadings: an innocent chat phrase gets a wink-and-a-nudge reply instead
  -- of a straight answer. Whole-clause gated and chance-limited so this stays occasional, not
  -- constant, and never rewrites the player's actual words mid-sentence. Triggers use the
  -- uncontracted form ("that is") since E.Uncontract runs before this table.
  { "that is hard", { "Is it now? How intriguing, darling", "Oh? Do tell" }, whole = true, chance = 0.5 },
  { "that is tough", { "Is it now? How intriguing, darling", "Oh? Do tell" }, whole = true, chance = 0.5 },
  { "nice package", { "Why, thank you for noticing, darling", "Flattery will get you everywhere" }, whole = true, chance = 0.5 },
  { "i have wood", { "Do you now? How convenient, darling", "Well, aren't you handy" }, whole = true, chance = 0.5 },
  { "my staff broke", { "Oh dear, we'll have to find you a new one", "I'm sure it has some life left in it" }, whole = true, chance = 0.5 },
  { "that is a big one", { "Is it now, darling", "My, my" }, whole = true, chance = 0.5 },
  { "big pull", { "Ooh, aren't we ambitious", "I do love a bold move, darling" }, whole = true, chance = 0.5 },
}))

local thick = E.Compile({
  { "i think", "if my heart serves me right" }, { "i believe", "call it a hunch, darling" },
  { "i am", "I am, darling," }, { "i will", "I'll, just for you," }, { "please", "please, darling" },
  { "you are", "you, darling, are" }, { "that is", "that, darling, is" },
})

local openers = { "Well hello there.", "*winks*", "Oh, hello darling.", "Mm, hello.", "There you are." }

-- Flirty keeps the sentence intact and adds the flavor as a lead/tail instead of mid-sentence
-- word swaps, which keeps every line grammatical no matter what gets fed in.
local sentenceStyles = {
  question = { lead = { "Tell me, darling:", "Between us:", "Just curious, sweetheart:" }, chance = 0.3 },
  exclamation = { tail = { "Swoon.", "*wink*", "You're trouble." }, chance = 0.25 },
  suggestive = { lead = { "How about you and I", "Why don't we", "How about we" }, chance = 0.3 },
  imperative = { tail = { "for me, darling?", "if you would, darling" }, chance = 0.25 },
}

-- Tone only: no pet-name word swaps, just the lead/tail/opener flavor. Used both at the end of
-- a full Flirty translation and, layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and level == "heavy" and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "flirty", label = "Flirty", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Flirty rewrites your message with heavy pet names and euphemism as your main voice - check the preview before sending anything serious. Layered on top of a race/class voice, it only adds pet names, leads/tails and the occasional wink.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("flirty"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
