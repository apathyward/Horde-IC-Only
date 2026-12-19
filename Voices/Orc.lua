-- Orc: blunt and martial. Short sentences, honor and blood. Words are swapped, not tacked on.
-- Normal: gruff vocabulary. Thick: "me" grammar, no helper verbs, Orcish words in place of the plain ones.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", warrior", ", for the Horde" },
  yes = { "Aye", "Lok'tar, aye", "It is so" },
  no = { "No", "Never", "It is not so" },
  ok = { "So be it", "Very well, warrior", "It is done" },
  nice = { "Strong", "Worthy of the Horde", "Zug zug", "That has honor" },
  laugh = { "HAR", "Har har", "*barks a laugh*" },
  careful = { "Guard yourself", "Keep your axe up", "Watch your flank" },
  behind = { "Behind you, warrior" },
  heal = { "Mender, to me", "My blood runs out, mend me", "I bleed, shaman" },
  mana = { "My spirit runs dry", "My power wanes" },
  back = { "I have returned", "Back from the war camp" },
  brb = { "I return shortly", "A moment, the war camp calls" },
  afk = { "I step away from the fire", "Away a moment" },
  wp = { "Fought with honor", "Strength and honor", "Lok'tar ogar", "A worthy fight" },
  yw = { "It was my honor", "Think nothing of it, warrior" },
  idk = { "I know not", "The ancestors have not told me" },
  agree = { "Zug zug", "It is so", "My axe agrees" },
  maybe = { "Perhaps", "If the ancestors will it" },
  ofcourse = { "Of course", "Zug zug" },
  noway = { "Never", "Not while I draw breath" },
  really = { "Truly?", "You speak truth?" },
  wow = { "By the ancestors", "Blood and thunder" },
  damn = { "Blood and thunder", "Gol'kosh", "Dabu... no" },
  ohno = { "By Grommash", "The ancestors frown" },
  stop = { "Hold", "Stay your blade" },
  go = { "Lok'tar! Forward", "Move, warriors", "To the front" },
  attack = { "For the Horde", "Blood and thunder, strike", "Cut them down" },
  run = { "Fall back", "Retreat, warriors", "Regroup" },
  whatever = { "It matters not", "Bah" },
  friend = { "warrior", "blood brother" },
  friends = { "warriors", "brothers and sisters of the Horde" },
  please = { "I ask it of you", "Do this, warrior" },
  wait = { "Hold", "Hold a moment", "Stay your hand" },
  help = { "To me", "I need aid, warriors", "Aid me" },
  ready = { "My axe is ready", "Ready for battle", "Lok'tar, ready" },
  where = { "Where do you stand?", "Where are you, warriors?" },
  follow = { "Follow my axe", "With me, warriors" },
  omw = { "I march", "On my way, warrior" },
  inc = { "Enemies come", "Incoming, raise your weapons" },
  sorry = { "I have erred", "My honor is stained", "Forgive me, warrior" },
  wb = { "You return, good", "Welcome back to the fire" },
  welcome = { "Welcome to the Horde", "Be welcome, warrior" },
  goodluck = { "Strength and honor", "May the ancestors guide your blade" },
  gtg = { "The Horde calls me away", "I must go, Lok'tar" },
  fight = { "To battle", "Blood and thunder" },
  why = { "Why?", "Speak, why?", "For what reason, warrior?" },
  what = { "What?", "What now?", "Speak plainly, what?" },
  howlong = { "How long?", "How long must a warrior wait?" },
  who = { "Who goes there?", "Who is that?", "Name yourself" },
  anyone = { "Anyone there?", "Is any warrior here?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Throm-ka", "Lok'tar", "Throm-ka, warrior", "Strength and honor", "Strength to you, warrior", "Ho, Horde!" }
