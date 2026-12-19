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
  thanks = { "my thanks", "you have my gratitude" },
}
-- Greetings and partings in this voice's own idiom. They go first in the table so they win
-- over the lexicon's generic forms (hello/hi -> greetings, hey/yo -> ho/hail, bye -> farewell).
local normalHello = { "ah, hello", "greetings, still-breathing one", "hello, hello", "well, well. hello", "ah, a visitor. how nice" }
local normalBye = { "farewell, for now", "until we meet again... if you live", "do not die before I return", "farewell", "go on, then, before you rot here" }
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
  { "secret", "buried truth" }, { "rumor", "whisper from the grave" }, { "alive", "still breathing" },
  { "strange", "unnatural" }, { "excuse me", "pardon the intrusion" },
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
local thickHello = { "tk, hello", "hello, tk", "tk. you", "nngh, hello", "tk, visitor" }
local thickBye = { "farewell, tk", "tk, gone", "do not die, tk", "tk, go" }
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
local apothHello = { "ah, welcome", "ah, a visitor", "welcome, colleague", "do come in", "ah, a fresh specimen approaches" }
local apothBye = { "do try not to expire before we meet again", "until our next consultation", "do mind the fumes on your way out", "do write if you survive the week" }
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
  { "secret", "classified research" }, { "corpse", "specimen" }, { "disease", "affliction" }, { "cure", "treatment" },
  { "laugh", { "*a delighted cackle*", "oh, splendid madness", "*unsettling giggle*" } },
}))

local function hissWords(w)
  if #w > 3 and math.random() < 0.12 and w:find("s", 2, true) and not w:find("ss", 1, true) then
    local at = w:match("^.*()s")
    return w:sub(1, at) .. w:sub(at)
  end
end

local openers = { "Ah.", "Mmm.", "Fascinating.", "Splendid.", "Oh, how delicious.", "*gleeful cackle*" }
local closers = { "How fascinating.", "For science.", "Marvelous.", "The Dark Lady watches.", "The possibilities are endless.", "Simply delightful work." }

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

---------------------------------------------------------------------------
-- scourge: the hive-mind thrall-register, as spoken through the Lich King's will.
-- Pure word-swap + grammar + pronoun-collectivization: no phonetic mangling function, unlike
-- the three voices above. Every canned reply is a complete, finished line on its own (no
-- `_tails` vocative mechanic), and greeting-style canned replies are gated `whole = true` so
-- they only replace a standalone clause, not a fragment inside a longer sentence.
---------------------------------------------------------------------------
local scourgeHello = { "you stand before the will", "another vessel presents itself", "we see you, flesh", "approach. you are seen", "the will acknowledges you" }
local scourgeBye = { "return to your place", "the will releases you for now", "go. the will may call again", "until the will calls again", "depart. you remain claimed" }
local scourgeMorning, scourgeEvening, scourgeNight = { "another day in service to the will", "morning changes nothing. proceed" }, { "the hour turns. the will does not", "evening. the work continues" }, { "rest, if your flesh requires it", "sleep. we do not", "night. the will keeps watch" }
local scourgeWhatNews = { "what does the will need to know", "report", "speak. what has changed", "what has the flesh observed", "what disturbs the quiet" }
local scourgeHowAreYou = { "this vessel endures", "we endure as commanded", "our service continues", "unbroken for now", "the will sustains us" }
local scourgeNiceToMeet = { "you are noted", "another vessel is accounted for", "welcome to the fold", "you have been seen", "the will takes note of you" }
-- Prefix rule, not a whole-clause reply: "my name is Arthas" keeps "Arthas" attached after the
-- chosen prefix, the same mechanic as the existing `{ "my name is", {...} }` rule above.
local scourgeMyNameIs = { "we are called", "our name is", "we bear the name", "we answer to", "we are known as" }

