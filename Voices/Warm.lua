-- Warm: a personality voice, selectable instead of a race/class/form on any channel.
-- Kind, patient and encouraging. Orders turn into requests, insults into gentle teasing, and
-- there is always a word of reassurance to spare. Normal: softened phrasing and a kind tail now
-- and then. Thick: every request gets its "please", every success gets praise, and "dear heart"
-- creeps into the address.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", friend", ", take your time" },
  yes = { "Of course, gladly", "Yes, happily", "Yes, of course", "Gladly" },
  no = { "I'm afraid not, I'm sorry", "Not this time, but soon", "No, but thank you for asking" },
  ok = { "Of course", "That sounds lovely", "Whatever you need", "All right, happily" },
  nice = { "Oh, how lovely", "That's wonderful", "I'm so glad", "That warms my heart" },
  laugh = { "*laughs warmly*", "Oh, you do make me smile", "Ha, that's lovely", "*chuckles fondly*" },
  careful = { "Please be careful", "Take care of yourself", "Mind yourself, please" },
  behind = { "Behind you, careful now" },
  heal = { "Could I trouble you for a heal, when you have a moment?", "A little healing, please, if you can spare it", "I'm hurt, but no rush" },
  mana = { "I need a moment for mana, thank you for your patience", "Out of mana, sorry, one moment" },
  back = { "I'm back, did you miss me?", "Back now, thank you for waiting" },
  brb = { "Back in a moment, take care of each other", "One moment, I won't be long", "Be right back, don't go anywhere" },
  afk = { "Stepping away a moment, be well", "Away briefly, back soon" },
  wp = { "Beautifully done", "I'm so proud of you", "You were wonderful", "Well done, truly" },
  yw = { "Any time at all", "It was my pleasure", "Of course, always" },
  idk = { "I'm not certain, I'm sorry", "I wish I knew", "I'm not sure, but we'll find out together" },
  agree = { "I feel the same", "Yes, exactly", "I agree wholeheartedly" },
  maybe = { "Perhaps, we'll see", "Maybe so", "It might be" },
  ofcourse = { "Of course", "Naturally, gladly", "Yes, absolutely" },
  noway = { "Oh, I don't think so", "Surely not" },
  really = { "Oh, truly?", "Is that so?", "Really? How wonderful" },
  wow = { "Oh my", "Goodness", "Oh, how wonderful", "My word" },
  damn = { "Oh dear", "Oh, bother", "Well, that's a shame" },
  ohno = { "Oh no, are you all right?", "Oh dear", "Oh no, I'm sorry" },
  stop = { "Please, wait a moment", "Hold on, please", "Easy now" },
  go = { "Let's go together", "Onward, whenever you're ready", "Come along, dears" },
  attack = { "Let's take care of this together", "Go on, I'm right behind you", "Together now" },
  run = { "Run, stay safe", "Get clear, please", "Go, I'll cover you" },
  whatever = { "Whatever makes you happy", "As you like, friend" },
  friend = { "friend", "dear" },
  friends = { "friends", "everyone", "all of you dears" },
  please = { "Please", "If you would be so kind", "Please, if you can" },
  wait = { "Take your time, no rush", "Of course, I'll wait", "Whenever you're ready" },
  help = { "Could someone lend a hand, please?", "A little help, if you can spare it", "I could use a hand" },
  ready = { "Ready whenever you are", "Ready, let's do this together", "I'm ready, friends" },
  where = { "Where did you get to, dear?", "Are you all right? Where are you?" },
  follow = { "Follow me, I've got you", "This way, stay close", "Come with me" },
  omw = { "On my way, hold on", "Coming, I'll be right there", "Almost there" },
  inc = { "Incoming, stay together", "Here they come, stay safe", "Careful, they're coming" },
  sorry = { "I'm so sorry, truly", "Forgive me, I didn't mean to", "Oh, I'm sorry" },
  wb = { "Welcome back, we missed you", "There you are, welcome back" },
  welcome = { "Welcome, make yourself at home", "Welcome, friend", "So glad you're here" },
  thanks = { "Thank you so much", "That's so kind, thank you", "Thank you, truly" },
  goodluck = { "Good luck, you've got this", "Take care out there", "Luck be with you, friend" },
  gtg = { "I have to go, take care of yourselves", "Off I go, be well", "I must go, but it was lovely" },
  fight = { "Let's do this, together", "To battle, carefully", "Stay together, we've got this" },
  why = { "Why's that, dear?", "Oh? Why?", "May I ask why?" },
  what = { "What is it, dear?", "What happened? Are you all right?", "Yes, friend?" },
  howlong = { "How long, do you think?", "No rush, but how long?" },
  who = { "Who's that, friend?", "Oh, who might that be?" },
  anyone = { "Is anyone there, friends?", "Hello? Anyone about?" },
}

