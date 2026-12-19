-- Cat form: sleek, curious, a little superior. Words are swapped for cat things (prey, sunbeams, shinies).
-- Normal: haughty cat vocabulary. Thick: also purrs, drags its s's and rolls its r's.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", mrr", ", *flicks tail*" },
  yes = { "mrrp", "*nods* mrow", "yes, mrrp" },
  no = { "hss", "*flattens ears* no", "mrow, no" },
  ok = { "mrrp, fine", "*flicks tail* fine", "okay, mrow" },
  nice = { "purrrr", "*purrs*", "mrrow, nice", "*kneads happily*" },
  laugh = { "*chitters*", "mrrp mrrp", "*purrs amused*" },
  careful = { "*ears back* careful", "hss, careful", "watch out, mrow" },
  behind = { "*hisses* behind you" },
  heal = { "*mewls* heal me", "mrrow, hurt", "*licks wound* heal me" },
  mana = { "*pants* no mana", "mana low, mrow" },
  back = { "*pads back* here", "mrrp, back" },
  brb = { "*slips off* back soon", "back soon, mrow" },
  afk = { "*curls up* away a moment", "napping a moment" },
  wp = { "*purrs* good hunt", "mrrow, well done", "good pounce" },
  yw = { "*purrs*", "mrrp, welcome" },
  idk = { "*tilts head*", "mrow? don't know" },
  agree = { "mrrp, same", "*nods* mrow" },
  maybe = { "maybe, mrrp", "*swishes tail* maybe" },
  ofcourse = { "mrrp, of course", "*purrs* of course" },
  noway = { "hss, no way", "*hisses* never" },
  really = { "mrow? really?", "*ears perk* really?" },
  wow = { "mrrrrow", "*wide eyes* mrow" },
  damn = { "hss", "*hisses*", "*growls*" },
  ohno = { "*ears flat* oh no", "hss, oh no" },
  stop = { "*growls* stop", "stop, hss" },
  go = { "*pounces* let's go", "mrow, come on", "*darts ahead* hurry" },
  attack = { "*pounces*", "claws out", "*hisses* attack" },
  run = { "*bolts* run", "run, mrow", "*scatters*" },
  whatever = { "*licks paw* whatever", "mrow, whatever" },
  friend = { "friend", "packmate", "tomcat", "queen" },
  friends = { "friends", "the pride" },
  please = { "*mewls* please", "mrrp, please" },
  wait = { "*sits* wait", "mrow, wait", "*tail twitch* hold on" },
  help = { "*yowls* help", "help, mrow" },
  ready = { "*crouches* ready", "ready, mrrp", "*tail lashes* ready" },
  where = { "*sniffs* where are you?", "mrow? where is everyone?" },
  follow = { "*flicks tail* follow", "follow, mrrp" },
  omw = { "*padding over*", "on my way, mrow" },
  inc = { "*hisses* incoming", "*ears back* incoming" },
  sorry = { "*ears droop* sorry", "mrow... sorry" },
  wb = { "*purrs* welcome back", "mrrp, back?" },
  welcome = { "mrrp, welcome", "*purrs* welcome" },
  goodluck = { "good hunting", "*purrs* good luck" },
  gtg = { "*stretches* must go", "gotta prowl, mrow" },
  fight = { "*hisses* fight", "claws out" },
  why = { "mrr, why?", "why?", "*flicks tail* why?" },
  what = { "what?", "mew? what?", "*ears perk* what?" },
  howlong = { "how long?", "how long, mrr?" },
  who = { "who dat?", "*sniffs* who?" },
  anyone = { "anyone there?", "*peers around* anyone?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local greetHello = { "mrrp", "mrrow", "*flicks tail* hello", "prrt", "*stretches* hello", "mrow, you again" }
local greetBye = { "off to a sunbeam", "*tail flick* later", "mrrow, bye", "*slinks off*", "back to the warm spot" }
local greetMorning, greetEvening, greetNight = { "mrrp, the sun is warm", "good morning, *stretches*", "mrrp, time to stretch" }, { "mrrow, dusk. hunting time", "*yawns* the hunt begins soon" }, { "*curls up* good night", "mrrow, sleep time", "*curls into the warmth*" }
local greetWhatNews = { "what's the catch", "mrrp?", "what stirs the dust", "what's worth chasing", "mrrow?", "what moved in the grass", "mrrow, speak" }
local normal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "the whole pride" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", greetHello }, { "hello", greetHello }, { "hi there", greetHello }, { "hi", greetHello }, { "hiya", greetHello }, { "hey there", greetHello }, { "hey", greetHello }, { "howdy", greetHello }, { "yo", greetHello }, { "greetings", greetHello }, { "hail", greetHello }, { "ho", greetHello }, { "well met", greetHello },
  { "goodbye", greetBye }, { "bye", greetBye }, { "farewell", greetBye }, { "see you later", greetBye }, { "see you", greetBye }, { "until next time", greetBye }, { "cya", greetBye },
  { "good morning", greetMorning }, { "good day", greetMorning }, { "good evening", greetEvening }, { "good afternoon", greetEvening }, { "good night", greetNight },
  { "what news", greetWhatNews }, { "how fare you", greetWhatNews },
  { "hello", { "mrrp", "mrrow" } }, { "hi", { "mrrp", "mrrow" } }, { "hey", "mrrp" }, { "greetings", "mrrow" },
  { "how are you", { "mrrow, and you", "how goes the hunting", "content, as always", "mrrp, well enough", "basking well" } },
  { "how are you today", { "how goes the hunting today", "mrrow, and you", "content today", "mrrp, a fine day for sun", "basking well today" } },
  { "how are you doing", { "how goes the hunting", "content, as always", "mrrp, well enough", "basking well", "mrrow, and you" } },
  { "how's it going", { "how goes the hunting", "content, as always", "mrrp, well enough", "basking well", "mrrow, and you" } },
  { "what's up", { "what's the catch", "mrrp?", "what stirs the dust", "what's worth chasing", "mrrow?" } },
  { "nice to meet you", { "mrrp, a new packmate", "pleasure, mrrow", "a new scent, welcome", "mrrp, we shall see", "welcome to the territory" } },
  { "pleased to meet you", { "mrrp, a new packmate", "pleasure, mrrow", "a new scent, welcome", "mrrp, we shall see", "welcome to the territory" } },
  { "goodbye", "off to a sunbeam" }, { "farewell", "off to a sunbeam" }, { "bye", "off to a sunbeam" },
  { "thank you", "mrrp, thank you" }, { "thanks", "mrrp, thanks" },
  { "good luck", "good hunting" }, { "see you later", "until our paths cross again" },
  { "well done", "well hunted" }, { "well fought", "well hunted" },
  { "sorry", "forgive me, I was grooming" }, { "my apologies", "forgive me, I was grooming" },
  { "oops", "I meant to do that" }, { "my bad", "I meant to do that" },
  { "ha", "mrrp-rp-rp" }, { "ha ha", "mrrp-rp-rp" }, { "hah", "mrrp-rp" }, { "heh", "mrrp-rp" },
  { "wow", "mrrow" }, { "yes", "naturally" }, { "aye", "naturally" }, { "very well", "if I must" },
  { "ok", "if I must" }, { "okay", "if I must" }, { "no", "absolutely not" },
  -- the world, as a cat sees it
  { "friend", "packmate" }, { "friends", "packmates" }, { "enemy", "prey" }, { "enemies", "prey" },
  { "fight", "hunt" }, { "kill", "pounce on" }, { "run", "dash" }, { "sleep", "nap" }, { "tired", "sleepy" },
  { "weary", "sleepy" }, { "food", "meal" }, { "eat", "devour" }, { "drink", "lap" }, { "water", "water" },
  { "gold", "shinies" }, { "coin", "shinies" }, { "money", "shinies" }, { "treasure", "shinies" },
  { "home", "territory" }, { "house", "territory" }, { "hut", "den" }, { "bed", "cushion" },
  { "dog", "mutt" }, { "dogs", "mutts" }, { "bird", "snack" }, { "birds", "snacks" }, { "rat", "snack" },
  { "stupid", "clumsy" }, { "foolish", "clumsy" }, { "idiot", "clumsy fool" }, { "smart", "cunning" },
  { "boring", "dull" }, { "quickly", "swiftly" }, { "fast", "swift" }, { "slow", "sluggish" },
  { "quiet", "silent" }, { "loud", "yowling" }, { "sneak", "stalk" }, { "afraid", "wary" }, { "scared", "wary" },
  { "angry", "hissing mad" }, { "mad", "hissing mad" }, { "happy", "purring" }, { "love", "purr for" },
  { "hate", "hiss at" }, { "cute", "adorable" }, { "ugly", "unkempt" }, { "beautiful", "graceful" },
  { "jump", "leap" }, { "climb", "scale" }, { "look at", "watch" }, { "find", "stalk" },
  { "milk", "cream" }, { "fish", "fine catch" }, { "box", "throne" }, { "string", "plaything" },
  { "mouse", "squeaker" }, { "yarn", "plaything" },
  { "mom", "mother cat" }, { "kids", "kittens" }, { "kid", "kitten" }, { "baby", "kitten" },
  { "children", "kittens" }, { "younglings", "kittens" }, { "youngling", "kitten" },
  { "boss", "alpha" }, { "champion", "big cat" }, { "people", "two-legs" }, { "everyone", "all two-legs" },
  { "bath", "torment" }, { "wait", "crouch" }, { "hurry", "dash" }, { "danger", "a rustle in the grass" },
  { "tomorrow", "after the next nap" }, { "morning", "first sunbeam" }, { "night", "prowling hour" },
}))

