-- Darkspear Troll: Caribbean cadence. th -> t/d, "be" for is/am/are, dropped g, loa and juju in place of plain words.
-- Normal: the sound shifts. Thick: adds the grammar and the Darkspear vocabulary.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", mon", ", ya hear" },
  yes = { "Ya mon", "Yeah mon", "Dat be so, mon" },
  no = { "Nah mon", "No mon", "Not dis time" },
  ok = { "Alright mon", "Irie", "Ya, dat be fine" },
  nice = { "Irie", "Wicked, mon", "Dat be sweet", "Da loa smile on dat" },
  laugh = { "Heh heh heh", "Ha, mon", "*cackles*" },
  careful = { "Watch yaself mon", "Careful mon", "Eyes open, mon" },
  behind = { "Behind ya, mon" },
  heal = { "Heal me up, mon", "Me need some juju", "Patch me up, mon" },
  mana = { "Me juju be low", "Need me mana, mon" },
  back = { "Me back, mon", "Back now, mon" },
  brb = { "Back in a bit, mon", "Hold tight, mon" },
  afk = { "Steppin' out, mon", "Gone a minute, mon" },
  wp = { "Good work mon", "Da loa be pleased", "Well done, mon", "Ya did good, mon" },
  yw = { "No problem mon", "Irie, mon", "Any time, mon" },
  idk = { "Me don' know, mon", "Ask da loa, not me" },
  agree = { "Ya mon", "Same here, mon", "Dat be true" },
  maybe = { "Maybe, mon", "Could be, mon" },
  ofcourse = { "Of course, mon", "Ya mon, sure" },
  noway = { "No way mon", "Nah, never mon" },
  really = { "For real, mon?", "Ya serious, mon?" },
  wow = { "Whoa mon", "Ya mon, look at dat" },
  damn = { "Bah, mon", "Juju gone bad" },
  ohno = { "Oh no mon", "Bad juju, dis" },
  stop = { "Stop dere mon", "Hold up, mon" },
  go = { "Let's go mon", "Come on mon", "Move it, mon" },
  attack = { "Get 'em mon", "Stab 'em, mon", "Taz'dingo" },
  run = { "Run mon", "Get outta here mon" },
  whatever = { "Whateva mon", "Don' matter, mon" },
  friend = { "mon", "bruddah", "sistah" },
  friends = { "everybody", "all ya mons" },
  please = { "Please mon", "Do it for me, mon" },
  wait = { "Hold on mon", "Wait up, mon", "One sec, mon" },
  help = { "Help me mon", "Need a hand, mon" },
  ready = { "Ready mon", "Me ready, mon", "Let's do dis, mon" },
  where = { "Where ya at, mon?", "Where everybody at?" },
  follow = { "Follow me mon", "Dis way, mon" },
  omw = { "On me way, mon", "Comin', mon" },
  inc = { "Incomin' mon", "Dey comin', mon" },
  sorry = { "Sorry mon", "Me bad, mon" },
  wb = { "Welcome back mon", "Ya back, mon" },
  welcome = { "Welcome mon" },
  goodluck = { "Good luck mon", "Da loa be wit' ya" },
  gtg = { "Gotta go mon", "Me gotta run, mon" },
  fight = { "Let's fight, mon", "Taz'dingo" },
  why = { "Why, mon?", "Why dat, mon?", "What for, mon?" },
  what = { "Wha', mon?", "Wha' happen?", "Wha' now?" },
  howlong = { "How long, mon?", "How much longer we waitin', mon?" },
  who = { "Who dat?", "Who ya be, mon?" },
  anyone = { "Anybody dere?", "Anyone out dere, mon?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Hey mon", "Ey mon", "Wha' gwan, mon", "Greetin's, mon", "Irie, mon", "Dere ya are, mon", "Good ta see ya, mon" }