local greetBye = { "Lok'tar ogar", "Lok'tar", "Strength and honor", "Aka'Magosh", "May your axe stay sharp", "Until battle calls again" }
local greetMorning, greetEvening, greetNight = { "Good sun to you, warrior", "Throm-ka, the sun rises", "Sun rises over Horde" }, { "Throm-ka, the day's fighting is done", "Fires burn. Battles are done" }, { "Rest, warrior. Keep your axe close", "Sleep well, the Horde stands watch", "Ancestors watch over your rest" }
local greetWhatNews = { "speak", "what news", "what is it", "state your business", "speak quickly", "report, warrior", "out with it" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "you warriors", "the lot of you" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Throm-ka" }, { "hello", "Throm-ka" }, { "hi", "Throm-ka" }, { "greetings", "Throm-ka" },
  { "well met", "Throm-ka" }, { "goodbye", "Lok'tar" }, { "farewell", "Lok'tar" }, { "bye", "Lok'tar" },
  { "how are you", { "how fares the war band", "still standing", "strong as ever", "ready for battle", "unbroken" } },
  { "how are you today", { "how fares the war band today", "still standing today", "strong as ever today", "ready for battle today", "unbroken today" } },
  { "how are you doing", { "still standing", "strong as ever", "ready for battle", "unbroken", "how fares the war band" } },
  { "how's it going", { "still standing", "strong as ever", "ready for battle", "unbroken", "how fares the war band" } },
  { "what's up", { "speak", "what news", "what is it", "state your business", "speak quickly" } },
  { "what is up", { "speak", "what news", "what is it", "state your business", "speak quickly" } },
  { "nice to meet you", { "well met, warrior", "Throm-ka, warrior", "good, a new blade", "well met", "stand with us" } },
  { "pleased to meet you", { "well met, warrior", "Throm-ka, warrior", "good, a new blade", "well met", "stand with us" } },
  { "my name is", { "they call me", "I am", "known as", "name is", "they name me" } },
  { "thank you very much", "Aka'magosh" }, { "thank you", "Aka'magosh" }, { "thanks", "Aka'magosh" },
  { "for the horde", "Lok'tar ogar" },
  { "very well", "dabu" }, { "ok", "dabu" }, { "okay", "dabu" }, { "alright", "dabu" }, { "all right", "dabu" },
  { "sure", "dabu" },
  { "ha", "kek" }, { "ha ha", "kek" }, { "hah", "kek" }, { "heh", "kek" },
  { "friend", function()
    local g = ns.PlayerGender()
    return g == "female" and "sister" or g == "neutral" and "sibling" or "brother"
  end },
  { "friends", function()
    local g = ns.PlayerGender()
    return g == "female" and "sisters" or g == "neutral" and "siblings" or "brothers"
  end },
  { "dear friend", function()
    local g = ns.PlayerGender()
    return g == "female" and "sister" or g == "neutral" and "sibling" or "brother"
  end },
  { "please", "" }, { "kindly", "" }, { "just", "" }, { "really", "" }, { "very", "" }, { "quite", "" },
  { "would you mind", "you mind" }, { "would you like", "you want" }, { "could you", "can you" },
  { "would you kindly", "you" }, { "i beg you", "I say" },
  { "i think", "I say" }, { "i believe", "I say" }, { "perhaps", "maybe" },
  { "sorry", "my fault" }, { "my apologies", "my fault" }, { "my apology", "my fault" },
  { "no trouble", "no matter" }, { "no problem", "no matter" },
  { "wonderful", "mighty" }, { "lovely", "mighty" }, { "great", "mighty" }, { "awesome", "mighty" },
  { "amazing", "mighty" }, { "excellent", "mighty" }, { "impressive", "mighty" },
  { "weak", "puny" }, { "small", "puny" }, { "tiny", "puny" }, { "coward", "weakling" },
  { "enemy", "foe" }, { "enemies", "foes" }, { "problem", "trouble" }, { "idea", "plan" },
  { "hurry", "move" }, { "quickly", "swiftly" }, { "wait", "hold" }, { "afraid", "fearful" }, { "scared", "fearful" },
  { "tired", "weary" }, { "angry", "wrathful" }, { "mad", "wrathful" },
  -- understanding and agreement
  { "i understand", "dabu" }, { "understood", "dabu" }, { "got it", "dabu" }, { "i see", "dabu" },
  { "younglings", "whelps" }, { "youngling", "whelp" },
  { "yes sir", "zug zug" }, { "yes ma'am", "zug zug" }, { "work work", "zug zug" },
  { "welcome back", "well met again" }, { "welcome", "well met" }, { "no way", "never" },
  -- people and family
  { "boys", "grunts" }, { "kids", "whelps" }, { "kid", "whelp" }, { "baby", "whelp" }, { "child", "whelp" },
  { "children", "whelps" }, { "mom", "mother" }, { "mum", "mother" }, { "dad", "father" },
  { "everyone", "every warrior" }, { "everybody", "every warrior" }, { "people", "warriors" },
  { "girl", "shaman" }, { "woman", "warrior" }, { "man", "warrior" },
  { "liar", "oathbreaker" }, { "traitor", "oathbreaker" }, { "thief", "sneak" }, { "coward", "weakling" },
  { "boss", "warchief" }, { "leader", "warchief" }, { "teammate", "clanmate" }, { "teammates", "clanmates" },
  -- virtue and vice
  { "brave", "valiant" }, { "lazy", "idle" }, { "respect", "honor" }, { "trust", "honor" },
  { "promise", "oath" }, { "swear", "oath" }, { "boring", "dull" }, { "fun", "glorious" },
  { "funny", "glorious" }, { "happy", "glad" }, { "sad", "grim" }, { "stupid", "foolish" },
  { "best", "mightiest" }, { "strongest", "mightiest" }, { "worst", "weakest" }, { "hard", "grueling" },
  { "easy", "simple" }, { "loud", "booming" }, { "dangerous", "deadly" }, { "danger", "peril" },
  -- everyday things
  { "food", "meat" }, { "eat", "feast" }, { "sleep", "rest" }, { "work", "toil" }, { "job", "duty" },
  { "money", "coin" }, { "ale", "grog" }, { "beer", "grog" }, { "rich", "wealthy" }, { "home", "hearth" },
  { "house", "hut" }, { "stop", "halt" }, { "leave", "depart" }, { "run away", "flee" }, { "escape", "flee" },
  { "destroy", "smash" }, { "defeat", "crush" }, { "win", "triumph" }, { "winning", "triumphing" },
  { "died", "fell" }, { "dead", "slain" }, { "die", "fall in battle" },
  { "together", "as one clan" }, { "again", "once more" },
  -- war and camp
  { "team", "war band" }, { "army", "horde" }, { "meeting", "war council" }, { "plan", "battle plan" },
  { "strategy", "battle plan" }, { "village", "camp" }, { "town", "camp" }, { "city", "stronghold" },
  { "castle", "fortress" }, { "road", "trail" }, { "weapon", "blade" }, { "gift", "tribute" },
  { "reward", "spoils" }, { "loot", "spoils" }, { "steal", "plunder" }, { "protect", "guard" },
  { "help", "aid" }, { "rescue", "save" }, { "hurt", "wounded" }, { "injured", "wounded" },
  { "drunk", "sloshed" }, { "yell", "roar" }, { "shout", "roar" }, { "talk", "speak" },
  { "begin", "start" }, { "come on", "move" },
  { "stranger", "outsider" }, { "tribe", "clan" }, { "ready", "ready" }, { "mistake", "error" },
  { "careless", "reckless" }, { "clever", "cunning" }, { "quiet", "silent" }, { "journey", "march" },
  { "message", "word" }, { "secret", "hidden truth" }, { "interesting", "worth another look" },
  { "spy", "hidden watcher" },
  { "alliance", "Alliance" }, { "honest", "true" }, { "peaceful", "quiet" }, { "peace", "quiet" },
  { "i don't know", "I do not know" }, { "i do not know", "who can say" },
  { "a lot of", "much" }, { "the", "", chance = 0.35 }, { "a", "", chance = 0.25 },
  { "yes", { "yes", "zug zug" } }, { "aye", { "aye", "zug zug" } },
}))