local normal = E.Compile(E.Everyday(everyday, {
  { "hello there", { "hello there", "oh hello", "lovely to see you", "hello there", "well hello" } },
  { "hello", { "hello there", "oh hello", "lovely to see you", "hello there", "well hello" } },
  { "hi", { "hello there", "oh hello", "lovely to see you", "hello there", "well hello" } },
  { "hey", { "hello there", "oh hello", "lovely to see you", "hello there", "well hello" } },
  { "greetings", { "hello there", "oh hello", "lovely to see you", "hello there", "well hello" } },
  { "good morning", "good morning, sunshine" }, { "good day", "good morning, sunshine" },
  { "good evening", "good evening" }, { "good afternoon", "good evening" }, { "good night", "sleep well" },
  { "what news", "What's on your mind?" }, { "how fare you", "How are you?" },
  { "goodbye", { "take care, friend", "goodbye, be well", "safe travels, dear", "until next time, take care", "go gently" } },
  { "bye", { "take care, friend", "goodbye, be well", "safe travels, dear", "until next time, take care", "go gently" } },
  { "farewell", { "take care, friend", "goodbye, be well", "safe travels, dear", "until next time, take care", "go gently" } },
  { "how are you", { "how are you, dear", "I'm well, thank you for asking. And you", "I'm lovely, and you", "all the better for seeing you", "well, and yourself" } },
  { "how are you today", { "how are you today, dear", "I'm well, thank you for asking. And you", "I'm lovely, and you", "all the better for seeing you", "well, and yourself" } },
  { "how are you doing", { "how are you, dear", "I'm well, thank you for asking. And you", "I'm lovely, and you", "all the better for seeing you", "well, and yourself" } },
  { "how's it going", { "how are you, dear", "I'm well, thank you for asking. And you", "I'm lovely, and you", "all the better for seeing you", "well, and yourself" } },
  { "what's up", { "how are you, dear", "what's on your mind", "everything all right", "how can I help", "what can I do for you" } },
  { "nice to meet you", { "so lovely to meet you", "a pleasure, truly", "wonderful to meet you", "I'm so glad to meet you", "welcome, friend" } },
  { "pleased to meet you", { "so lovely to meet you", "a pleasure, truly", "wonderful to meet you", "I'm so glad to meet you", "welcome, friend" } },
  { "my name is", { "I'm", "please, call me", "my name is", "you can call me", "I go by" } },
  -- orders become requests
  { "give me", "could I have" }, { "you need to", "you might want to" }, { "you have to", "it might help to" }, { "you should", "you might" }, { "you must", "please" },
  { "shut up", "hush now, dear" }, { "be quiet", "hush now, dear" }, { "go away", "could you give me a moment" }, { "leave me alone", "I need a little space, sorry" },
  { "hurry up", "whenever you're ready, no rush" }, { "come on", "come along" }, { "do it", "if you could" },
  -- these "now" phrases are about time, not a command, so they're spared the softening below
  { "right now", "right now" }, { "for now", "for now" }, { "just now", "just now" }, { "by now", "by now" },
  { "now", "when you can", chance = 0.4 },
  -- sharp words soften
  { "stupid", "a bit silly" }, { "idiot", "silly goose" }, { "moron", "silly goose" }, { "noob", "newcomer" }, { "fool", "dear" }, { "loser", "friend" },
  { "hate", "don't love" }, { "hated", "didn't love" }, { "ugly", "unusual" }, { "terrible", "rough" }, { "horrible", "rough" }, { "awful", "rough" }, { "worst", "hardest" },
  { "bad", "not great, but we'll manage" }, { "sucks", "is hard, I know" }, { "fail", "stumble" }, { "failed", "stumbled" }, { "wipe", "setback" }, { "wiped", "had a setback" },
  { "angry", "upset" }, { "mad", "upset" }, { "furious", "quite upset" }, { "annoying", "a little trying" }, { "annoyed", "a little worn" },
  { "crazy", "quite something" }, { "insane", "quite something" },
  { "die", "fall" }, { "died", "fell" }, { "dead", "down" }, { "kill", "take care of" }, { "killed", "took care of" }, { "destroy", "see off" },
  { "scared", "nervous" }, { "afraid", "nervous" }, { "lonely", "in need of company" }, { "tired", "a little weary" }, { "sad", "a little low" },
  -- address
  { "man", "friend" }, { "dude", "friend" }, { "bro", "friend" }, { "guys", "everyone" }, { "guy", "fellow" }, { "kid", "little one" }, { "kids", "little ones" },
  { "everyone", "everyone" }, { "everybody", "everyone" }, { "stranger", "new friend" }, { "strangers", "new friends" },
  -- gratitude grows
  { "thanks", "thank you so much" }, { "thank you", "thank you so much" }, { "sorry", "I'm so sorry" }, { "no problem", "any time at all" }, { "you're welcome", "it was my pleasure" },
  { "good", "lovely", chance = 0.4 }, { "nice", "lovely" }, { "cool", "wonderful" }, { "great", "wonderful" }, { "ok", "all right" }, { "okay", "all right" },
}))

