-- Merge /rpmaxxer export blocks into a review report.
-- Usage: lua5.1 tools/ingest.lua [--min N] export1.txt export2.txt ...
-- Each file counts as one submitter. Words already in a lexicon or in tools/common_words.txt are dropped.
-- Writes community/report.md (candidate slang plus flagged lines). A person then turns the useful ones into lexicon rules.
local minSubmitters = 1
local files = {}
local i = 1
while arg[i] do
  if arg[i] == "--min" then minSubmitters = tonumber(arg[i + 1]) or 1; i = i + 2
  else files[#files + 1] = arg[i]; i = i + 1 end
end
if #files == 0 then io.stderr:write("usage: lua5.1 tools/ingest.lua [--min N] export.txt ...\n"); os.exit(1) end

local known = {}
local function addWords(s) for w in s:lower():gmatch("[%a']+") do known[w] = true end end

local function listDir(dir)
  local p = io.popen('ls "' .. dir .. '" 2>/dev/null')
  local out = {}
  if p then for l in p:lines() do out[#out + 1] = dir .. "/" .. l end p:close() end
  return out
end

for _, path in ipairs(listDir("Lexicon")) do
  local fh = io.open(path)
  if fh then
    for line in fh:lines() do
      for phrase in line:gmatch('{%s*"([^"]+)"') do addWords(phrase) end
    end
    fh:close()
  end
end
local common = io.open("tools/common_words.txt")
if common then for l in common:lines() do addWords(l) end common:close() end

local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

local totals, people, flags = {}, {}, {}
for _, path in ipairs(files) do
  local fh = assert(io.open(path))
  local seenHere = {}
  for line in fh:lines() do
    local w, n = line:match("^w ([%a']+) (%d+)%s*$")
    if w and not known[w] then
      totals[w] = (totals[w] or 0) + tonumber(n)
      if not seenHere[w] then seenHere[w] = true; people[w] = (people[w] or 0) + 1 end
    end
    local voice, src, out, note = line:match("^f ([^|]*)|([^|]*)|([^|]*)|([^|]*)$")
    if voice then flags[#flags + 1] = { voice = trim(voice), src = trim(src), out = trim(out), note = trim(note) } end
  end
  fh:close()
end

local list = {}
for w, n in pairs(totals) do if people[w] >= minSubmitters then list[#list + 1] = { w, n, people[w] } end end
table.sort(list, function(a, b)
  if a[3] ~= b[3] then return a[3] > b[3] end
  if a[2] ~= b[2] then return a[2] > b[2] end
  return a[1] < b[1]
end)

os.execute("mkdir -p community")
local out = assert(io.open("community/report.md", "w"))
out:write("# Community report\n\n")
out:write(("%d submission file(s). Candidate words are not in any lexicon or the common word list.\n\n"):format(#files))
out:write("## Candidate words\n\n| word | players | uses |\n|---|---|---|\n")
for k = 1, math.min(#list, 100) do out:write(("| %s | %d | %d |\n"):format(list[k][1], list[k][3], list[k][2])) end
out:write("\n## Flagged translations\n\n")
if #flags == 0 then out:write("None.\n") end
for _, f in ipairs(flags) do
  out:write(("- **%s**: `%s` became `%s`%s\n"):format(f.voice, f.src, f.out, f.note ~= "" and (" (" .. f.note .. ")") or ""))
end
out:close()
print(("report: %d candidate words, %d flagged lines -> community/report.md"):format(#list, #flags))
