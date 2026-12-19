-- Hunter: a class voice (not a race), available to any Horde hunter regardless of race.
-- Terse trail-talk, wilderness and pack-bond vocabulary. Normal: tracker's vocabulary.
-- Thick: dropped pronouns, like a scout calling in a report.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", partner", ", keep your eyes open" },
  yes = { "Yep", "Aye", "Sure thing" },
  no = { "Nope", "No", "Not happening" },
  ok = { "Alright", "Fine", "Good enough" },
  nice = { "Nice shot", "Good hunting", "Clean", "Not bad" },
  laugh = { "Heh", "Ha", "*chuckles*" },
  careful = { "Watch your step", "Careful, tracks ahead", "Eyes open" },
  behind = { "Behind you" },
  heal = { "Took a hit, heal me", "Need patching up", "I'm hurt, healer" },
  mana = { "Running low", "Need a breather, low on mana" },
  back = { "Back from the trail", "I'm back" },
  brb = { "Back shortly, checking the traps", "A moment, back soon" },
  afk = { "Stepping into the brush a moment", "Away a moment" },
  wp = { "Good hunting", "Clean kill", "Well shot", "Nice work out there" },
  yw = { "No trouble", "Any time" },
  idk = { "Couldn't tell you", "No idea", "Lost the trail on that one" },
  agree = { "Agreed", "Same", "Yep, same here" },
  maybe = { "Maybe", "Could be" },
  ofcourse = { "Of course", "Sure" },
  noway = { "No way", "Not a chance" },
  really = { "Really?", "That so?" },
  wow = { "Well, would you look at that", "Huh, wow" },
  damn = { "Damn", "Bah", "Blast" },
  ohno = { "Oh no", "That's not good" },
  stop = { "Hold", "Stop, quiet" },
  go = { "Let's move", "Come on", "Move out, quietly" },
  attack = { "Loose", "Take the shot", "Sic 'em" },
  run = { "Run", "Fall back to the tree line", "Scatter" },
  whatever = { "Whatever", "Don't care" },
  friend = { "friend", "brother", "sister" },
  friends = { "friends", "everyone" },
  please = { "Please", "Do me a favor" },
  wait = { "Wait", "Hold up", "Hold on a sec" },
  help = { "Help", "Need a hand here", "Cover me" },
  ready = { "Ready", "Bow's ready", "Locked on, ready" },
  where = { "Where are you?", "Where'd everyone go?" },
  follow = { "Follow me", "Stay on my tracks", "This way" },
  omw = { "On my way", "Tracking to you" },
  inc = { "Incoming", "Game inbound", "They're coming" },
  sorry = { "Sorry", "My bad", "My mistake" },
  wb = { "Welcome back", "Good, you're back" },
  welcome = { "Welcome", "Welcome to the hunt" },
  goodluck = { "Good hunting", "Good luck out there" },
  gtg = { "Gotta go", "Trail's calling, I'm off" },
  fight = { "Let's hunt", "To the hunt" },
  why = { "Why?", "Why's that?", "What for?" },
  what = { "What?", "What'd you spot?", "What now?" },
  howlong = { "How long?", "How long do we wait in the brush?" },
  who = { "Who's that?", "Who's out there?" },
  anyone = { "Anyone out there?", "Anyone?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "Good trail", "Good trail to you", "Well met, hunter", "Hail, trail-mate", "Quiet hunting", "Tracks look good. Well met" }
local greetBye = { "Safe hunting", "Good trail", "May your aim be true", "Keep downwind", "Good tracking to you" }
local greetMorning, greetEvening, greetNight = { "Good morning. The tracks are fresh", "Up with the birds. Good" }, { "Good evening. The prey comes out at dusk", "Evening. Check your traps", "Dusk's good hunting. You know it" }, { "Good night. The camp is yours to watch", "Rest. We track at dawn", "Bank the fire, mind the dark", "Night watch is mine. Sleep" }
local greetWhatNews = { "what's the sign", "spotted something", "what do you track", "what's the quarry", "what's stirring", "what'd the scouts say", "any tracks worth following" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "the whole party" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello there", "Good trail to you" }, { "hello", "Good trail" }, { "hi", "Good trail" },
  { "greetings", "Good trail to you" }, { "goodbye", "Safe hunting" }, { "farewell", "Safe hunting" }, { "bye", "Safe hunting" },
  { "how are you", { "tracking well", "on the trail, steady", "fit and sharp-eyed", "good hunt lately", "steady, and you" } },
  { "how are you today", { "tracking well today", "on the trail, steady today", "fit and sharp-eyed today", "good hunt today", "steady today, and you" } },
  { "how are you doing", { "tracking well", "on the trail, steady", "fit and sharp-eyed", "good hunt lately", "steady, and you" } },
  { "how's it going", { "tracking well", "on the trail, steady", "fit and sharp-eyed", "good hunt lately", "steady, and you" } },
  { "what's up", { "what's the sign", "spotted something", "what do you track", "what's the quarry", "what's stirring" } },
  { "what is up", { "what's the sign", "spotted something", "what do you track", "what's the quarry", "what's stirring" } },
  { "nice to meet you", { "good to cross trails", "well met on the hunt", "glad to run with you", "another good tracker", "welcome to the hunt" } },
  { "pleased to meet you", { "good to cross trails", "well met on the hunt", "glad to run with you", "another good tracker", "welcome to the hunt" } },
  { "my name is", { "they call me", "I go by", "name's", "tracked under the name", "call me" } },
  { "yes", "mm" }, { "aye", "mm" }, { "ok", "good trail" }, { "okay", "good trail" }, { "very well", "good trail" },
  { "alright", "good trail" }, { "all right", "good trail" }, { "sure", "mm" }, { "indeed", "mm" }, { "no", "no sign" },
  { "thank you", { "much obliged", "owe you one", "appreciate it" } }, { "thanks", { "much obliged", "owe you one", "appreciate it" } },
  { "sorry", "my mistake" }, { "my apologies", "my mistake" },
  { "good luck", "good hunting" }, { "see you later", "cross trails again sometime" },
  { "wow", "well now" }, { "ha", "heh" }, { "ha ha", "heh" }, { "heh", "heh" },
  { "friend", "trail-mate" }, { "friends", "trail-mates" }, { "enemy", "quarry" }, { "enemies", "quarry" },
  { "everyone", "the whole camp" }, { "people", "the camp" }, { "home", "camp" }, { "house", "camp" },
  { "fast", "quick as a stalking cat" }, { "quickly", "quick as a stalking cat" }, { "run", "track fast" },
  { "fight", "take the shot" }, { "kill", "bring down" }, { "angry", "on edge" }, { "mad", "on edge" },
  { "happy", "content" }, { "tired", "trail-worn" }, { "weary", "trail-worn" }, { "gold", "pelts and coin" },
  { "money", "pelts and coin" }, { "hurry", "move, quiet and quick" }, { "afraid", "wary" }, { "scared", "wary" },
  { "my pet", "my companion" },
}))