local thick = E.Compile({
  { "i am", "me" }, { "i will", "me" }, { "i have", "me have" }, { "i would", "me" }, { "i", "me" },
  { "my", "me" }, { "you are", "you" }, { "we are", "we" }, { "they are", "they" }, { "it is", "it" },
  { "he is", "he" }, { "she is", "she" }, { "do not", "no" }, { "does not", "no" }, { "did not", "no" },
  { "is not", "no" }, { "are not", "no" }, { "cannot", "no can" }, { "will not", "no" },
  { "going to", "go to" }, { "want to", "want" }, { "have to", "must" }, { "should", "must" },
  { "we", "us" }, { "our", "us" },
  { "and", "an'", chance = 0.7 }, { "and", "." }, { "the", "" }, { "a", "" }, { "an", "" }, { "some", "" },
  { "human", "pinkskin" }, { "humans", "pinkskins" }, { "food", "meat" }, { "gold", "coin" },
  { "ale", "grog" }, { "drink", "grog" }, { "kill", "smash" }, { "attack", "smash" }, { "defeat", "crush" },
  { "win", "lok'tar" }, { "won", "lok'tar" }, { "victory", "lok'tar" }, { "winning", "lok'tar" },
  { "fool", "peon" }, { "idiot", "peon" }, { "stupid", "peon" }, { "strong", "mighty" },
  { "run", "kagh" }, { "friend", "clanmate" }, { "brother", "clanmate" }, { "brothers", "clanmates" },
  { "sister", "clanmate" }, { "sisters", "clanmates" }, { "sibling", "clanmate" }, { "siblings", "clanmates" },
  { "good luck", "good fortune" }, { "good", "strong" }, { "bad", "weak" }, { "big", "mighty" }, { "very", "" },
  { "dabu", "dabu" }, { "kek", "kek" },
  { "hero", "champion of the Horde" }, { "scout", "tracker" },
})

