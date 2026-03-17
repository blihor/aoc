local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i + 1] then
    input_file = assert(io.open(arg[i + 1]))
  end
end

local levels = {}
for line in input_file:lines() do
  levels[#levels + 1] = tonumber(line)
end

local prev = -1
local count = 0
for _, level in ipairs(levels) do
  if prev ~= -1 and level > prev then
    count = count + 1
  end

  prev = level
end

local prevSum
local currentSum = 0
local currentWindowSize = 0
local WINDOW_SIZE = 3
local l = 1
local largerCount = 0

for _, level in ipairs(levels) do
  currentSum = currentSum + level
  currentWindowSize = currentWindowSize + 1
  if currentWindowSize <= WINDOW_SIZE then
    goto continue
  end

  prevSum = currentSum - level
  currentSum = currentSum - levels[l]
  l = l + 1

  if currentSum > prevSum then
    largerCount = largerCount + 1
  end
  ::continue::
end

io.write(string.format("Larger than previous one: %i\n", count))
io.write(string.format("Larger than prevous window: %i\n", largerCount))
