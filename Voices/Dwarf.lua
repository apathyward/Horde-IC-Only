-- Ironforge Dwarf: Highland burr. "ye" for you, "aye" for yes, "wee" for small, "nae"/"cannae"/"dinnae" for
-- the negatives, ale and stone and beards everywhere. Normal: the sound shifts. Thick: adds the grammar.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", lad", ", by me beard" },
  yes = { "Aye", "Aye, lad", "Och aye", "Aye, that I will" },
  no = { "Nae", "Nae, lad", "Not on yer life" },
  ok = { "Aye, fine", "Right ye are", "Fair enough" },
  nice = { "Grand", "Braw", "Now that's a fine thing", "Bonnie" },
  laugh = { "Hah", "Har har har", "*slaps knee*", "Ye've got me laughin'" },
  careful = { "Mind yerself", "Watch yer step, lad", "Careful now" },
  behind = { "Behind ye, lad" },
  heal = { "Patch me up, I'm bleedin' ale", "A heal, if ye please", "Mend me, I've nae finished me drink" },
  mana = { "I'm dry as a drained keg", "Need me mana, lad" },
  back = { "Back, and thirsty", "I'm back, lad" },
  brb = { "Back in a wee bit", "Hold yer horses, I'll be back", "One moment, the ale calls" },
  afk = { "Steppin' away a wee moment", "Off to the keg, back soon" },
  wp = { "Well done, lad", "Fine work, that", "Ye fought like a Bronzebeard", "Grand work, lass" },
  yw = { "Nae trouble at all", "Think nothin' of it", "Any time, lad" },
  idk = { "I've nae idea", "Dinnae ask me", "Cannae say, lad" },
  agree = { "Aye, same here", "Aye, that's the truth", "Ye speak sense" },
  maybe = { "Could be", "Mayhap", "We'll see, lad" },
  ofcourse = { "Och, of course", "Aye, naturally", "Course I will" },
  noway = { "Nae chance", "Not a hope, lad" },
  really = { "Ye're pullin' me beard?", "Truly, lad?", "Is that so?" },
  wow = { "By me beard", "Great Khaz'goroth", "Well, I'll be", "By the anvil" },
  damn = { "Bah", "Och, blast it", "Stone and bother" },
  ohno = { "Och no", "By me beard, no", "Bother" },
  stop = { "Hold there", "Stop right there, lad", "Hold yer ground" },
  go = { "Let's be off", "Come on, ye slowpokes", "Move yer boots" },
  attack = { "For Khaz Modan", "Have at 'em", "Charge, lads" },
  run = { "Run, ye fools", "Leg it", "Back tae the hills" },
  whatever = { "Och, whatever", "Dinnae matter tae me" },
  friend = { "lad", "friend" },
  friends = { "lads and lasses", "everyone", "the lot o' ye" },
  please = { "If ye please", "Be a good lad", "Please, lad" },
  wait = { "Hold on, lad", "Wait a wee moment", "Hang on there" },
  help = { "Gie us a hand", "Help, lad", "A hand here" },
  ready = { "Ready, lad", "Aye, ready", "Hammer's ready" },
  where = { "Where've ye got tae?", "Where are ye all?" },
  follow = { "Follow me, lads", "This way, ye lot" },
  omw = { "On me way", "Comin', lad", "I'm comin'" },
  inc = { "Incomin', lads", "Here they come" },
  sorry = { "Sorry, lad", "Me mistake", "Och, forgive me" },
  wb = { "Welcome back, lad", "There ye are" },
  welcome = { "Welcome, lad", "Welcome tae Ironforge" },
  thanks = { "Thank ye", "Me thanks, lad", "Much obliged" },
  goodluck = { "Good luck, lad", "May yer aim be true", "Khaz'goroth keep ye" },
  gtg = { "I must be off", "Got tae go, lad", "Off I go" },
  fight = { "Let's fight", "Tae battle", "Hammers up" },
  why = { "Why, lad?", "An' why's that?", "For what reason?" },
  what = { "What's that?", "Eh? What now?", "What's all this, then?" },
  howlong = { "How long, lad?", "How much longer are we waitin'?" },
  who = { "Who's that, then?", "An' who might ye be?" },
  anyone = { "Anyone about?", "Anybody there, lads?" },
}
-- Greetings and partings in this voice's own idiom.
local greetHello = { "Well met, lad", "Hail, friend", "Ah, there ye are", "Greetin's, lad", "Good tae see ye", "There ye are, lad", "Good tae see yer face" }
local greetBye = { "Farewell, lad", "Safe travels", "Keep yer feet on the stone", "Off wi' ye, then", "See ye at the keg", "Mind the road, lad", "Keep yer beard dry" }
local greetMorning, greetEvening, greetNight = { "Good mornin', lad", "Mornin' tae ye", "Up wi' the sun, lad" }, { "Good evenin', lad", "Evenin' tae ye", "Evenin', lad" }, { "Good night, lad", "Sleep well, lad, the mountain keeps watch" }
local greetWhatNews = { "what's the word", "what news from the mountain", "what's the craic", "what've ye heard", "what's doin'", "what's the word, lad" }
local greetHowAreYou = { "how are ye keepin'", "I'm grand, and yerself", "fit as a mountain ram, lad", "cannae complain, lad", "fine and dandy, ye" }
local greetMeet = { "good tae meet ye, lad", "well met, friend", "a pleasure, lad", "glad tae know ye", "welcome tae the clan" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "the lot o' ye", "ye all", "all o' ye" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews }, { "what's up", greetWhatNews },
  { "how are you", greetHowAreYou }, { "how are you today", greetHowAreYou }, { "how are you doing", greetHowAreYou }, { "how's it going", greetHowAreYou },
  { "nice to meet you", greetMeet }, { "pleased to meet you", greetMeet },
  { "my name is", { "the name's", "they call me", "I go by", "ye can call me", "I'm" } },
  -- sound shifts
  { "you", "ye" }, { "your", "yer" }, { "yours", "yers" }, { "yourself", "yerself" }, { "you're", "ye're" }, { "you are", "ye are" },
  { "you've", "ye've" }, { "you'll", "ye'll" }, { "you'd", "ye'd" },
  { "my", "me", chance = 0.6 }, { "myself", "meself" },
  { "to", "tae", chance = 0.5 }, { "into", "intae" }, { "little", "wee" }, { "small", "wee" }, { "tiny", "wee" },
  { "not", "nae", chance = 0.5 }, { "no", "nae", chance = 0.4 }, { "nothing", "nothin'" }, { "something", "somethin'" }, { "anything", "anythin'" },
  { "can't", "cannae" }, { "cannot", "cannae" }, { "don't", "dinnae" }, { "do not", "dinnae" }, { "didn't", "didnae" }, { "did not", "didnae" },
  { "won't", "willnae" }, { "will not", "willnae" }, { "wouldn't", "wouldnae" }, { "isn't", "isnae" }, { "is not", "isnae" },
  { "doesn't", "doesnae" }, { "does not", "doesnae" }, { "haven't", "havnae" }, { "shouldn't", "shouldnae" }, { "couldn't", "couldnae" },
  { "old", "auld" }, { "know", "ken" }, { "knew", "kent" }, { "yes", "aye" }, { "yeah", "aye" }, { "from", "frae" }, { "of", "o'" , chance = 0.5 },
  { "with", "wi'" }, { "and", "an'", chance = 0.5 }, { "about", "aboot" }, { "around", "aroond" }, { "child", "bairn" }, { "children", "bairns" }, { "kid", "bairn" }, { "kids", "bairns" },
  { "girl", "lass" }, { "woman", "lass" }, { "boy", "lad" }, { "man", "lad" }, { "guy", "lad" }, { "guys", "lads" }, { "dude", "lad" }, { "bro", "lad" },
  { "friend", "lad" }, { "friends", "lads" }, { "everyone", "the lot o' ye" }, { "everybody", "the lot o' ye" },
  -- dwarf life
  { "beer", "ale" }, { "drink", "dram" }, { "drinks", "drams" }, { "alcohol", "the good stuff" }, { "drunk", "well oiled" }, { "bar", "tavern" }, { "pub", "tavern" },
  { "food", "grub" }, { "eat", "tuck in" }, { "hungry", "famished" }, { "home", "the mountain" }, { "city", "the mountain" }, { "town", "the hold" },
  { "mountain", "mountain" }, { "cave", "deep" }, { "gun", "boomstick" }, { "rifle", "boomstick" }, { "hammer", "hammer" },
  { "god", "Khaz'goroth" }, { "gods", "the Titans" }, { "luck", "the Maker's favor" }, { "lucky", "blessed by the Maker" },
  { "money", "coin" }, { "rich", "sittin' on a dragon's hoard" }, { "treasure", "a fine haul" }, { "artifact", "relic" }, { "history", "the auld days" },
  { "strong", "stout" }, { "tough", "hardy" }, { "brave", "bold" }, { "weak", "weak as watered ale" }, { "coward", "yellow-bellied" },
  { "stupid", "daft" }, { "idiot", "numpty" }, { "crazy", "barmy" }, { "angry", "fumin'" }, { "tired", "knackered" }, { "cold", "baltic" },
  { "great", "grand" }, { "good", "grand", chance = 0.3 }, { "awesome", "braw" }, { "cool", "braw" }, { "nice", "bonnie" }, { "beautiful", "bonnie" }, { "pretty", "bonnie" },
  { "ugly", "a face like a troll's backside" }, { "fast", "quick" }, { "very", "right" }, { "really", "right" },
  { "ha", "hah" }, { "ha ha", "har har" }, { "oh", "och" }, { "hurt", "wounded" }, { "dead", "gone tae the stone" }, { "die", "meet the Maker" },
  { "sleep", "kip" }, { "bed", "bunk" }, { "house", "hall" }, { "forest", "woods" }, { "sword", "blade" },
  { "humans", "tall folk" }, { "human", "tall one" },
  { "i think", "I reckon" }, { "i believe", "I reckon" }, { "i don't know", "I dinnae ken" }, { "i do not know", "I dinnae ken" },
  { "come on", "come on, then" }, { "calm down", "settle yerself" }, { "relax", "take a load off" }, { "be careful", "mind yerself" }, { "take care", "mind yerself" },
  { "right now", "this instant" }, { "soon", "shortly" }, { "tomorrow", "the morn" }, { "tonight", "the night" }, { "today", "the day" },
  { "rumor", "what's goin' aboot" }, { "excuse me", "beg yer pardon" }, { "secret", "quiet matter" },
  { "stranger", "stranger tae these parts" }, { "journey", "trek" },
}))

