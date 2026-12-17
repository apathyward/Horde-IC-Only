-- Hype Teammate: a personality voice, selectable instead of a race/class/form on any channel.
-- Relentlessly positive and encouraging, like the best cheerleader in the raid. Normal: upbeat.
-- Thick: full hype-squad energy, more exclamation and rallying cries.
local _, ns = ...
local E = ns.Loom

-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "hey team", "hey hey", "hey everyone", "LET'S GO, hello" }
local greetBye = { "you've got this, bye", "stay awesome, bye", "later, champ" }
local greetMorning, greetEvening, greetNight = { "GOOD MORNING TEAM", "rise and grind" }, { "good evening, let's finish strong" }, { "good night, champ, rest up", "sleep hard, win harder" }
local greetWhatNews = { "ready to go, team", "what's the plan, let's do this", "just hyped for whatever's next", "locked in, what do we need", "let's make it happen" }
local normal = E.Compile({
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
  { "thank you", "thank YOU, team" }, { "thanks", "appreciate you" },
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
})

local thick = E.Compile({
  { "i am", "I am, totally," }, { "i will", "I'll, no doubt," }, { "good", "amazing" }, { "nice", "awesome" },
  { "that is", "that's, seriously," },
})

local openers = { "Hey team!", "Alright, let's do this.", "Woo!" }

local sentenceStyles = {
  question = { lead = { "Quick question, team:", "Hey, real talk:" }, chance = 0.25 },
  exclamation = { tail = { "Let's go!!", "We've got this!" }, chance = 0.25 },
  suggestive = { lead = { "Team, how about we", "Let's all" }, chance = 0.3 },
  imperative = { tail = { "Let's gooo!", "You've got this!" }, chance = 0.25 },
}

-- Tone only: no word swaps, just the punctuation shift (thick forces a period into an
-- exclamation) plus lead/tail/opener flavor. Used both at the end of a full Hype translation
-- and, layered on top of another voice, on its already-translated text.
local function applyTone(s, kind, level, ctx)
  if level == "thick" then s = s:gsub("%.$", "!") end
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
  if ctx.extras and math.random() < 0.15 then
    s = E.Pick(openers) .. " " .. s
  end
  return s
end

ns.RegisterVoice({
  key = "hype", label = "Hype Teammate", kind = "personality", raceTokens = {}, levels = { "normal", "thick" },
  disclaimer = "Hype Teammate rewrites your message with relentless cheerleader energy as your main voice - check the preview before anything serious goes out. Layered on top of a race/class voice, it only adds hype leads/tails and exclamation points.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("hype"))
    if level == "thick" then s = E.Apply(s, thick) end
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