-- Everyday replies in the hive-mind's own idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everydayScourge = {
  yes = { "it is so", "the will agrees", "yes. it is decided" },
  no = { "it is refused", "the will says no", "no" },
  ok = { "so it shall be", "acceptable", "the command is received" },
  nice = { "satisfactory", "pleasing to the will", "the work is satisfactory" },
  laugh = { "*a dry rattle, many throats*", "briefly amusing", "*the chorus stirs*" },
  careful = { "caution serves the vessel well", "tread with care, flesh", "mind yourself" },
  behind = { "watch behind you", "behind. it is seen" },
  heal = { "this vessel requires mending", "mend the flesh", "healing is required" },
  mana = { "the well runs dry", "our power ebbs", "more is required" },
  back = { "we have returned", "the body returns" },
  brb = { "a pause. the will does not end", "we withdraw briefly" },
  afk = { "this vessel steps away", "the vessel will be unattended briefly" },
  wp = { "acceptable work", "the flesh performed adequately", "well executed" },
  yw = { "it required nothing", "service needs no thanks" },
  idk = { "it is not known to us", "the answer is not yet claimed" },
  agree = { "the will agrees", "so it is", "agreed" },
  maybe = { "perhaps. the will has not decided", "uncertain" },
  ofcourse = { "naturally", "it was always so" },
  noway = { "it will not be", "utterly refused" },
  really = { "is that so", "truly" },
  wow = { "...", "noted", "the will has witnessed this" },
  damn = { "a flaw", "a vexing setback" },
  ohno = { "this is ill-favored", "a complication" },
  stop = { "cease", "halt, vessel" },
  go = { "advance", "move, all of you", "no further delay" },
  attack = { "claim them", "take them, flesh and all", "destroy, then reclaim" },
  run = { "retreat, if you must", "flee, if you can" },
  whatever = { "it is of no consequence", "as it pleases you" },
  friend = { "vessel", "thrall", "kin-in-waiting" },
  friends = { "all present", "the gathered flesh", "every vessel here" },
  please = { "it is requested", "so it is asked" },
  wait = { "patience is required", "wait" },
  help = { "aid is required", "lend your service" },
  ready = { "we are prepared", "ready" },
  where = { "where do you stand", "report your position" },
  follow = { "follow. we lead", "come" },
  omw = { "we approach", "the body moves toward you" },
  inc = { "they come. prepare", "incoming, flesh" },
  sorry = { "an error is noted", "the fault is acknowledged" },
  wb = { "the vessel returns", "welcome back to service" },
  welcome = { "welcome to the fold", "you are received" },
  goodluck = { "the will does not deal in luck. proceed", "fortune changes nothing. proceed" },
  gtg = { "we are called elsewhere", "this vessel is needed elsewhere" },
  fight = { "to battle", "fight, and be of use" },
  why = { "why is asked", "state the reason" },
  what = { "speak", "what is it" },
  howlong = { "how long is required", "state how long this will take" },
  who = { "identify the one in question", "state the name" },
  anyone = { "is anyone present", "who remains" },
  thanks = { "your service is acknowledged", "we acknowledge your aid" },
}

local scourge = E.Compile(E.Everyday(everydayScourge, {
  { "hello there", scourgeHello, whole = true }, { "hello", scourgeHello, whole = true }, { "hi there", scourgeHello, whole = true }, { "hi", scourgeHello, whole = true }, { "hiya", scourgeHello, whole = true }, { "hey there", scourgeHello, whole = true }, { "hey", scourgeHello, whole = true }, { "howdy", scourgeHello, whole = true }, { "yo", scourgeHello, whole = true }, { "greetings", scourgeHello, whole = true }, { "hail", scourgeHello, whole = true }, { "ho", scourgeHello, whole = true }, { "well met", scourgeHello, whole = true },
  { "goodbye", scourgeBye, whole = true }, { "bye", scourgeBye, whole = true }, { "farewell", scourgeBye, whole = true }, { "see you later", scourgeBye, whole = true }, { "see you", scourgeBye, whole = true }, { "until next time", scourgeBye, whole = true }, { "cya", scourgeBye, whole = true },
  { "good morning", scourgeMorning, whole = true }, { "good day", scourgeMorning, whole = true }, { "good evening", scourgeEvening, whole = true }, { "good afternoon", scourgeEvening, whole = true }, { "good night", scourgeNight, whole = true },
  { "what news", scourgeWhatNews, whole = true }, { "how fare you", scourgeWhatNews, whole = true },
  { "how are you", scourgeHowAreYou, whole = true }, { "how are you today", scourgeHowAreYou, whole = true }, { "how are you doing", scourgeHowAreYou, whole = true }, { "how's it going", scourgeHowAreYou, whole = true },
  -- "what's up" -> "what is up" once E.Uncontract runs, so both forms are registered explicitly.
  { "what's up", scourgeWhatNews, whole = true }, { "what is up", scourgeWhatNews, whole = true },
  { "nice to meet you", scourgeNiceToMeet, whole = true }, { "pleased to meet you", scourgeNiceToMeet, whole = true },
  { "my name is", scourgeMyNameIs }, -- prefix rule, deliberately not whole = true
  { "idea", "notion" },
  { "i am", "we are" }, { "i will", "we will" }, { "i have", "we have" }, { "i was", "we were" },
  { "myself", "ourselves" }, { "mine", "ours" }, { "my", "our" }, { "me", "us" }, { "i", "we" },
}))