local function terse(s, chance)
  -- Clipped command speech: "Me need help" -> "Need help." Only strips a leading subject before a verb.
  local lead, rest = s:match("^(%a+)%s+(%a.*)$")
  if not lead then return s end
  local ll = lead:lower()
  if (ll == "me" or ll == "you" or ll == "we") and math.random() < chance then
    return rest:sub(1, 1):upper() .. rest:sub(2)
  end
  return s
end

local openers = { "Tch.", "Hmph.", "Bah." }

-- Blunt and martial: questions get demanded answers, exclamations get a war cry, suggestions
-- become a call to arms. Imperative lines lean on the existing terse() stripping instead.
local sentenceStyles = {
  question = { lead = { "Speak plainly:", "Tell me:", "Answer true:" }, chance = 0.25 },
  exclamation = { tail = { "Lok'tar ogar!", "For the Horde!" }, chance = 0.2 },
  suggestive = { lead = { "I say we", "The war band should", "To battle:" }, chance = 0.25 },
}

ns.RegisterVoice({
  key = "orc", label = "Orc", kind = "race", raceTokens = { "Orc" }, faction = "Horde", levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    -- Nicknames run first so race-name words aren't shadowed by Orc's own single-word swaps
    -- below (e.g. "human" -> "pinkskin").
    s = E.Apply(s, E.Nicknames("orc"))
    s = E.Apply(s, normal)
    if level == "heavy" then
      s = E.Apply(s, thick)
      s = s:gsub(",", ".")
      if ctx.extras then
        if kind == "imperative" then
          s = terse(s, 0.4)
        else
          s = terse(s, 0.18)
        end
      end
    end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "heavy" and math.random() < 0.12 and not s:find("^Throm") then
      s = E.Pick(openers) .. " " .. s
    end
    return s
  end,
})