local greetBye = { "Later, mon", "Stay irie, mon", "Walk wit' da loa, mon", "Catch ya later, mon", "Da jungle calls, mon" }
local greetMorning, greetEvening, greetNight = { "Good mornin', mon", "Sun be up, mon", "Rise an' shine, mon" }, { "Good evenin', mon", "Evenin', mon", "Evenin' done come quick, mon" }, { "Night, mon", "Sleep easy, mon, da loa be watchin'" }
local greetWhatNews = { "wha' happenin'", "wha's de word", "wha's good, mon", "wha' ya need", "wha's goin' on", "wha' ya got for me, mon" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all ya", "all o' ya", "ya all" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "thank you", "tank ya" }, { "thanks", "tanks" }, { "the", "da" }, { "that", "dat" }, { "this", "dis" },
  { "they", "dey" }, { "them", "dem" }, { "those", "dem" }, { "these", "dese" }, { "their", "dey" },
  { "there", "dere" }, { "then", "den" }, { "than", "dan" }, { "with", "wit'" }, { "without", "witout" },
  { "you're", "ya be" }, { "you are", "ya be" }, { "it's", "it be" }, { "that's", "dat be" },
  { "what's", "what be" }, { "yourself", "yaself" }, { "myself", "meself" },
  { "you", "ya" }, { "your", "ya" }, { "nothing", "nuttin'" }, { "something", "somethin'" },
  { "anything", "anyting" }, { "everything", "everyting" }, { "someone", "somebody" },
  { "going to", "gonna" }, { "going to the", "goin' to da" }, { "i'm going to", "I be goin' to" }, { "want to", "wanna" }, { "got to", "gotta" }, { "have to", "gotta" },
  { "out of", "outta" }, { "kind of", "kinda" }, { "really", "real" }, { "hello", { "hey", "ey" } },
  { "hi", { "hey", "ey" } }, { "isn't", "ain't" }, { "aren't", "ain't" }, { "doesn't", "don't" },
  -- address words are swapped, not appended
  { "friend", "mon" }, { "friends", "mon" }, { "dear friend", "mon" }, { "my good fellow", "mon" },
  { "man", "mon" }, { "dude", "mon" }, { "bro", "mon" }, { "brother", "mon" },
  { "good luck", "good juju" }, { "luck", "juju" }, { "lucky", "juju-blessed" },
  { "no problem", "no worry" }, { "no trouble", "no worry" }, { "problem", "trouble" },
  { "very well", "irie" }, { "ok", "irie" }, { "okay", "irie" }, { "alright", "irie" }, { "all right", "irie" },
  { "very", "real" }, { "crazy", "mad" }, { "ha", "hah" }, { "ha ha", "hah hah" },
  { "i am", "I be", chance = 0.6 }, { "i'm", "I be", chance = 0.6 },
  -- family and people
  { "mom", "mama" }, { "mother", "mama" }, { "dad", "papa" }, { "father", "papa" }, { "sister", "sistah" },
  { "kid", "lil' one" }, { "kids", "lil' ones" }, { "baby", "lil' one" }, { "child", "lil' one" },
  { "children", "lil' ones" }, { "girl", "sistah" }, { "boy", "young bruddah" }, { "woman", "lady" },
  { "everyone", "everybody" }, { "healer", "witch doctor" }, { "mender", "witch doctor" },
  -- sayings
  { "be careful", "watch ya back" }, { "take care", "watch ya back" }, { "careful", "watchful" },
  { "calm down", "cool ya head" }, { "relax", "take it easy" }, { "come on", "come now" },
  { "right now", "dis minute" }, { "never", "nevah" }, { "ever", "evah" }, { "over", "ovah" },
  { "water", "wata" }, { "after", "afta" }, { "other", "odda" }, { "better", "bettah" },
  { "mother", "mama" }, { "father", "papa" }, { "together", "togedda" }, { "whatever", "whatevah" },
  { "i don't know", "me don't know" },   { "i do not know", "me don't know" }, { "younglings", "lil' ones" }, { "youngling", "lil' one" },
  { "don't know anything", "don't know nuttin'" }, { "do not know anything", "don't know nuttin'" },
  { "can't do anything", "can't do nuttin'" }, { "didn't see anything", "didn't see nuttin'" },
  { "won't do anything", "won't do nuttin'" }, { "isn't anything", "ain't nuttin'" },
  { "hasn't", "ain't" }, { "haven't", "ain't" },
  -- things
  { "food", "grub" }, { "eat", "feast" }, { "music", "drums" }, { "sleep", "rest" }, { "party", "feast" },
  { "island", "isle" }, { "ocean", "sea" }, { "fast", "quick" }, { "weak", "frail" },
  -- troll life
  { "forest", "jungle" }, { "town", "village" }, { "city", "village" }, { "king", "chief" }, { "queen", "chieftess" },
  { "job", "task" }, { "gift", "blessin'" }, { "blessing", "blessin'" }, { "prayer", "chant" }, { "pray", "chant" },
  { "dance", "dance" }, { "song", "chant" }, { "sing", "chant" }, { "drum", "drum" }, { "welcome", "welcome, mon" },
  { "how are you", { "how ya be", "mon, I be good", "irie, and you", "I be feelin' strong", "all good, mon" } },
  { "how be you", { "how ya be", "mon, I be good", "irie, and you", "I be feelin' strong", "all good, mon" } },
  { "what's up", { "wha' happenin'", "wha's de word", "wha's good, mon", "wha' ya need", "wha's goin' on" } },
  { "probably", "prolly" },
  { "how are you today", { "how ya be dis day", "mon, I be good dis day", "irie dis day", "feelin' strong today", "all good today, mon" } },
  { "how be you today", { "how ya be dis day", "mon, I be good dis day", "irie dis day", "feelin' strong today", "all good today, mon" } },
  { "how are you doing", { "how ya be", "mon, I be good", "irie, and you", "I be feelin' strong", "all good, mon" } },
  { "how be you doing", { "how ya be", "mon, I be good", "irie, and you", "I be feelin' strong", "all good, mon" } },
  { "how's it going", { "how ya be", "mon, I be good", "irie, and you", "I be feelin' strong", "all good, mon" } },
  { "nice to meet you", { "good to know ya, mon", "irie, new friend", "glad to meet ya", "good ta see ya, mon", "welcome, mon" } },
  { "pleased to meet you", { "good to know ya, mon", "irie, new friend", "glad to meet ya", "good ta see ya, mon", "welcome, mon" } },
  { "my name is", { "dey call me", "name's", "mon, dey call me", "ya can call me", "I go by" } },
  { "i think", "me tink" }, { "i love", "me love" }, { "believe", "trust" }, { "cool", "smooth" },
  { "nice", "smooth" }, { "great", "strong" }, { "amazing", "powerful" }, { "hurt", "wounded" },
  { "pain", "pain" }, { "ghost", "spirit" }, { "god", "loa" }, { "gods", "loa" }, { "luckily", "wit' juju" },
  { "drunk", "grog-struck" }, { "alcohol", "rum" }, { "bar", "tavern" }, { "hello there", "ey, mon" },
  { "come back", "return" }, { "miss", "miss" }, { "sneaky", "slippery" }, { "sneak", "creep" },
  { "scary", "spooky" }, { "creepy", "spooky" },
  { "rumor", "whisper on da wind" }, { "secret", "hidden ting" }, { "stranger", "outsider" },
  { "careless", "sloppy" }, { "coward", "chicken-heart" }, { "excuse me", "pardon, mon" },
  { "brave", "bold" }, { "journey", "long trek" },
}))

