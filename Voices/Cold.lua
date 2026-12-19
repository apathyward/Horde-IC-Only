-- Cold: a personality voice, selectable instead of a race/class/form on any channel.
-- Clipped and unbothered. Filler, flattery and exclamation marks are cut, pleasantries become a
-- curt acknowledgement, and short remarks shrink to a word - or to "...". Normal: trimmed and
-- flat. Thick: long lines are cut off at ten words with "...", and short ones sometimes get
-- nothing but "..." back.
local _, ns = ...
local E = ns.Loom

-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  yes = { "Yes", "Mm", "Fine", "Yes. Obviously" },
  no = { "No", "Still no", "...no" },
  ok = { "Fine", "Noted", "Mm", "If you say so" },
  nice = { "Adequate", "Fine", "Mm", "Acceptable" },
  laugh = { "Hm", "Funny", "...", "Amusing, I suppose" },
  careful = { "Careful", "Watch it", "Don't" },
  behind = { "Behind you" },
  heal = { "Heal", "Healing. Now", "I'm hurt. Fix it" },
  mana = { "No mana", "Empty", "Mana. Wait" },
  back = { "Back", "Here" },
  brb = { "Moment", "Back soon", "Wait" },
  afk = { "Away", "Gone a moment" },
  wp = { "Adequate", "Done", "Fine", "That worked" },
  yw = { "Mm", "Fine", "Don't mention it. Really" },
  idk = { "No idea", "Don't know", "..." },
  agree = { "Yes", "Agreed", "Mm" },
  maybe = { "Maybe", "We'll see", "..." },
  ofcourse = { "Obviously", "Yes", "Fine" },
  noway = { "No", "Absolutely not", "Not happening" },
  really = { "Really", "Hm", "Is that so" },
  wow = { "Hm", "...", "Noted" },
  damn = { "Tch", "...", "Typical" },
  ohno = { "Hm", "Of course", "Typical" },
  stop = { "Stop", "Don't", "Enough" },
  go = { "Go", "Move", "Now" },
  attack = { "Attack", "Kill it", "Go" },
  run = { "Run", "Out", "Leave" },
  whatever = { "Whatever", "...", "Don't care" },
  friend = { "you" },
  friends = { "all of you", "everyone" },
  please = { "Please", "Do it" },
  wait = { "Wait", "Hold", "Not yet" },
  help = { "Help", "Assist. Now" },
  ready = { "Ready", "Yes", "Go ahead" },
  where = { "Where are you", "Location" },
  follow = { "Follow", "This way", "Come" },
  omw = { "Coming", "On my way", "Moving" },
  inc = { "Incoming", "Contact", "Here they come" },
  sorry = { "Noted", "Fine", "My mistake" },
  wb = { "Back, then", "Mm" },
  welcome = { "Welcome", "Mm" },
  thanks = { "Mm", "Noted", "Thanks" },
  goodluck = { "Luck", "Don't die", "Fine" },
  gtg = { "Leaving", "Done here", "Going" },
  fight = { "Fight", "Go", "Now" },
  why = { "Why", "Reason?", "..." },
  what = { "What", "What now", "Speak" },
  howlong = { "How long", "Time?", "Well?" },
  who = { "Who", "Who's that", "Name" },
  anyone = { "Anyone", "Hello", "..." },
}