local thick = E.Compile({
  { "i am", "" }, { "i will", "will" }, { "i would", "would" }, { "i think", "reckon" }, { "i believe", "reckon" },
  { "please", "" }, { "really", "" }, { "just", "" }, { "that is", "that's" }, { "it is", "it's" },
})

local function terse(s, chance)
  local lead, rest = s:match("^(%a+)%s+(%a.*)$")
  if not lead then return s end
  local ll = lead:lower()
  if (ll == "i" or ll == "we") and math.random() < chance then
    return rest:sub(1, 1):upper() .. rest:sub(2)
  end
  return s
end

-- Terse trail-talk: direct questions, tight call-outs, proposals framed as plans.
local sentenceStyles = {
  question = { lead = { "What's the sign:", "Tell me,", "Spit it out:" }, chance = 0.25 },
  exclamation = { tail = { "Good hunting!", "Mark it!" }, chance = 0.2 },
  suggestive = { lead = { "I say we", "Plan is, we", "Trail says we" }, chance = 0.25 },
}

local genderSwaps = {
  female = { brother = "sister" },
  male = { sister = "brother" },
}

ns.RegisterVoice({
  key = "hunter", label = "Hunter", kind = "class", raceTokens = {}, levels = { "light", "heavy" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("hunter"))
    if level == "heavy" then
      s = E.Apply(s, thick)
    end
    if ctx.extras then s = terse(s, level == "heavy" and 0.25 or 0.05) end
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
