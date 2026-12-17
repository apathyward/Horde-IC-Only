-- Sarcastic: a personality voice, selectable instead of a race/class/form on any channel.
-- Dry, deadpan wit; says the opposite of what it means and lets the tone carry it. Normal: a
-- little dry. Thick: full deadpan, almost everything gets an eye-roll tail.
local _, ns = ...
local E = ns.Loom

local normal = E.Compile({
  { "hello there", "oh, hi, thrilled" }, { "hello", "oh, hi, thrilled" }, { "hi", "hey, wow" },
  { "greetings", "oh look, people" }, { "goodbye", "finally, bye" }, { "farewell", "can't wait, bye" },
  { "bye", "bye, try to contain your excitement" },
  { "how are you", { "oh, just living the dream", "fantastic, obviously", "never better, can't you tell", "thriving, clearly", "living my best life, sure" } },
  { "how are you today", { "oh, just living the dream today", "fantastic today, obviously", "never better today, can't you tell", "thriving today, clearly", "living my best life today, sure" } },
  { "how are you doing", { "oh, just living the dream", "fantastic, obviously", "never better, can't you tell", "thriving, clearly", "living my best life, sure" } },
  { "how's it going", { "oh, just living the dream", "fantastic, obviously", "never better, can't you tell", "thriving, clearly", "living my best life, sure" } },
  { "what's up", { "oh you know, the usual nothing", "not much, shocking, I know", "just standing here, riveting", "nothing, as always", "oh, the usual excitement" } },
  { "what is up", { "oh you know, the usual nothing", "not much, shocking, I know", "just standing here, riveting", "nothing, as always", "oh, the usual excitement" } },
  { "nice to meet you", { "oh, the honor is all mine", "wow, lucky me", "can't believe my luck", "thrilled, truly", "what a special moment" } },
  { "pleased to meet you", { "oh, the honor is all mine", "wow, lucky me", "can't believe my luck", "thrilled, truly", "what a special moment" } },
  { "my name is", { "shockingly, it's", "try to remember, it's", "it's, don't wear it out", "brace yourself, it's", "it's, groundbreaking, I know" } },
  { "yes", "obviously, yes" }, { "aye", "obviously, yes" }, { "ok", "sure, why not" }, { "okay", "sure, why not" },
  { "very well", "sure, why not" }, { "alright", "sure, why not" }, { "all right", "sure, why not" },
  { "sure", "oh, absolutely" }, { "indeed", "shockingly, yes" }, { "no", "no, groundbreaking answer, I know" },
  { "thank you", "wow, thanks, really" }, { "thanks", "thanks, truly moved" },
  { "sorry", "oh, so sorry, truly devastated" }, { "my apologies", "oh, so sorry, truly devastated" },
  { "good luck", "good luck, you'll need it" }, { "see you later", "oh, can't wait" },
  { "wow", "wow, riveting" }, { "ha", "hilarious" }, { "ha ha", "hilarious" }, { "heh", "hilarious" },
  { "friend", "so-called friend" }, { "friends", "so-called friends" }, { "enemy", "my favorite person" },
  { "enemies", "my favorite people" }, { "everyone", "everyone, apparently" }, { "people", "people, apparently" },
  { "home", "my fortress of solitude" }, { "house", "my fortress of solitude" },
  { "fast", "blazing, sure" }, { "quickly", "blazing, sure" }, { "run", "sprint, allegedly" },
  { "fight", "scuffle, how exciting" }, { "kill", "deal with, shocking, I know" }, { "angry", "furious, obviously" },
  { "mad", "furious, obviously" }, { "happy", "thrilled, clearly" },
  { "tired", "exhausted, shocking" }, { "weary", "exhausted, shocking" },
  { "gold", "a fortune, sure" }, { "money", "a fortune, sure" }, { "hurry", "sure, let's rush, totally" },
  { "afraid", "terrified, obviously" }, { "scared", "terrified, obviously" },
})

local thick = E.Compile({
  { "i am", "I am, shockingly," }, { "i will", "I'll, sure," }, { "that is", "that is, groundbreaking," },
  { "great", "thrilling" }, { "good", "riveting" },
})

local openers = { "Oh, great.", "Wow.", "Thrilling." }

local sentenceStyles = {
  question = { tail = { "obviously.", "shocking question, really." }, chance = 0.3 },
  exclamation = { tail = { "riveting.", "be still my heart." }, chance = 0.3 },
  suggestive = { lead = { "Oh, brilliant idea, let's", "Sure, why not, let's" }, chance = 0.3 },
  imperative = { tail = { "if you insist.", "wow, bold request." }, chance = 0.25 },
}

ns.RegisterVoice({
  key = "sarcastic", label = "Sarcastic", kind = "personality", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("sarcastic"))
    if level == "thick" then s = E.Apply(s, thick) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" and math.random() < 0.15 then
      s = E.Pick(openers) .. " " .. s
    end
    return s
  end,
})