local scourgeStyles = {
  suggestive = { lead = { "the will commands.", "the will directs us." }, chance = 0.2 },
}
-- Question and exclamation tails need a punctuation boundary of their own:
-- E.ApplySentenceStyle's tail branch does not insert one, so these are appended by hand using
-- the same E.EndsWithMark idiom apothecarySpeech's closer uses below, rather than through
-- style.tail.
local scourgeQuestionTails = { "answer, vessel.", "speak plainly." }
local scourgeExclamationTails = { "so the will commands.", "it is already done." }

local scourgeOpeners = { "Hear.", "Attend.", "The will speaks.", "Mark this." }
local scourgeClosers = { "The will is one.", "Service is eternal.", "Flesh is temporary.", "So it is commanded." }

local function scourgeSpeech(text, ctx, kind)
  local s = E.Apply(text, E.Uncontract)
  s = E.Apply(s, scourge)
  -- a trailed-off "..." reply reads better without the comma the rest of the line still
  -- carries ("..., nice mount" -> "... nice mount"), same fix Cold.lua's applyTone uses.
  s = s:gsub("^(%.%.%.),%s*", "%1 ")
  if ctx.extras then s = E.ApplySentenceStyle(s, kind, scourgeStyles) end
  if ctx.extras then
    local tails = kind == "question" and scourgeQuestionTails or (kind == "exclamation" and scourgeExclamationTails or nil)
    if tails and math.random() < 0.2 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(tails)
    end
  end
  if ctx.extras then
    if math.random() < 0.3 then s = E.Pick(scourgeOpeners) .. " " .. s end
    if math.random() < 0.3 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(scourgeClosers)
    end
  end
  return s
end

-- lich: the haughty, grandiose, individual villain-overlord register, the opposite of
-- scourge's cold hive-mind "we/our/us" - a singular, proud "I/my/me", condescending toward
-- mortals. Pure word-swap + grammar, no phonetic mangling function and no pronoun
-- collectivization, unlike the voices above. Every canned reply is a complete, finished line
-- on its own (no `_tails` vocative mechanic), and greeting-style canned replies are gated
-- `whole = true` so they only replace a standalone clause, not a fragment inside a longer
-- sentence. Does not reuse E.Nicknames("undead"): that pass turns "human" into "Freshmeat",
-- which leans Forsaken/raw-material and doesn't fit a singular proud villain.
---------------------------------------------------------------------------
local lichHello = { "ah, a mortal approaches my domain", "rise. I permit this audience", "you stand before the deathless. how quaint", "well. someone still draws breath to greet me", "kneel not. I merely indulge your presence today" }
local lichBye = { "go. immortality does not wait on farewells", "flee back to your short little life", "until I will it otherwise, you are dismissed", "run along. eternity has no patience for goodbyes", "depart. I have conquered more pressing matters" }
local lichMorning, lichEvening, lichNight = { "another dawn you were fortunate to see", "morning again. I have not slept in centuries, nor needed to" }, { "the evening suits me. darkness flatters the deathless", "evening falls. I merely allow it" }, { "sleep well, mortal. I shall still be here come morning", "rest. I shall outlast the night" }
local lichWhatNews = { "report to me. I am listening for now", "speak your news. I may find it worthy", "tell me something worthy of my attention", "what troubles you reaches my ears eventually anyway" }
local lichHowAreYou = { "magnificent as ever. And you", "I have never been better. I am incapable of being otherwise", "death agreed with me centuries ago", "flawless, as always. your turn, mortal" }
local lichNiceToMeet = { "a new mortal to remember, however briefly", "how charming. I shall try to recall your name", "noted. you are now acquainted with greatness", "delighted, in the manner the deathless allow themselves" }
-- Prefix rule, not a whole-clause reply: "my name is Arthas" keeps "Arthas" attached after the
-- chosen prefix. Unlike the other voices' "my name is" rules, this one is only applied when a
-- name actually follows the trigger (see lichSpeech below) - a bare "my name is" would leave a
-- prefix like "I permit you to call me" dangling with nothing to introduce.
local lichMyNameIs = { "they once called me", "in my former life I answered to", "history remembers me as", "I permit you to call me", "lesser tongues once knew me as" }