local thick = E.Compile({
  { "i'm", "ah'm" }, { "i am", "ah'm" }, { "i'll", "ah'll" }, { "i've", "ah've" }, { "i", "ah" },
  { "going to", "gonnae" }, { "going", "gaun" }, { "want to", "wantae" }, { "have to", "huvtae" }, { "got to", "gottae" },
  { "down", "doon" }, { "town", "toon" }, { "now", "noo" }, { "how", "hoo" }, { "out", "oot" }, { "house", "hoose" },
  { "was", "wis" }, { "what", "whit" }, { "where", "whaur" }, { "who", "wha" }, { "one", "yin" }, { "two", "twa" },
  { "head", "heid" }, { "dead", "deid" }, { "more", "mair" }, { "home", "hame" }, { "stone", "stane" }, { "alone", "alane" },
  { "well", "weel" }, { "good", "guid" }, { "give", "gie" }, { "gave", "gied" }, { "have", "hae" }, { "has", "has" },
  { "ale", "a dram o' Thunderbrew" }, { "big", "muckle" }, { "dirty", "clarty" }, { "ugly", "mingin'" }, { "tired", "wabbit" },
  { "cry", "greet" }, { "crying", "greetin'" }, { "talk", "blether" }, { "talking", "bletherin'" }, { "chat", "blether" },
  { "enemy", "enemy o' the mountain" }, { "enemies", "enemies o' the mountain" }, { "kill", "do in" }, { "fight", "scrap" },
  { "afraid", "feart" }, { "scared", "feart" }, { "remember", "mind" }, { "quiet", "wheesht" }, { "shut up", "haud yer wheesht" },
  { "proud", "prood" }, { "sound", "soond" }, { "round", "roond" }, { "found", "foond" },
})

