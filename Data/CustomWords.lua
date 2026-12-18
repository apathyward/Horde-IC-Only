-- Player-defined word/phrase substitutions, created and managed in the settings panel.
-- Stored account-wide in HighkeyRoleplayDB.custom (shared by every character), which survives addon
-- updates since ns.GetAccountDB() only fills in keys that are missing (see Data/Settings.lua's fill()).
--
-- The category controls *where* an entry fires, not just how it is labeled:
--   race        - only while the active voice is a race voice (Orc, Troll, Tauren, Undead, Skyborne)
--   class       - only while the active voice is a class voice (Warrior, Paladin, Hunter, ...)
--   nickname    - only while the active voice is a form voice (Bear, Cat, Chicken, Walrus, Ghost Wolf)
--   personality - only while the active voice is a personality voice (Flirty, Aggressive, Cutesy, ...)
--   ooc         - only on a line wrapped in parentheses, which the addon otherwise leaves untouched
--   other       - always, regardless of voice or in-/out-of-character state
local _, ns = ...
local E = ns.Loom

local MAX_CUSTOM = 100

ns.CustomCategories = { "race", "class", "nickname", "personality", "ooc", "other" }
ns.CustomCategoryLabels = {
  race = "Race voice", class = "Class voice", nickname = "Form voice (nickname)",
  personality = "Personality voice", ooc = "OOC only (in parentheses)", other = "Always, any voice",
}

local categorySet = {}
for _, c in ipairs(ns.CustomCategories) do categorySet[c] = true end

local function store()
  local d = ns.GetAccountDB()
  d.custom = d.custom or {}
  d.custom.list = d.custom.list or {}
  d.custom.nextId = d.custom.nextId or 1
  return d.custom
end

local function trim(s) return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")) end

local compiledByCategory = {}
local function invalidate() compiledByCategory = {} end

local function compiledFor(category)
  if not compiledByCategory[category] then
    local rules = {}
    for _, e in ipairs(store().list) do
      if e.category == category then rules[#rules + 1] = { e.from, e.to } end
    end
    compiledByCategory[category] = E.Compile(rules)
  end
  return compiledByCategory[category]
end

-- Adds a substitution. Returns true, id on success, or false, reason on failure.
function ns.AddCustomWord(from, to, category)
  from, to = trim(from), trim(to)
  category = category or "other"
  if from == "" then return false, "Enter a word or phrase to replace." end
  if to == "" then return false, "Enter what to replace it with." end
  if not categorySet[category] then return false, "Unknown category." end
  local c = store()
  if #c.list >= MAX_CUSTOM then
    return false, ("You've reached the limit of %d custom entries."):format(MAX_CUSTOM)
  end
  for _, e in ipairs(c.list) do
    if e.category == category and e.from:lower() == from:lower() then
      return false, "That word is already in your list for this category."
    end
  end
  local id = c.nextId
  c.nextId = id + 1
  c.list[#c.list + 1] = { id = id, from = from, to = to, category = category }
  invalidate()
  return true, id
end

-- Removes a substitution by id. Returns true if something was removed.
function ns.RemoveCustomWord(id)
  local c = store()
  for i, e in ipairs(c.list) do
    if e.id == id then
      table.remove(c.list, i)
      invalidate()
      return true
    end
  end
  return false
end

-- All custom entries, in the order they were added.
function ns.ListCustomWords()
  return store().list
end

-- A voice's kind maps to the matching custom-word category for in-character text.
local kindCategory = { race = "race", class = "class", form = "nickname", personality = "personality" }

-- Applied to in-character text: "other" always, plus whichever of race/class/nickname/personality
-- matches the active voice's kind. `saved` stashes each match (see E.Apply) so later passes
-- (global lexicon, the voice's own word-swap tables) cannot re-match or override it.
function ns.ApplyCustomByKind(text, voiceKey, saved)
  text = E.Apply(text, compiledFor("other"), saved)
  local kind = ns.VoiceKind and ns.VoiceKind(voiceKey)
  local cat = kind and kindCategory[kind]
  if cat then text = E.Apply(text, compiledFor(cat), saved) end
  return text
end

-- Applied to lines the addon otherwise leaves alone because they are wrapped in parentheses
-- (out-of-character asides); only "ooc" category words ever touch these.
function ns.ApplyCustomOoc(text)
  return E.Apply(text, compiledFor("ooc"))
end