-- Everyday replies in this voice's own idiom; E.Everyday maps them onto the common triggers
-- (yes/no, lol, brb, gg, heal me, wait...) and the lexicon's neutral forms of them.
local everydayLich = {
  yes = { "indeed", "obviously, yes", "it is as I say" },
  no = { "no. I have decided", "certainly not", "I think not, mortal" },
  ok = { "very well. I allow it", "so be it, as it must be", "granted" },
  nice = { "how charming", "delightful, by mortal standards", "acceptable, I admit" },
  laugh = { "*a low, amused laugh*", "how amusing you are", "*I permit myself a smile*" },
  careful = { "do be careful, little mortal", "mind yourself. I would hate to lose an audience", "tread carefully. I am watching" },
  behind = { "something stands behind you", "turn around, mortal" },
  heal = { "mend me, and be quick about it", "I require healing. See to it", "tend to me, if you would be so devoted" },
  mana = { "my power wanes. Attend to it", "I am momentarily diminished" },
  back = { "I have returned, as I always do", "behold, I am back" },
  brb = { "I shall return. I always do", "a brief absence. do not grow comfortable" },
  afk = { "I am stepping away. Mortal matters can wait", "attend yourselves a moment. I shall return" },
  wp = { "adequately done", "well fought, for a mortal", "passable, truly" },
  yw = { "you are welcome, as expected", "of course I helped. I am magnificent" },
  idk = { "even I do not trouble myself with that", "a trivial question, and still unanswered" },
  agree = { "naturally, I agree", "as I already knew", "correct, as ever" },
  maybe = { "perhaps, if it amuses me", "I shall decide in time" },
  ofcourse = { "as I would expect", "naturally, as always" },
  noway = { "never. I forbid it", "absolutely not" },
  really = { "is that so", "truly? how quaint" },
  wow = { "how unexpectedly grand", "how delightfully surprising" },
  damn = { "how irritating, briefly", "a minor inconvenience" },
  ohno = { "how unfortunate for you", "this bodes poorly, for someone" },
  stop = { "cease, mortal", "enough of that" },
  go = { "proceed. I am watching", "onward. I shall observe" },
  attack = { "destroy them. I shall watch with interest", "strike. I find this entertaining" },
  run = { "flee if you must. I will remain", "run along, little mortal" },
  whatever = { "it hardly concerns me", "as you like. It changes nothing" },
  friend = { "supplicant", "loyal mortal", "favored one" },
  friends = { "my chosen few", "those I tolerate", "the gathered mortals" },
  please = { "I request it", "do this at my request" },
  wait = { "patience, mortal. I have eternity", "wait. I seldom do" },
  help = { "assist me, and be grateful for the opportunity", "lend aid. I shall remember it" },
  ready = { "I am always ready", "prepared, as ever" },
  where = { "where have you wandered", "where do you stand, mortal" },
  follow = { "follow, if you can keep pace", "walk behind me" },
  omw = { "I am coming. Patience, mortal", "I approach, as befits royalty" },
  inc = { "they come. how exciting", "incoming. finally, some entertainment" },
  sorry = { "I rarely apologize, but very well", "an oversight, nothing more" },
  wb = { "welcome back to my presence", "ah, you return" },
  welcome = { "welcome to my domain, mortal", "enter. I allow it" },
  goodluck = { "may fortune favor you, mortal", "I wish you the fortune you require" },
  gtg = { "I am needed elsewhere, as always", "duties call, even for the deathless" },
  fight = { "to battle. I shall enjoy this", "fight. I will be watching closely" },
  why = { "why indeed", "a fair question, for a mortal" },
  what = { "what is it now", "speak plainly, mortal" },
  howlong = { "how long must I wait", "how much longer must I wait, mortal" },
  who = { "who is the one in question", "name the one in question" },
  anyone = { "is anyone else present", "who else dares approach" },
  thanks = { "you have earned my regard", "a rare acknowledgment from me", "you have my rare gratitude" },
}