local thick = E.Compile({
  { "yes", "yesss" }, { "so", "sooo" }, { "please", "pleeease" }, { "no", "nooo" }, { "mine", "mine, all mine" },
  { "like", "purr for", chance = 0.4 }, { "good", "purrfect", chance = 0.5 },
  { "perfect", "purrfect" }, { "great", "purrfect", chance = 0.5 }, { "mighty", "purrfect", chance = 0.5 },
  { "of course", "naturally, hsss" }, { "never", "never ever" }, { "stop", "hsss, stop" },
  { "come here", "come hither" }, { "give me", "bring me" }, { "i want", "I demand" }, { "i need", "I demand" },
  { "cuddle", "knead" }, { "hug", "knead" }, { "annoying", "hsss-worthy" },
  -- haughty indirection
  { "i don't want to", "it is beneath me to" }, { "i do not want to", "it is beneath me to" },
  { "i guess", "if I must" }, { "i suppose", "if I must" }, { "you should", "you would be wise to" },
  { "obviously", "clearly" }, { "whatever", "as you wish" }, { "i will", "I shall deign to" },
})

local function roll(w, chance)
  if #w < 4 or math.random() > chance then return nil end
  return (w:gsub("([^rR])([rR])([^rR])", "%1%2%2%3", 1))