local openers = { "Och!", "Aye!", "Hah!" }

-- Highland cadence: questions get a "tell me" lead, exclamations a stone-and-ale tail.
local sentenceStyles = {
  question = { lead = { "Tell me this, lad,", "Now answer me," }, chance = 0.25 },
  exclamation = { tail = { "By me beard!", "Khaz Modan stands!", "Now that's the stuff!" }, chance = 0.2 },
  suggestive = { lead = { "Here's what I reckon, we", "Tell ye what, we" }, chance = 0.25 },
}

local function dropGs(w)
  local stem, plural = w:match("^(%a-)ing(s?)$")
  if stem and plural == "" and stem:find("[aeiouyAEIOUY]") then return stem .. "in'" end
end

-- All the voice's phrasing defaults to "lad" for its term of address ("hail, lad", greetings,
-- tails...), since most of it is baked in at load time rather than picked per message. When
-- the sex of whoever the line is actually for is known (a whisper, or a player /target - see
-- ns.TargetGender), swap it the one time it matters instead of leaving a dwarf calling a known
-- woman "lad" or a known man "lass". Left alone (nil) for group chat or an unknown target, so
-- the existing "lad"-by-default wording is unchanged there.
local genderSwaps = {
  female = { lad = "lass", lads = "lasses" },
  male = { lass = "lad", lasses = "lads" },
}

ns.RegisterVoice({
  key = "dwarf", label = "Dwarf", kind = "race", raceTokens = { "Dwarf", "DarkIronDwarf", "EarthenDwarf" }, faction = "Alliance", levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = text
    -- Nicknames run first so race-name words aren't shadowed by Dwarf's own single-word swaps.
    s = E.Apply(s, E.Nicknames("dwarf"))
    if level == "heavy" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    s = E.MapWords(s, dropGs)
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras and level == "heavy" and math.random() < 0.2 then s = E.Pick(openers) .. " " .. s end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})

