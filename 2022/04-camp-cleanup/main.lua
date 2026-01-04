local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i+1] then
    input_file = assert(io.open(arg[i+1], 'r'))
  end
end

local function parse_section(sec)
  local min, max = sec:match("(%d+)-(%d+)")

  return { min = tonumber(min), max = tonumber(max)}
end

local function is_contain(first_sec, second_sec)
  local first = parse_section(first_sec)
  local second = parse_section(second_sec)
  local max_section = {
    min = math.min(first.min, second.min),
    max = math.max(first.max, second.max)
  }

  local is_contain = false
  if max_section.min == first.min and max_section.max == first.max then
    is_contain = true
  end
  if max_section.min == second.min and max_section.max == second.max then
    is_contain = true
  end

  return is_contain
end

local function is_overlap(first_sec, second_sec)
  local first = parse_section(first_sec)
  local second = parse_section(second_sec)
  local max_section = {
    min = math.min(first.min, second.min),
    max = math.max(first.max, second.max)
  }

  local is_overlap = false
  if first.min == max_section.min and second.max == max_section.max and
      first.max >= second.min then
    is_overlap = true
  end
  if second.min == max_section.min and first.max == max_section.max and
      second.max >= first.min then
    is_overlap = true
  end

  return is_overlap
end

local count_contained = 0
local count_overlaped = 0
for line in input_file:lines() do
  local first, second = line:match("(%d+-%d+),(%d+-%d+)")
  if is_contain(first, second) then
    count_contained = count_contained + 1
    count_overlaped = count_overlaped + 1
  elseif is_overlap(first, second) then
    count_overlaped = count_overlaped + 1
  end
end

io.write('part 1: ', count_contained, '\n')
io.write('part 2: ', count_overlaped, '\n')
