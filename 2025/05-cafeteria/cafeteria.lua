-- read args
local file = nil

for i, v in ipairs(arg) do
  -- read filename
  if v == '-i' then
    file = io.open(arg[i+1], 'r')
  end
end


-- read file
local intervals = {}
local ids = {}
local empty_line_passed = false

for line in file:lines() do
  if line == '' then
    empty_line_passed = true
  elseif empty_line_passed then
    table.insert(ids, tonumber(line))
  else
    local dash_pos = line:find('-')
    local min = tonumber(line:sub(1, dash_pos - 1))
    local max = tonumber(line:sub(dash_pos + 1))
    table.insert(intervals, {min, max})
  end
end


-- sort intervals
table.sort(intervals, function(a, b)
  return a[1] < b[1]
end)


-- merge intervals
local i = 1
while i < #intervals do
  if intervals[i+1][1] <= intervals[i][2] then
    local merged_min = intervals[i][1]
    local merged_max = math.max(intervals[i][2], intervals[i+1][2])
    local merged_interval = {merged_min, merged_max}

    intervals[i] = merged_interval
    table.remove(intervals, i+1)
  else
    i = i + 1
  end
end


-- sort ids
table.sort(ids)


-- count ids
local fresh_id_count = 0
i = 1

for _, id in ipairs(ids) do
  -- find possible interval (i-1)
  while i <= #intervals and id >= intervals[i][1] do
    i = i + 1
  end

  -- check wether id is in the interval
  if i > 1 and id <= intervals[i-1][2] then
    fresh_id_count = fresh_id_count + 1
  end
end


-- count all possible fresh ids
local possible_fresh_id_count = 0

for _, interval in ipairs(intervals) do
  possible_fresh_id_count = possible_fresh_id_count + (interval[2]-interval[1]+1)
end

print('Fresh ids: ', fresh_id_count)
print('All possible fresh ids: ', possible_fresh_id_count)
