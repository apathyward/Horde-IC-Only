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

-- A few common sayings get swapped whole before the jaw mangles them further.
local commonNormal = E.Compile({
  { "how are you", { "still standing, and you", "nngh, still upright" } },
  { "how are you today", "still standing today" }, { "how are you doing", "still standing" },
  { "how's it going", "still standing" }, { "what's up", "what news from the grave" },
  { "nice to meet you", "welcome to the ranks of the dead" },
  { "pleased to meet you", "welcome to the ranks of the dead" }, { "my name is", "they used to call me" },
})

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
  local t = E.Apply(text, commonNormal)
  t = E.Apply(t, E.Nicknames("undead"))
  -- only some longer words get squeezed, so the line stays easy to read
  local s = E.MapWords(t, function(w)
    if #w >= 4 and math.random() < 0.22 then return jaw(w) end
  end)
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
-- Words stay recognisable. Connecting words are dropped, "I" becomes "me", and the first and last
-- tongue stop in a word (t, d, th) is struck against the teeth: t -> tk, d -> dk.
---------------------------------------------------------------------------
local clipped = E.Compile({
  { "hello", "tk, hello" }, { "hi", "tk, hi" }, { "goodbye", "farewell, tk" },
  { "how are you", "still standing" }, { "how are you today", "still standing" },
  { "how are you doing", "still standing" }, { "how's it going", "still standing" },
  { "what's up", "what news" }, { "nice to meet you", "welcome, tk" }, { "pleased to meet you", "welcome, tk" },
  { "my name is", "they called me" },
  { "i am", "me" }, { "i'm", "me" }, { "i", "me" }, { "my", "me" }, { "we are", "we" },
  { "the", "" }, { "a", "" }, { "an", "" }, { "is", "" }, { "are", "" }, { "am", "" }, { "was", "" },
  { "were", "" }, { "to", "" }, { "of", "" },
})

local clicks = { "*click*", "*clack*", "*clickety-clack*", "*tk-tk*", "*rattle*", "*clack-clack*" }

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

local function thickSpeech(text, ctx)
  local s = E.Apply(E.Apply(text, E.Uncontract), clipped)
  s = E.Apply(s, E.Nicknames("undead"))
  -- no lips or tongue: the vowels flatten on longer words as well as the clicks
  s = E.MapWords(s, function(w)
    if #w >= 5 and #w <= 7 and math.random() < 0.3 then return jaw(w) end
  end)
  s = E.MapWords(s, gutter)
  s = s:gsub("%s%s+", " ")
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
local apothecary = E.Compile({
  { "hello there", "ah, welcome" }, { "hello", "ah, welcome" }, { "hi", "ah, welcome" }, { "hey", "ah, welcome" },
  { "goodbye", "do try not to expire before we meet again" }, { "farewell", "until our next consultation" },
  { "yes", "yesss" }, { "no problem", "no trouble at all" }, { "no", "I think not" }, { "thank you", "most kind" }, { "thanks", "most kind" },
  { "please", "if you would be so kind" }, { "sorry", "my regrets" },
  { "how are you", { "and how are your humors today", "I trust you are in good health" } },
  { "how are you today", "I trust you are in good health today" }, { "how are you doing", "how fare your humors" },
  { "how's it going", "how fare your humors" }, { "what's up", "what experiments occupy you" },
  { "nice to meet you", "a pleasure, colleague" }, { "pleased to meet you", "a pleasure, colleague" },
  { "my name is", "I go by the name" },
  { "friend", "colleague" }, { "friends", "colleagues" }, { "enemy", "test subject" }, { "enemies", "test subjects" },
  { "people", "subjects", chance = 0.5 }, { "kill", "dispatch" }, { "die", "expire" }, { "dies", "expires" },
  { "dead", "deceased" }, { "sick", "afflicted" }, { "medicine", "remedy" }, { "poison", "tincture" },
  { "plague", "the Blight" }, { "great", "splendid" }, { "awesome", "marvelous" },
  { "idea", "hypothesis" }, { "try", "attempt" }, { "wait", "be patient" },
})

local function hissWords(w)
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
  s = E.Apply(s, E.Nicknames("undead"))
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

ns.RegisterVoice({
  key = "undead", label = "Undead", raceTokens = { "Scourge", "Undead" },
  levels = { "normal", "thick", "apothecary" },
  levelNotes = { normal = "Locked jaw", thick = "Gutterspeak (clicks and clacks)", apothecary = "Royal Apothecary Society" },
  translate = function(text, level, ctx)
    if level == "thick" then return thickSpeech(text, ctx) end
    if level == "apothecary" then return apothecarySpeech(text, ctx) end
    return normalSpeech(text, ctx)
  end,
})
