-- Bear form: third person only, cave-man speech.
-- No articles, no is/are/am/was/were/be, no plurals, no adverbs. Everyone else is a cub.
local _, ns = ...
local E = ns.Loom

local phrases = E.Compile({
  -- bear refers to itself in the third person
  { "i am", "bear" }, { "i will", "bear will" }, { "i have", "bear" }, { "i would", "bear would" },
  { "i", "bear" }, { "me", "bear" }, { "my", "bear's" }, { "mine", "bear's" }, { "myself", "bear self" },
  { "we", "bear and cub" }, { "us", "bear and cub" }, { "our", "bear and cub's" }, { "ours", "bear and cub's" },
  { "ourselves", "bear and cub self" },
  -- everyone else is a cub
  { "you", "cub" }, { "your", "cub's" }, { "yours", "cub's" }, { "yourself", "cub self" },
  { "he", "cub" }, { "she", "cub" }, { "him", "cub" }, { "her", "cub's" }, { "his", "cub's" },
  { "hers", "cub's" }, { "himself", "cub self" }, { "herself", "cub self" },
  { "they", "cubs" }, { "them", "cubs" }, { "their", "cubs'" }, { "theirs", "cubs'" },
  { "friends", "cub" }, { "friend", "cub" }, { "buddy", "cub" }, { "dude", "cub" }, { "guys", "cub" },
  { "people", "cubs" }, { "everyone", "everybear" }, { "everybody", "everybear" },
  { "anyone", "anybear" }, { "anybody", "anybear" }, { "someone", "somebear" }, { "somebody", "somebear" },
  { "no one", "nobear" }, { "noone", "nobear" }, { "nobody", "nobear" }, { "nothing", "nobear" },
  { "hello", "hrrm, hello" },
})

-- Words the caveman drops entirely.
local dropped = {
  a = true, an = true, the = true, is = true, are = true, am = true, was = true, were = true,
  be = true, been = true, being = true,
  very = true, really = true, quite = true, just = true, actually = true, basically = true,
  totally = true, simply = true, literally = true, definitely = true, absolutely = true,
}

-- Words that look plural (-s) or like adverbs (-ly) but must stay as they are.
local keep = {
  this = true, his = true, hers = true, its = true, ours = true, yours = true, was = true, has = true,
  does = true, yes = true, always = true, perhaps = true, sometimes = true, besides = true, towards = true,
  news = true, gas = true, lens = true, cubs = true, bears = true, us = true, as = true, is = true,
  only = true, family = true, early = true, reply = true, apply = true, supply = true, ally = true,
  holy = true, ugly = true, belly = true, daily = true, lonely = true, friendly = true, lovely = true,
  silly = true, likely = true, unlikely = true, jelly = true, bully = true, rally = true, assembly = true,
  july = true, italy = true, fly = true, lily = true, butterfly = true, anomaly = true,
}

local function simple(w)
  if w:find("'") then return nil end
  local lw = w:lower()
  if dropped[lw] then return "" end
  if keep[lw] or #lw <= 3 then return nil end
  if #lw > 4 and lw:sub(-2) == "ly" then return "" end
  if lw:find("ss$") or lw:find("us$") or lw:find("is$") then return nil end
  local stem
  if lw:find("ies$") and #lw > 4 then stem = w:sub(1, -4) .. (w:sub(-3, -3):find("%u") and "Y" or "y")
  elseif lw:find("lves$") then stem = w:sub(1, -4) .. "f"
  elseif lw:find("wives$") or lw:find("knives$") then stem = w:sub(1, -4) .. "fe"
  elseif lw:find("[sxz]es$") or lw:find("[cs]hes$") or lw:find("oes$") then stem = w:sub(1, -3)
  elseif lw:find("s$") then stem = w:sub(1, -2) end
  return stem
end

local closers = { "Rawr.", "Grrr.", "*growl*", "Bear strong.", "Bear say.", "Hrrm." }
local openers = { "Hrrm.", "Grr.", "Rawr." }

ns.RegisterVoice({
  key = "bear", label = "Bear form", raceTokens = {}, levels = { "normal" },
  translate = function(text, _, ctx)
    local s = E.Apply(text, E.Uncontract)
    s = E.Apply(s, phrases)
    s = E.MapWords(s, simple)
    s = E.Tidy(s)
    if ctx.extras then
      if math.random() < 0.2 then s = E.Pick(openers) .. " " .. s end
      if math.random() < 0.4 then
        if not E.EndsWithMark(s) then s = s .. "." end
        s = s .. " " .. E.Pick(closers)
      end
    end
    return s
  end,
})
