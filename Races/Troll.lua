-- Darkspear Troll: th -> d/t, "da", -in', "be", "mon". Thick: full Darkspear.
local _, ns = ...
local E = ns.Engine

local normal = E.Compile({
  { "thank you", "tank ya" }, { "thanks", "tanks" }, { "the", "da" }, { "that", "dat" }, { "this", "dis" },
  { "they", "dey" }, { "them", "dem" }, { "those", "dem" }, { "these", "dese" }, { "their", "dey" },
  { "there", "dere" }, { "then", "den" }, { "than", "dan" }, { "with", "wit'" }, { "without", "witout" },
  { "you're", "ya be" }, { "you are", "ya be" }, { "it's", "it be" }, { "that's", "dat be" },
  { "what's", "what be" }, { "yourself", "yaself" }, { "myself", "meself" },
  { "you", "ya" }, { "your", "ya" }, { "nothing", "nuttin'" }, { "something", "somethin'" },
  { "anything", "anyting" }, { "everything", "everyting" }, { "someone", "somebody" },
  { "going to", "gonna" }, { "want to", "wanna" }, { "got to", "gotta" }, { "have to", "gotta" },
  { "out of", "outta" }, { "kind of", "kinda" }, { "really", "real" }, { "hello", { "hey", "ey" } },
  { "hi", { "hey", "ey" } }, { "isn't", "ain't" }, { "aren't", "ain't" }, { "doesn't", "don't" },
})

local thick = E.Compile({
  { "thank you so much", "tank ya plenty" }, { "thank you very much", "tank ya plenty" },
  { "i'm", "me be" }, { "i am", "me be" }, { "i'll", "me gonna" }, { "i've", "me" }, { "i", "me" },
  { "my", "me" }, { "was", "be" }, { "were", "be" }, { "is", "be" }, { "are", "be" }, { "am", "be" },
  { "yes", { "yah", "yah, mon" } }, { "very", "real" }, { "before", "'fore" }, { "and", "an'" },
  { "of", "o'" }, { "little", "lil'" }, { "small", "lil'" }, { "friend", "bruddah" }, { "friends", "bruddahs" },
  { "brother", "bruddah" }, { "sister", "sistah" }, { "drink", "grog" }, { "ale", "grog" },
  { "should", "oughta" }, { "to", "ta", chance = 0.7 }, { "for", "fa", chance = 0.7 },
  { "humans", "pinkskins" }, { "human", "pinkskin" },
})

local tags = { ", mon", ", mon", ", ya know" }
local closers = {
  thanks = { "Good juju.", "Da loa bless ya." }, fight = { "Da spirits be wit' us.", "Bwonsamdi be waitin' fa dem." },
  any = { "Da loa be watchin'.", "Dat be strong juju.", "Da spirits be tellin' me so." },
}
local openers = { "Ey!", "Ooh!", "Heh." }

local function dropGs(w)
  local stem, plural = w:match("^(%a-)ing(s?)$")
  if stem and stem:find("[aeiouyAEIOUY]") and w:lower() ~= "taing" then return stem .. "in'" .. plural end
end

local function thWords(w)
  local lw = w:lower()
  if lw:find("^th%a") and not lw:find("^thr") then
    return (w:gsub("^(%u?)[tT][hH]", function(c) return c == "" and "t" or "T" end))
  end
end

ns.RegisterRace({
  key = "troll", label = "Troll", raceTokens = { "Troll" }, levels = { "normal", "thick" },
  translate = function(text, level, ctx)
    local s = text
    if level == "thick" then s = E.Apply(s, thick) end
    s = E.Apply(s, normal)
    s = E.MapWords(s, function(w) return dropGs(w) or thWords(w) end)
    s = E.Tidy(s)
    if ctx.extras then
      if math.random() < (level == "thick" and 0.65 or 0.5) and not s:lower():find("mon") then
        local tag = E.Pick(tags)
        local body, mark = s:match("^(.-)([%.!%?]*)$")
        s = body .. tag .. (mark ~= "" and mark or ".")
      end
      if level == "thick" and math.random() < 0.3 then
        local l = s:lower()
        local k = (l:find("tank") or l:find("good")) and "thanks" or (l:find("fight") or l:find("kill")) and "fight" or "any"
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(closers[k])
      end
      if level == "thick" and math.random() < 0.25 then s = E.Pick(openers) .. " " .. s end
    end
    return s
  end,
})
