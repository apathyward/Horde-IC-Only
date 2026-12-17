-- Evoker: a class voice (not a race), available to any Horde evoker regardless of race.
-- Draconic, grandiose, speaks of flights and elements broadly, with an occasional
-- first-person-plural "we" (draconic custom). Normal: draconic vocabulary. Thick:
-- more overtly grand, verbose phrasing.
local _, ns = ...
local E = ns.Loom

local normal = E.Compile({
  { "hello there", "The flight greets you" }, { "hello", "The flight greets you" }, { "hi", "Well met" },
  { "greetings", "The flight greets you" }, { "goodbye", "Fly well" }, { "farewell", "Fly well" }, { "bye", "Fly well" },
  { "how are you", { "strong of wing and breath", "steady, as the flights teach", "well, and you", "at ease, draconically speaking", "sound in body and flame" } },
  { "how are you today", { "strong of wing and breath today", "steady today, as the flights teach", "well today, and you", "at ease today, draconically speaking", "sound in body and flame today" } },
  { "how are you doing", { "strong of wing and breath", "steady, as the flights teach", "well, and you", "at ease, draconically speaking", "sound in body and flame" } },
  { "how's it going", { "strong of wing and breath", "steady, as the flights teach", "well, and you", "at ease, draconically speaking", "sound in body and flame" } },
  { "what's up", { "what does the flight require", "speak, what do you ask", "what stirs the sky", "what is your purpose here", "what troubles you" } },
  { "what is up", { "what does the flight require", "speak, what do you ask", "what stirs the sky", "what is your purpose here", "what troubles you" } },
  { "nice to meet you", { "the flight welcomes you", "well met, small one", "a fine new acquaintance, this", "glad our skies crossed", "welcome, friend of the flights" } },
  { "pleased to meet you", { "the flight welcomes you", "well met, small one", "a fine new acquaintance, this", "glad our skies crossed", "welcome, friend of the flights" } },
  { "my name is", { "the flights know me as", "I am called", "my name, among dragons, is", "I go by", "call me" } },
  { "yes", "it is so" }, { "aye", "it is so" }, { "ok", "agreed" }, { "okay", "agreed" },
  { "very well", "agreed" }, { "alright", "agreed" }, { "all right", "agreed" },
  { "sure", "certainly" }, { "indeed", "truly" }, { "no", "it is not so" },
  { "thank you", "the flight thanks you" }, { "thanks", "the flight thanks you" },
  { "sorry", "my apologies, truly" }, { "my apologies", "my apologies, truly" },
  { "good luck", "may your wings stay strong" }, { "see you later", "until our skies cross again" },
  { "wow", "by the flights" }, { "ha", "heh" }, { "ha ha", "heh heh" }, { "heh", "heh" },
  { "friend", "friend of the flights" }, { "friends", "friends of the flights" }, { "enemy", "the unworthy" }, { "enemies", "the unworthy" },
  { "everyone", "all gathered here" }, { "people", "small ones" }, { "home", "the aerie" }, { "house", "the aerie" },
  { "fast", "swift as flight" }, { "quickly", "swift as flight" }, { "run", "take wing" }, { "fight", "unleash the flame" },
  { "kill", "lay low" }, { "angry", "scorched" }, { "mad", "scorched" }, { "happy", "content in flight" },
  { "tired", "wing-worn" }, { "weary", "wing-worn" }, { "gold", "hoarded treasure" }, { "money", "hoarded treasure" },
  { "hurry", "take wing, quickly" }, { "afraid", "wary" }, { "scared", "wary" },
})

local thick = E.Compile({
  { "i am", "we are" }, { "i will", "we shall" }, { "i would", "we would" }, { "i think", "we perceive" },
  { "please", "if it pleases the flight" }, { "going to", "shall" }, { "want to", "wish to" },
})

ns.RegisterVoice({
  key = "evoker", label = "Evoker", raceTokens = {}, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("evoker"))
    if level == "thick" then s = E.Apply(s, thick) end
    s = E.Tidy(s)
    return s
  end,
})