end

-- thick cats drag a final s: "yesss", "thanksss"
local function drag(w)
  if #w >= 4 and w:lower():find("s$") and not w:lower():find("ss$") and math.random() < 0.2 then return w .. "ss" end
end

local lines = {
  ["!"] = { "Hsss!", "Mrrow!", "Rrrow!" },
  ["?"] = { "Mrrow?", "Mew?", "Mrrp?" },
  ["."] = { "*purr*", "Mrrp.", "*flicks tail*", "Mew.", "*slow blink*" },
}

-- Haughty and curious: a question gets a sly ask, a suggestion a lofty proposal.
local sentenceStyles = {
  question = { lead = { "mrrow, tell me," }, chance = 0.2 },
  suggestive = { lead = { "mrrp, I say we", "perhaps we should" }, chance = 0.2 },
}

local genderSwaps = {
  female = { tomcat = "queen" },
  male = { queen = "tomcat" },
}

ns.RegisterVoice({
  key = "cat", label = "Cat form", kind = "form", raceTokens = {}, levels = { "light", "heavy" }, allLower = true,
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    -- Nicknames run first so a multi-word race name (e.g. "night elf") is locked in before any
    -- of Cat's own single-word swaps below (e.g. "night" -> "prowling hour") can break it up.
    local s = E.Apply(text, E.Nicknames("cat"))
    s = E.Apply(s, normal)
    local isThick = level == "heavy"
    if isThick then s = E.Apply(s, thick) end
    s = E.MapWords(s, function(w) return (isThick and drag(w)) or roll(w, isThick and 0.4 or 0.05) end)
    if ctx.extras then s = E.ApplySentenceStyle(s, kind, sentenceStyles) end
    s = E.Tidy(s)
    if ctx.extras then
      if isThick and math.random() < 0.2 then s = E.Pick({ "Mrrow.", "Mrrp.", "Prrr." }) .. " " .. s end
      if math.random() < (isThick and 0.4 or 0.12) then
        local mark = s:match("([%.!%?])[\"']?$") or "."
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(lines[mark])
      end
    end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
