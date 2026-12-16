-- Forsaken. Three ways of speaking:
--   normal       - locked jaw: the vowels come out squeezed ("Thenk yuu, thet's e fine blessing. Nngh.")
--   thick        - Gutterspeak: no tongue, no jaw, only bone and breath. Clicks and clacks replace the tongue's
--                  consonants, articles vanish, and a small vocabulary of its own takes over.
--   apothecary   - Royal Apothecary Society: precise, courteous, faintly sinister; the s hisses.
-- Gutterspeak's vocabulary here is invented for this addon: edit the `lexicon` list to taste.
local _, ns = ...
local E = ns.Engine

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

local function normalSpeech(text, ctx)
  local s = E.MapWords(text, jaw)
  if ctx.extras then
    if math.random() < 0.3 then s = stutter(s) end
    if math.random() < 0.7 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(strains)
    end
  end
  return s
end

---------------------------------------------------------------------------
-- thick: Gutterspeak
---------------------------------------------------------------------------
local lexicon = E.Compile({
  { "hello", "Tka-ki" }, { "hi", "Tka-ki" }, { "greetings", "Tka-ki" }, { "goodbye", "Kla-ckek" },
  { "farewell", "Kla-ckek" }, { "yes", "kik" }, { "no", "klak" }, { "thank you", "ck-ckuk" }, { "thanks", "ck-ckuk" },
  { "friend", "kl-tkak" }, { "i", "ki" }, { "me", "ki" }, { "you", "ku" }, { "we", "ki-ku" },
  { "dead", "klak-tk" }, { "death", "klak-tk" }, { "life", "ckuk" }, { "alive", "ckuk" },
  { "the", "" }, { "a", "" }, { "an", "" }, { "is", "" }, { "are", "" }, { "am", "" },
  { "forsaken", "Forsaken" }, { "lich king", "Kl-ckik Kikng" },
})

local clicks = { "*click*", "*clack*", "*clickety-clack*", "*tk-tk*", "*rattle*", "*clack-clack*" }

-- Tongue and jaw sounds become clicks; lips and the rest are bone against bone.
local function gutter(w)
  local lw = w:lower()
  local out, i, n = {}, 1, #lw
  local prev
  while i <= n do
    local c2, c = lw:sub(i, i + 1), lw:sub(i, i)
    local rep, len
    if c2 == "th" then rep, len = "tk", 2
    elseif c2 == "sh" or c2 == "ch" then rep, len = "ck", 2
    elseif c2 == "ph" then rep, len = "pk", 2
    elseif c == "t" or c == "d" then rep, len = "tk", 1
    elseif c == "s" or c == "z" or (c == "c" and lw:sub(i + 1, i + 1):find("[eiy]")) then rep, len = "ck", 1
    elseif c == "l" or c == "r" then rep, len = "kl", 1
    elseif c == "n" or c == "m" then rep, len = "nk", 1
    elseif c == "f" or c == "v" or c == "p" or c == "b" then rep, len = "pk", 1
    elseif c == "w" or c == "y" then rep, len = "u", 1
    elseif c == "j" or c == "g" then rep, len = "gk", 1
    elseif c == "k" and prev and prev:sub(-1) == "k" then rep, len = "", 1
    elseif c == "'" then rep, len = "", 1
    else rep, len = c, 1 end
    if rep ~= prev or rep:find("^[aeiou]$") then out[#out + 1] = rep end
    prev = rep
    i = i + len
  end
  local r = table.concat(out)
  if r == "" then return w end
  if #w > 1 and w == w:upper() then return r:upper() end
  if w:find("^%u") then r = r:sub(1, 1):upper() .. r:sub(2) end
  return r
end

local function thickSpeech(text, ctx)
  local s = E.Apply(text, lexicon)
  s = E.MapWords(s, function(w)
    -- lexicon words already contain k/c clicks and dashes; leave anything that has no vowel+tongue sounds alone
    if w:find("^[Kk][a-z]*%-") then return nil end
    return gutter(w)
  end)
  if ctx.extras then
    if math.random() < 0.5 then
      local spots = {}
      for a, b in s:gmatch("()[,%.!%?]+%s+()") do spots[#spots + 1] = b end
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
local apothecary = E.Compile({
  { "hello there", "ah, welcome" }, { "hello", "ah, welcome" }, { "hi", "ah, welcome" }, { "hey", "ah, welcome" },
  { "goodbye", "do try not to expire before we meet again" }, { "farewell", "until our next consultation" },
  { "yes", "yesss" }, { "no", "I think not" }, { "thank you", "most kind" }, { "thanks", "most kind" },
  { "please", "if you would be so kind" }, { "sorry", "my regrets" },
  { "friend", "colleague" }, { "friends", "colleagues" }, { "enemy", "test subject" }, { "enemies", "test subjects" },
  { "people", "subjects", chance = 0.5 }, { "kill", "dispatch" }, { "die", "expire" }, { "dies", "expires" },
  { "dead", "deceased" }, { "sick", "afflicted" }, { "medicine", "remedy" }, { "poison", "tincture" },
  { "plague", "the Blight" }, { "fascinating", "fascinating" }, { "great", "splendid" }, { "awesome", "marvelous" },
  { "idea", "hypothesis" }, { "try", "attempt" }, { "wait", "be patient" },
})

local hissWords = function(w)
  if #w > 3 and math.random() < 0.12 and w:find("s", 2, true) and not w:find("ss", 1, true) then
    local at = w:match("^.*()s")
    return w:sub(1, at) .. w:sub(at)
  end
end

local openers = { "Ah.", "Mmm.", "Fascinating.", "Splendid." }
local closers = { "How fascinating.", "For science.", "Marvelous.", "The Dark Lady watches." }

local function apothecarySpeech(text, ctx)
  local s = E.Apply(text, E.Uncontract)
  s = E.Apply(s, apothecary)
  s = E.MapWords(s, hissWords)
  if ctx.extras then
    if math.random() < 0.3 and not s:lower():find("^ah") then s = E.Pick(openers) .. " " .. s end
    if math.random() < 0.3 then
      if not E.EndsWithMark(s) then s = s .. "." end
      s = s .. " " .. E.Pick(closers)
    end
  end
  return s
end

ns.RegisterRace({
  key = "undead", label = "Undead", raceTokens = { "Scourge", "Undead" },
  levels = { "normal", "thick", "apothecary" },
  levelNotes = { normal = "Locked jaw", thick = "Gutterspeak (clicks and clacks)", apothecary = "Royal Apothecary Society" },
  translate = function(text, level, ctx)
    if level == "thick" then return thickSpeech(text, ctx) end
    if level == "apothecary" then return apothecarySpeech(text, ctx) end
    return normalSpeech(text, ctx)
  end,
})