local thick = E.Compile({
  { "thank you so much", "tank ya plenty" }, { "thank you very much", "tank ya plenty" },
  { "i can't believe", "me can't b'lieve" }, { "i cannot believe", "me can't b'lieve" },
  { "i'm", "me be" }, { "i am", "me be" }, { "i'll", "me gonna" }, { "i've", "me" }, { "i", "me" },
  { "my", "me" }, { "was", "be" }, { "were", "be" }, { "is", "be" }, { "are", "be" }, { "am", "be" },
  { "yes", { "yah", "yah, mon" } }, { "aye", "yah" }, { "no", "nah" }, { "before", "'fore" }, { "and", "an'" },
  { "of", "o'" }, { "little", "lil'" }, { "small", "lil'" }, { "friend", "bruddah" }, { "friends", "bruddahs" },
  { "sister", "sistah" }, { "drink", "grog" }, { "ale", "grog" },
  { "should", "oughta" }, { "to", "ta", chance = 0.7 }, { "for", "fa", chance = 0.7 },
  { "humans", "pinkskins" }, { "human", "pinkskin" },
  { "magic", "juju" }, { "spell", "juju" }, { "spells", "juju" }, { "curse", "hex" }, { "ghost", "spirit" },
  { "god", "loa" }, { "gods", "loa" }, { "die", "meet Bwonsamdi" }, { "died", "met Bwonsamdi" },
  { "dead", "wit' Bwonsamdi" }, { "kill", "waste" }, { "stupid", "dumb as a murloc" },
  { "idiot", "murloc-brain" }, { "soon", "soon come" }, { "strong", "mighty" }, { "tomorrow", "next sun" },
  { "enemy", "enemy o' da tribe" }, { "afraid", "fearin'" }, { "scared", "fearin'" },
  { "ritual", "juju rite" }, { "chief", "big chief" }, { "spirit world", "da other side" },
})

local openers = { "Ey!", "Ooh!", "Heh." }

-- Caribbean cadence: questions and suggestions get patois lead-ins, exclamations a juju tail.
local sentenceStyles = {
  question = { lead = { "Tell me dis,", "Answer me dis," }, chance = 0.25 },
  exclamation = { tail = { "Fire in da belly!", "Dat be de truth, mon!" }, chance = 0.2 },
  suggestive = { lead = { "How 'bout we", "Mon, I tink we should" }, chance = 0.25 },
}

local function dropGs(w)
  local stem, plural = w:match("^(%a-)ing(s?)$")
  if stem and plural == "" and stem:find("[aeiouyAEIOUY]") and w:lower() ~= "taing" then return stem .. "in'" end
end

local function thWords(w)
  local lw = w:lower()
  if lw:find("^th%a") and not lw:find("^thr") then
    return (w:gsub("^(%u?)[tT][hH]", function(c) return c == "" and "t" or "T" end))
  end
end

local genderSwaps = {
  female = { bruddah = "sistah" },
  male = { sistah = "bruddah" },
}

ns.RegisterVoice({
  key = "troll", label = "Troll", kind = "race", raceTokens = { "Troll" }, faction = "Horde", levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = text
    -- Nicknames run first so race-name words aren't shadowed by Troll's own single-word swaps
    -- below (e.g. "human" -> "pinkskin").
    s = E.Apply(s, E.Nicknames("troll"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    s = E.MapWords(s, function(w) return dropGs(w) or thWords(w) end)
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "heavy" and math.random() < 0.2 then s = E.Pick(openers) .. " " .. s end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
