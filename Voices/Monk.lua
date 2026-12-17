-- Monk: a class voice (not a race), available to any Horde monk regardless of race.
-- Calm, balance-and-chi themed, proverb-leaning speech. Normal: zen vocabulary.
-- Thick: adds a short proverb to the end of a sentence now and then.
local _, ns = ...
local E = ns.Loom

local normal = E.Compile({
  { "hello there", "Peace and balance to you" }, { "hello", "Peace and balance to you" }, { "hi", "Well met" },
  { "greetings", "Peace and balance to you" }, { "goodbye", "Walk in balance" }, { "farewell", "Walk in balance" },
  { "bye", "Walk in balance" },
  { "how are you", { "balanced, like still water", "calm, thank you", "centered, and you", "at peace with my chi", "well, as the breath flows" } },
  { "how are you today", { "balanced today, like still water", "calm today, thank you", "centered today, and you", "at peace with my chi today", "well today, as the breath flows" } },
  { "how are you doing", { "balanced, like still water", "calm, thank you", "centered, and you", "at peace with my chi", "well, as the breath flows" } },
  { "how's it going", { "balanced, like still water", "calm, thank you", "centered, and you", "at peace with my chi", "well, as the breath flows" } },
  { "what's up", { "what disturbs your calm", "what do you seek", "speak, and breathe", "what troubles your chi", "what is on your mind" } },
  { "what is up", { "what disturbs your calm", "what do you seek", "speak, and breathe", "what troubles your chi", "what is on your mind" } },
  { "nice to meet you", { "balance favors this meeting", "well met, in peace", "glad our paths crossed", "welcome, breathe easy", "a fine new balance, this" } },
  { "pleased to meet you", { "balance favors this meeting", "well met, in peace", "glad our paths crossed", "welcome, breathe easy", "a fine new balance, this" } },
  { "my name is", { "I am known as", "they call me", "my name, in calm, is", "I go by", "call me" } },
  { "yes", "yes, truly" }, { "aye", "yes, truly" }, { "ok", "it is settled" }, { "okay", "it is settled" },
  { "very well", "it is settled" }, { "alright", "it is settled" }, { "all right", "it is settled" },
  { "sure", "gladly" }, { "indeed", "truly" }, { "no", "that would unbalance things" },
  { "thank you", "my gratitude, truly" }, { "thanks", "my gratitude, truly" },
  { "sorry", "I was out of balance, forgive me" }, { "my apologies", "I was out of balance, forgive me" },
  { "good luck", "may your chi stay steady" }, { "see you later", "until our paths balance again" },
  { "wow", "how interesting" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "fellow traveler" }, { "friends", "fellow travelers" }, { "enemy", "the unbalanced one" }, { "enemies", "the unbalanced ones" },
  { "everyone", "all gathered here" }, { "people", "travelers" }, { "home", "the monastery" }, { "house", "the monastery" },
  { "fast", "swift as breath" }, { "quickly", "swift as breath" }, { "run", "move with the wind" },
  { "fight", "restore balance" }, { "kill", "still" }, { "angry", "clouded" }, { "mad", "clouded" },
  { "happy", "at ease" }, { "tired", "breath-worn" }, { "weary", "breath-worn" },
  { "gold", "offerings" }, { "money", "offerings" }, { "hurry", "swiftly, but calmly" },
  { "afraid", "unsettled" }, { "scared", "unsettled" },
})

local thick = E.Compile({
  { "i am", "I am, as the breath teaches," }, { "i will", "I shall" }, { "i think", "my heart tells me" },
  { "please", "if balance allows" }, { "going to", "shall" }, { "want to", "wish to" },
})

local proverbs = {
  "The still pond reflects clearest.",
  "Patience is the sharpest blade.",
  "Even the mightiest storm passes.",
}

ns.RegisterVoice({
  key = "monk", label = "Monk", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("monk"))
    if level == "thick" then s = E.Apply(s, thick) end
    s = E.Tidy(s)
    if ctx.extras and level == "thick" and math.random() < 0.12 then
      s = s .. " " .. E.Pick(proverbs)
    end
    return s
  end,
})
