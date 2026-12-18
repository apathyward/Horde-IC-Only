-- Forsaken. Three ways of speaking:
--   normal       - locked jaw: a stiff, rasping voice where some longer words come out squeezed ("Thenks for the help. Nngh.")
--   thick        - Gutterspeak: no tongue to shape a sound, so t and d hit bone and click. Short, clipped, readable.
--   apothecary   - Royal Apothecary Society: precise, courteous, faintly sinister; the s hisses.
-- Gutterspeak is this addon's own invention, not official lore.
local _, ns = ...
local E = ns.Loom

---------------------------------------------------------------------------
-- normal: locked jaw
---------------------------------------------------------------------------
local function jaw(w)
  local out, i, n = {}, 1, #w
  while i <= n do
    local c3, c2, c1 = w:sub(i, i + 2):lower(), w:sub(i, i + 1):lower(), w:sub(i, i):lower()
    local rep, len
    if c3 == "igh" then rep, len = "ey", 3
    elseif c2 == "ou" then rep, len = "uu", 2
    elseif c1 == "a" then rep, len = "e", 1
    elseif c1 == "o" then rep, len = "u", 1 end
    if rep then
      if w:sub(i, i):find("%u") then rep = rep:sub(1, 1):upper() .. rep:sub(2) end
      out[#out + 1] = rep
      i = i + len
    else
      out[#out + 1] = w:sub(i, i)
      i = i + 1
    end
  end
  local r = table.concat(out)
  if #w > 1 and w == w:upper() then r = r:upper() end
  return r
end

local strains = { "Nngh.", "Mmf.", "Hkk.", "Tss.", "Hmmf.", "Grrk.", "Nngh-nngh.", "Kkh." }

-- Locked-jaw questions and exclamations stay short rasps; suggestions are floated plainly.
local normalStyles = {
  question = { tail = { "Nngh?" }, chance = 0.2 },
  exclamation = { tail = { "Nngh!" }, chance = 0.2 },
  suggestive = { lead = { "perhaps we" }, chance = 0.2 },
}

-- A few common sayings get swapped whole before the jaw mangles them further.
-- Everyday replies in this voice's idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everyday = {
  _tails = { ", living one", ", for what it is worth" },
  yes = { "yes", "yesss", "it is so" },
  no = { "no", "never", "the dead say no" },
  ok = { "very well", "as you wish", "so be it" },
  nice = { "how delightful", "splendid, in a rotting sort of way", "most pleasing", "good, good" },
  laugh = { "heh heh", "*rattling laugh*", "hah, how droll" },
  careful = { "mind yourself, breather", "careful, the dead are watching", "watch your step" },
  behind = { "behind you, breather" },
  heal = { "mend me, if the dead can be mended", "i am coming apart, heal me", "stitch me back together" },
  mana = { "my power ebbs", "i run dry" },
  back = { "i have returned", "back from the grave, again" },
  brb = { "back shortly, do not rot while i am gone", "a moment, the grave calls" },
  afk = { "stepping away, do not touch my bones", "away a moment" },
  wp = { "well done, for the living", "well fought", "you did not die, impressive", "adequate" },
  yw = { "think nothing of it", "the dead ask nothing" },
  idk = { "i do not know", "the grave keeps its secrets" },
  agree = { "agreed", "the dead concur", "as do i" },
  maybe = { "perhaps", "who can say" },
  ofcourse = { "of course", "naturally" },
  noway = { "never", "not in this unlife" },
  really = { "is that so?", "truly?" },
  wow = { "my, my", "how... unexpected" },
  damn = { "curses", "rot and ruin", "nngh" },
  ohno = { "oh dear", "this bodes ill" },
  stop = { "stop", "hold, breather" },
  go = { "come along", "move, the dead do not wait", "onward" },
  attack = { "kill them", "tear them apart", "for the dark lady" },
  run = { "flee", "run, if you still have legs", "fall back" },
  whatever = { "it matters little to the dead", "as you like" },
  friend = { "friend", "breather", "kinsman", "kinswoman" },
  friends = { "everyone", "the living and the dead" },
  please = { "please", "if you would be so kind" },
  wait = { "wait", "patience, the dead have time", "a moment" },
  help = { "aid me", "help, if you have a heart" },
  ready = { "ready", "the dead are ready", "i am prepared" },
  where = { "where are you?", "where have you all gone?" },
  follow = { "follow me, if you dare", "this way" },
  omw = { "i am coming", "shambling your way" },
  inc = { "they come", "incoming, breathers" },
  sorry = { "forgive me", "my apologies, such as they are" },
  wb = { "welcome back to the land of the dead", "you return" },
  welcome = { "welcome, breather", "welcome to the forsaken" },
  goodluck = { "may the shadow keep you", "good fortune, you will need it" },
  gtg = { "i must go", "the dark lady calls" },
  fight = { "to battle", "let us fight" },
  why = { "why?", "why indeed?", "and why would that be?" },
  what = { "what?", "what now?", "what is it, living one?" },
  howlong = { "how long?", "how long? i have all eternity, but still" },
  who = { "who is that?", "who disturbs me?" },
  anyone = { "anyone there?", "is anyone there, living or otherwise?" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local normalHello = { "ah, hello", "greetings, still-breathing one", "hello, hello", "well, well. hello" }
local normalBye = { "farewell, for now", "until we meet again... if you live", "do not die before I return", "farewell" }
local normalMorning, normalEvening, normalNight = { "morning. not that it matters to the dead", "good morning, such as it is" }, { "good evening. my favorite hour" }, { "good night. sleep is for the living", "rest, breather" }
local normalWhatNews = { "what news from the grave", "what stirs the dust", "nngh, what is it", "what troubles the dead", "what brings you here" }
local commonNormal = E.Compile(E.Everyday(everyday, {
  { "you all", { "all of you", "you living", "the lot of you" } }, -- yall / y'all / you guys arrive here as "you all"
  { "hello there", normalHello }, { "hello", normalHello }, { "hi there", normalHello }, { "hi", normalHello }, { "hiya", normalHello }, { "hey there", normalHello }, { "hey", normalHello }, { "howdy", normalHello }, { "yo", normalHello }, { "greetings", normalHello }, { "hail", normalHello }, { "ho", normalHello }, { "well met", normalHello },
  { "goodbye", normalBye }, { "bye", normalBye }, { "farewell", normalBye }, { "see you later", normalBye }, { "see you", normalBye }, { "until next time", normalBye }, { "cya", normalBye },
  { "good morning", normalMorning }, { "good day", normalMorning }, { "good evening", normalEvening }, { "good afternoon", normalEvening }, { "good night", normalNight },
  { "what news", normalWhatNews }, { "how fare you", normalWhatNews },
  { "how are you", { "still standing, and you", "nngh, still upright", "no worse than yesterday", "the flesh holds, for now", "still shambling along" } },
  { "how are you today", { "still standing today", "nngh, still upright today", "no worse than yesterday", "the flesh holds today", "still shambling along today" } },
  { "how are you doing", { "still standing", "nngh, still upright", "no worse than yesterday", "the flesh holds, for now", "still shambling along" } },
  { "how's it going", { "still standing", "nngh, still upright", "no worse than yesterday", "the flesh holds, for now", "still shambling along" } },
  { "what's up", { "what news from the grave", "what stirs the dust", "nngh, what is it", "what troubles the dead", "what brings you here" } },
  { "nice to meet you", { "welcome to the ranks of the dead", "nngh, another soul", "a cold welcome to you", "welcome, newly risen", "glad to add you to our number" } },
  { "pleased to meet you", { "welcome to the ranks of the dead", "nngh, another soul", "a cold welcome to you", "welcome, newly risen", "glad to add you to our number" } },
  { "my name is", { "they used to call me", "in life I was called", "my name once was", "they knew me as", "I was called" } },
}))

local function stutter(s)
  local words = {}
  for pos, w in s:gmatch("()(%a%a%a+)") do
    local before = s:sub(pos - 1, pos - 1)
    if before ~= "'" and w:find("^[b-df-hj-np-tv-zB-DF-HJ-NP-TV-Z]") then words[#words + 1] = { pos, w } end
  end
  if #words == 0 then return s end
  local p = E.Pick(words)
  local first = p[2]:sub(1, 1)
  local again = p[2]:find("%l") and first:lower() or first
  return s:sub(1, p[1] - 1) .. first .. "-" .. again .. s:sub(p[1] + 1)
end

local function normalSpeech(text, ctx, kind)
  local t = E.Apply(text, commonNormal)
  t = E.Apply(t, E.Nicknames("undead"))
  -- only some longer words get squeezed, so the line stays easy to read
  local s = E.MapWords(t, function(w)
    if #w >= 4 and math.random() < 0.22 then return jaw(w) end
  end)
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, normalStyles) end
  if ctx.extras then
    if math.random() < 0.3 then s = stutter(s) end
    if math.random() < 0.3 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(strains)
    end
  end
  return s
end

---------------------------------------------------------------------------
-- thick: Gutterspeak
-- Words stay recognisable. Connecting words are dropped, "I" becomes "me", and the first and last
-- tongue stop in a word (t, d, th) is struck against the teeth: t -> tk, d -> dk.
---------------------------------------------------------------------------
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local thickHello = { "tk, hello", "hello, tk", "tk. you", "nngh, hello" }
local thickBye = { "farewell, tk", "tk, gone", "do not die, tk" }
local thickMorning, thickEvening, thickNight = { "tk, morning", "morning, tk" }, { "tk, evening" }, { "tk, night", "night, tk. rest" }
local clipped = E.Compile(E.Everyday(everyday, {
  { "hello there", thickHello }, { "hello", thickHello }, { "hi there", thickHello }, { "hi", thickHello }, { "hiya", thickHello }, { "hey there", thickHello }, { "hey", thickHello }, { "howdy", thickHello }, { "yo", thickHello }, { "greetings", thickHello }, { "hail", thickHello }, { "ho", thickHello }, { "well met", thickHello },
  { "goodbye", thickBye }, { "bye", thickBye }, { "farewell", thickBye }, { "see you later", thickBye }, { "see you", thickBye }, { "until next time", thickBye }, { "cya", thickBye },
  { "good morning", thickMorning }, { "good day", thickMorning }, { "good evening", thickEvening }, { "good afternoon", thickEvening }, { "good night", thickNight },
  { "hello", "tk, hello" }, { "hi", "tk, hi" }, { "goodbye", "farewell, tk" },
  { "how are you", { "still standing", "nngh, upright", "no worse", "tk, holding together", "still here" } },
  { "how are you today", { "still standing", "nngh, upright today", "no worse today", "tk, holding together today", "still here today" } },
  { "how are you doing", { "still standing", "nngh, upright", "no worse", "tk, holding together", "still here" } },
  { "how's it going", { "still standing", "nngh, upright", "no worse", "tk, holding together", "still here" } },
  { "what's up", { "what news", "tk, what is it", "what stirs", "what troubles you", "speak" } },
  { "what is up", { "what news", "tk, what is it", "what stirs", "what troubles you", "speak" } },
  { "nice to meet you", { "welcome, tk", "tk, another soul", "welcome to the dead", "glad for you", "tk, well met" } },
  { "pleased to meet you", { "welcome, tk", "tk, another soul", "welcome to the dead", "glad for you", "tk, well met" } },
  { "my name is", { "they called me", "once named", "tk, called me", "known as", "they knew me as" } },
  { "i am", "me" }, { "i'm", "me" }, { "i", "me" }, { "my", "me" }, { "we are", "we" },
  { "the", "" }, { "a", "" }, { "an", "" }, { "is", "" }, { "are", "" }, { "am", "" }, { "was", "" },
  { "were", "" }, { "to", "" }, { "of", "" },
}))

local clicks = { "*click*", "*clack*", "*clickety-clack*", "*tk-tk*", "*rattle*", "*clack-clack*" }

-- Gutterspeak stays clipped: a question gets a click, a suggestion stays terse.
local thickStyles = {
  question = { tail = { "*tk-tk?*" }, chance = 0.2 },
  suggestive = { lead = { "tk, we" }, chance = 0.2 },
}

local function gutter(w)
  if #w < 3 then return nil end
  local lw = w:lower()
  local spots = {}
  local i = 1
  while i <= #lw do
    local c2, c = lw:sub(i, i + 1), lw:sub(i, i)
    if c2 == "th" then spots[#spots + 1] = { i, 2, "tk" }; i = i + 2
    elseif c == "t" or c == "d" then spots[#spots + 1] = { i, 1, c .. "k" }; i = i + 1
    else i = i + 1 end
  end
  if #spots == 0 then return nil end
  local picks = {}
  for _, sp in ipairs(spots) do
    local last = picks[#picks]
    if not last or sp[1] - last[1] >= 3 then picks[#picks + 1] = sp end
    if #picks >= (#w >= 8 and 2 or 3) then break end
  end
  if #w < 4 then picks = { spots[1] } end
  local out, at = {}, 1
  for _, p in ipairs(picks) do
    out[#out + 1] = w:sub(at, p[1] - 1)
    local rep = p[3]
    if w:sub(p[1], p[1]):find("%u") then rep = rep:sub(1, 1):upper() .. rep:sub(2) end
    out[#out + 1] = rep
    at = p[1] + p[2]
  end
  out[#out + 1] = w:sub(at)
  return table.concat(out)
end

local function thickSpeech(text, ctx, kind)
  local s = E.Apply(E.Apply(text, E.Uncontract), clipped)
  s = E.Apply(s, E.Nicknames("undead"))
  -- no lips or tongue: the vowels flatten on longer words as well as the clicks
  s = E.MapWords(s, function(w)
    if #w >= 5 and #w <= 7 and math.random() < 0.3 then return jaw(w) end
  end)
  s = E.MapWords(s, gutter)
  s = s:gsub("%s%s+", " ")
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, thickStyles) end
  if ctx.extras then
    if math.random() < 0.5 then
      local spots = {}
      for b in s:gmatch("[,%.!%?]+%s+()") do spots[#spots + 1] = b end
      if #spots > 0 then
        local p = E.Pick(spots)
        s = s:sub(1, p - 1) .. E.Pick(clicks) .. " " .. s:sub(p)
      end
    end
    if math.random() < 0.8 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(clicks)
    end
  end
  return s
end

---------------------------------------------------------------------------
-- apothecary: Royal Apothecary Society
---------------------------------------------------------------------------
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local apothHello = { "ah, welcome", "ah, a visitor", "welcome, colleague", "do come in" }
local apothBye = { "do try not to expire before we meet again", "until our next consultation", "do mind the fumes on your way out" }
local apothMorning, apothEvening, apothNight = { "good morning. the specimens are fresh" }, { "good evening. the laboratory is quiet at this hour" }, { "good night. do try to keep breathing", "rest well, colleague. I shall be working" }
local apothecary = E.Compile(E.Everyday(everyday, {
  { "hello there", apothHello }, { "hello", apothHello }, { "hi there", apothHello }, { "hi", apothHello }, { "hiya", apothHello }, { "hey there", apothHello }, { "hey", apothHello }, { "howdy", apothHello }, { "yo", apothHello }, { "greetings", apothHello }, { "hail", apothHello }, { "ho", apothHello }, { "well met", apothHello },
  { "goodbye", apothBye }, { "bye", apothBye }, { "farewell", apothBye }, { "see you later", apothBye }, { "see you", apothBye }, { "until next time", apothBye }, { "cya", apothBye },
  { "good morning", apothMorning }, { "good day", apothMorning }, { "good evening", apothEvening }, { "good afternoon", apothEvening }, { "good night", apothNight },
  { "hello there", "ah, welcome" }, { "hello", "ah, welcome" }, { "hi", "ah, welcome" }, { "hey", "ah, welcome" },
  { "goodbye", "do try not to expire before we meet again" }, { "farewell", "until our next consultation" },
  { "yes", "yesss" }, { "no problem", "no trouble at all" }, { "no", "I think not" }, { "thank you", "most kind" }, { "thanks", "most kind" },
  { "please", "if you would be so kind" }, { "sorry", "my regrets" },
  { "how are you", { "and how are your humors today", "I trust you are in good health", "how fare your specimens", "are you keeping well, colleague", "how progresses your research" } },
  { "how are you today", { "I trust you are in good health today", "and how are your humors this day", "how fare your specimens today", "are you keeping well today, colleague", "how progresses your research today" } },
  { "how are you doing", { "how fare your humors", "I trust you are in good health", "how fare your specimens", "are you keeping well, colleague", "how progresses your research" } },
  { "how's it going", { "how fare your humors", "I trust you are in good health", "how fare your specimens", "are you keeping well, colleague", "how progresses your research" } },
  { "what's up", { "what experiments occupy you", "what research troubles you", "what have you discovered", "what business brings you", "what fascinating findings have you" } },
  { "what is up", { "what experiments occupy you", "what research troubles you", "what have you discovered", "what business brings you", "what fascinating findings have you" } },
  { "nice to meet you", { "a pleasure, colleague", "how fascinating, a new acquaintance", "splendid, a new colleague", "ah, a fresh mind to study", "delighted, truly" } },
  { "pleased to meet you", { "a pleasure, colleague", "how fascinating, a new acquaintance", "splendid, a new colleague", "ah, a fresh mind to study", "delighted, truly" } },
  { "my name is", { "I go by the name", "you may address me as", "my designation is", "I am known in the Society as", "call me" } },
  { "friend", "colleague" }, { "friends", "colleagues" }, { "enemy", "test subject" }, { "enemies", "test subjects" },
  { "people", "subjects", chance = 0.5 }, { "kill", "dispatch" }, { "die", "expire" }, { "dies", "expires" },
  { "dead", "deceased" }, { "sick", "afflicted" }, { "medicine", "remedy" }, { "poison", "tincture" },
  { "plague", "the Blight" }, { "great", "splendid" }, { "awesome", "marvelous" },
  { "idea", "hypothesis" }, { "try", "attempt" }, { "wait", "be patient" },
}))

local function hissWords(w)
  if #w > 3 and math.random() < 0.12 and w:find("s", 2, true) and not w:find("ss", 1, true) then
    local at = w:match("^.*()s")
    return w:sub(1, at) .. w:sub(at)
  end
end

local openers = { "Ah.", "Mmm.", "Fascinating.", "Splendid." }
local closers = { "How fascinating.", "For science.", "Marvelous.", "The Dark Lady watches." }

-- Precise and faintly sinister: questions are probing, exclamations relished, suggestions proposed.
local apothecaryStyles = {
  question = { lead = { "pray, tell me," }, chance = 0.2 },
  exclamation = { tail = { "How fascinating.", "For science." }, chance = 0.2 },
  suggestive = { lead = { "I propose we", "let us, for science," }, chance = 0.2 },
}

local function apothecarySpeech(text, ctx, kind)
  local s = E.Apply(text, E.Uncontract)
  s = E.Apply(s, apothecary)
  s = E.Apply(s, E.Nicknames("undead"))
  s = E.MapWords(s, hissWords)
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, apothecaryStyles) end
  if ctx.extras then
    if math.random() < 0.3 and not s:lower():find("^ah") then s = E.Pick(openers) .. " " .. s end
    if math.random() < 0.3 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(closers)
    end
  end
  return s
end

local genderSwaps = {
  female = { kinsman = "kinswoman" },
  male = { kinswoman = "kinsman" },
}

ns.RegisterVoice({
  key = "undead", label = "Undead", kind = "race", raceTokens = { "Scourge", "Undead" }, faction = "Horde",
  levels = { "normal", "thick", "apothecary" },
  levelNotes = { normal = "Locked jaw", thick = "Gutterspeak (clicks and clacks)", apothecary = "Royal Apothecary Society" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s
    if level == "thick" then s = thickSpeech(text, ctx, kind)
    elseif level == "apothecary" then s = apothecarySpeech(text, ctx, kind)
    else s = normalSpeech(text, ctx, kind) end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