local lich = E.Compile(E.Everyday(everydayLich, {
  { "hello there", lichHello, whole = true }, { "hello", lichHello, whole = true }, { "hi there", lichHello, whole = true }, { "hi", lichHello, whole = true }, { "hiya", lichHello, whole = true }, { "hey there", lichHello, whole = true }, { "hey", lichHello, whole = true }, { "howdy", lichHello, whole = true }, { "yo", lichHello, whole = true }, { "greetings", lichHello, whole = true }, { "hail", lichHello, whole = true }, { "ho", lichHello, whole = true }, { "well met", lichHello, whole = true },
  { "goodbye", lichBye, whole = true }, { "bye", lichBye, whole = true }, { "farewell", lichBye, whole = true }, { "see you later", lichBye, whole = true }, { "see you", lichBye, whole = true }, { "until next time", lichBye, whole = true }, { "cya", lichBye, whole = true },
  { "good morning", lichMorning, whole = true }, { "good day", lichMorning, whole = true }, { "good evening", lichEvening, whole = true }, { "good afternoon", lichEvening, whole = true }, { "good night", lichNight, whole = true },
  { "what news", lichWhatNews, whole = true }, { "how fare you", lichWhatNews, whole = true },
  { "how are you", lichHowAreYou, whole = true }, { "how are you today", lichHowAreYou, whole = true }, { "how are you doing", lichHowAreYou, whole = true }, { "how's it going", lichHowAreYou, whole = true }, { "how is it going", lichHowAreYou, whole = true },
  -- "what's up" -> "what is up" once E.Uncontract runs, so both forms are registered explicitly.
  { "what's up", lichWhatNews, whole = true }, { "what is up", lichWhatNews, whole = true },
  { "nice to meet you", lichNiceToMeet, whole = true }, { "pleased to meet you", lichNiceToMeet, whole = true },
  -- These two intentionally duplicate triggers the generated everyday "who"/"ready" groups
  -- already produce and must precede them: the generated "who are you" reply asks the
  -- listener's identity (reversed) and "are we ready" is a question the generated "ready"
  -- reply answers as a flat statement. Both win the equal-length tie by array order.
  { "who are you", { "who stands before me", "give me your name" }, whole = true },
  { "are we ready", { "are you prepared to proceed", "is everything prepared" }, whole = true },
}))
-- "my name is" is compiled separately so lichSpeech can skip it entirely when no name follows.
local lichMyNameIsRule = E.Compile({ { "my name is", lichMyNameIs } })

local lichExclamationTails = { "how magnificent of me.", "I do so enjoy this." }

local lichOpeners = { "Behold.", "Attend me.", "I speak, mortal.", "Hear this, and be grateful." }
local lichClosers = { "I am magnificent after all.", "Such is the nature of the deathless.", "Mortality is such a limitation.", "I remain superior as ever." }

local function lichSpeech(text, ctx, kind)
  local s = E.Apply(text, E.Uncontract)
  -- Only rewrite "my name is" when a name actually follows it; a bare "my name is" is left
  -- unchanged rather than producing an unfinished prefix like "I permit you to call me".
  if s:lower():find("my name is%s+%S") then
    s = E.Apply(s, lichMyNameIsRule)
  end
  s = E.Apply(s, lich)
  -- a trailed-off "..." reply reads better without the comma the rest of the line still
  -- carries ("..., nice mount" -> "... nice mount"), same fix Cold.lua's applyTone uses.
  s = s:gsub("^(%.%.%.),%s*", "%1 ")
  -- Hand-applied exclamation tail: E.ApplySentenceStyle's tail branch does not insert a
  -- boundary mark of its own, so this checks E.EndsWithMark itself, same idiom scourgeSpeech's
  -- tail branch uses above. No question/suggestive leads: a canned reply's own syntax cannot
  -- safely be distinguished from the original text's, so none are attempted here.
  if ctx.extras and kind == "exclamation" and math.random() < 0.25 then
    if not E.EndsWithMark(s) then s = s .. "." end
    s = s .. " " .. E.Pick(lichExclamationTails)
  end
  if ctx.extras then
    if math.random() < 0.3 then s = E.Pick(lichOpeners) .. " " .. s end
    if math.random() < 0.3 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(lichClosers)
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
  levels = { "light", "heavy", "apothecary", "scourge", "lich" },
  levelNotes = { normal = "Locked jaw", thick = "Gutterspeak (clicks and clacks)", apothecary = "Royal Apothecary Society", scourge = "Scourge thrall-speech (hive-mind)", lich = "Lich: haughty overlord" },
  translate = function(text, level, ctx)
    local kind = E.SentenceType(text)
    local s
    if level == "heavy" then s = thickSpeech(text, ctx, kind)
    elseif level == "apothecary" then s = apothecarySpeech(text, ctx, kind)
    elseif level == "scourge" then s = scourgeSpeech(text, ctx, kind)
    elseif level == "lich" then s = lichSpeech(text, ctx, kind)
    else s = normalSpeech(text, ctx, kind) end
    if ctx.targetGender then s = E.AddressForTarget(s, ctx.targetGender, genderSwaps) end
    return s
  end,
})