local thick = E.Compile({
  { "friend", "dear heart" }, { "friends", "dear hearts" }, { "dear", "dear heart" }, { "everyone", "everyone, dears" },
  { "can you", "could you, please," }, { "will you", "would you, please," }, { "could you", "could you, please," }, { "would you", "would you, please," },
  { "i want", "I would love" }, { "i need", "I would be grateful for" }, { "we need", "we could really use" },
  { "well done", "beautifully done, I'm so proud" }, { "good job", "beautifully done, I'm so proud" }, { "nice work", "beautifully done, I'm so proud" },
  { "don't worry", "don't you worry, I'm here" }, { "it's fine", "it's quite all right" }, { "it is fine", "it's quite all right" },
  { "i think", "I rather feel" }, { "i believe", "I do believe" }, { "maybe", "perhaps, if you'd like" },
})

local openers = { "Oh,", "Ah,", "Well now,", "There now.", "Dear one." }

local sentenceStyles = {
  question = { lead = { "If you don't mind me asking,", "Forgive me, but" }, chance = 0.25 },
  exclamation = { tail = { "I'm so glad!", "Isn't that wonderful!", "Oh, bless you!" }, chance = 0.3 },
  suggestive = { lead = { "How about we", "Perhaps, if everyone's happy, we" }, chance = 0.3 },
  imperative = { lead = { "Would you mind," }, tail = { "whenever you're ready.", "if it's no trouble.", "take your time." }, chance = 0.3 },
}

local reassurance = { "You've got this.", "I'm right here.", "Take your time.", "We'll manage together.", "No rush at all.", "I believe in you." }

-- Tone only: a gentle lead or tail, an opener now and then, and in thick a word of reassurance.
-- Used at the end of a full Warm translation and, layered on another voice, on its output.
local function applyTone(s, kind, level, ctx)
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.15 then
    if not s:find("^I%f[%A]") then s = s:gsub("^%u", string.lower) end
    s = E.Pick(openers) .. " " .. s
  end
  if ctx.extras and level == "heavy" and kind ~= "question" and math.random() < 0.2 then
    s = s:gsub("%s*$", "")
    if not s:find("[%.!%?]$") then s = s .. "." end
    s = s .. " " .. E.Pick(reassurance)
  end
  return s
end

ns.RegisterVoice({
  key = "warm", label = "Warm", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Warm rewrites your message to be gentle and encouraging as your main voice - orders become requests and sharp words soften, so check the preview if you need to be blunt. Layered on top of a race/class voice, it only adds kind leads/tails and the occasional reassurance.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, normal)
    s = E.Apply(s, E.Nicknames("warm"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