local normal = E.Compile(E.Everyday(everyday, {
  -- pleasantries shrink to an acknowledgement
  { "hello there", "Yes?" }, { "hello", "Yes?" }, { "hi there", "Yes?" }, { "hi", "Yes?" }, { "hey there", "Yes?" }, { "hey", "What" },
  { "greetings", "Yes?" }, { "hail", "Yes?" }, { "well met", "Mm" }, { "howdy", "Mm" }, { "yo", "What" }, { "ho", "What" },
  { "goodbye", "Done here" }, { "bye", "Done" }, { "farewell", "Done here" }, { "see you later", "Later" }, { "see you", "Later" }, { "until next time", "Later" }, { "cya", "Later" },
  { "good morning", "Morning" }, { "good day", "Mm" }, { "good evening", "Evening" }, { "good afternoon", "Afternoon" }, { "good night", "Night" },
  { "how are you", { "fine", "I'm fine. You?", "fine. Next", "alive", "fine, as always" } },
  { "how are you today", { "fine", "I'm fine. You?", "fine. Next", "alive", "fine, as always" } },
  { "how are you doing", { "fine", "I'm fine. You?", "fine. Next", "alive", "fine, as always" } },
  { "how's it going", { "fine", "it goes", "fine. Next", "alive", "fine, as always" } },
  { "what's up", { "nothing", "speak", "what", "nothing. You?", "what is it" } }, { "what is up", { "nothing", "speak", "what", "nothing. You?", "what is it" } }, { "what news", "speak" }, { "how fare you", "fine" },
  { "nice to meet you", { "mm", "noted", "we've met now", "sure", "fine" } }, { "pleased to meet you", { "mm", "noted", "we've met now", "sure", "fine" } },
  { "my name is", { "I'm", "name's", "call me", "I'm called", "it's" } },
  -- a standalone "really"/"seriously" is the everyday canned reply, not filler; it must be
  -- tried ahead of the filler-strip rule below (same word, same length) so a bare "Really?"
  -- doesn't get stripped to "" before the whole-clause reply ever gets a chance to win
  { "really", everyday.really, whole = true },
  { "please explain", "explain", whole = true },
  -- filler goes
  { "very", "" }, { "really", "" }, { "so", "", chance = 0.6 }, { "just", "" }, { "totally", "" }, { "honestly", "" }, { "basically", "" },
  { "literally", "" }, { "kind of", "" }, { "sort of", "" }, { "a bit", "" }, { "a little", "" }, { "quite", "" }, { "pretty", "", chance = 0.7 },
  { "actually", "" }, { "you know", "" }, { "i mean", "" }, { "i think", "" }, { "i guess", "" }, { "i feel like", "" },
  { "to be honest", "" }, { "to be fair", "" }, { "obviously", "" }, { "definitely", "" }, { "absolutely", "" }, { "super", "" }, { "extremely", "" }, { "incredibly", "" },
  { "thank you so much", "noted" }, { "thank you very much", "noted" }, { "thanks a lot", "noted" },
  -- warmth cools
  { "amazing", "fine" }, { "awesome", "fine" }, { "wonderful", "fine" }, { "fantastic", "fine" }, { "great", "fine" }, { "excellent", "fine" }, { "perfect", "fine" }, { "beautiful", "fine" }, { "lovely", "fine" },
  { "love", "tolerate" }, { "loved", "tolerated" }, { "adore", "tolerate" }, { "excited", "aware" }, { "thrilled", "aware" }, { "happy", "fine" }, { "glad", "fine" }, { "fun", "tolerable" },
  { "friend", "you" }, { "friends", "you lot" }, { "buddy", "you" }, { "pal", "you" }, { "mate", "you" }, { "dude", "you" }, { "bro", "you" }, { "man", "you" }, { "guys", "you lot" },
  { "sweetheart", "you" }, { "darling", "you" }, { "dear", "you" }, { "everyone", "all of you" }, { "everybody", "all of you" },
  { "terrible", "bad" }, { "horrible", "bad" }, { "awful", "bad" }, { "disaster", "problem" }, { "nightmare", "problem" }, { "crazy", "odd" }, { "insane", "odd" },
  { "hate", "dislike" }, { "furious", "annoyed" }, { "angry", "annoyed" }, { "scared", "concerned" }, { "afraid", "concerned" }, { "terrified", "concerned" },
  { "want to", "will" }, { "would like to", "will" }, { "would love to", "will" }, { "can't wait", "will wait" }, { "need to", "will" },
  { "i'm sorry", "noted" }, { "i am sorry", "noted" }, { "my apologies", "noted" }, { "apologies", "noted" },
  { "oh my god", "hm" }, { "oh my", "hm" }, { "wow", { "hm", "noted" } }, { "whoa", { "hm", "noted" } }, { "omg", "hm" }, { "yay", "hm" }, { "woohoo", "hm" }, { "hooray", "hm" },
  { "a lot", "" }, { "lots", "some" }, { "tons", "some" }, { "forever", "a while" }, { "ages", "a while" }, { "everything", "it" },
}))

local maxWordsThick = 10

-- Tone only: strip exclamation marks, flatten repeated punctuation, and in thick cut the line
-- short. Used at the end of a full Cold translation and, layered on another voice, on its output.
local function applyTone(s, kind, level, ctx)
  s = s:gsub("!+", ".")
  s = s:gsub("%?%?+", "?")
  s = s:gsub("%.%.%.%.+", "...")
  -- a trailed-off "..." reaction reads better without the comma the rest of the line still
  -- carries ("..., nice mount" -> "... nice mount"), since the ellipsis already does the pause's job.
  s = s:gsub("^(%.%.%.),%s*", "%1 ")
  if level == "heavy" then
    local words, cut = {}, false
    for w in s:gmatch("%S+") do
      if #words >= maxWordsThick then cut = true; break end
      words[#words + 1] = w
    end
    if cut then s = table.concat(words, " "):gsub("[,;:%.!%?]+$", "") .. "..." end
    -- a short remark sometimes gets nothing but silence back
    if ctx.extras and #words <= 3 and kind ~= "question" and math.random() < 0.2 then s = "..." end
  end
  if ctx.extras and level == "heavy" and kind == "exclamation" and math.random() < 0.3 then
    s = s:gsub("[%.]*$", "") .. ". That is all."
  end
  return s
end

ns.RegisterVoice({
  key = "cold", label = "Cold", kind = "personality", raceTokens = {}, levels = { "light", "heavy" },
  everyday = E.Compile(E.Everyday(everyday)),
  disclaimer = "Cold cuts your message down - filler, warmth and exclamation marks are removed and short remarks shrink to a word or to \"...\" - so check the preview before anything that needs to land gently. Layered on top of a race/class voice, it only strips exclamation marks and (in thick) trims long lines.",
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, normal)
    s = E.Apply(s, E.Nicknames("cold"))
    s = applyTone(s, kind, level, ctx)
    return E.Tidy(s)
  end,
  overlay = function(s, level, ctx)
    local kind = E.SentenceType(s)
    return E.Tidy(applyTone(s, kind, level, ctx))
  end,
})
