local input
for i = 1, #arg do
  if arg[i] == '-i' and arg[i + 1] then
    input_file = assert(io.open(arg[i + 1], 'r'))
  end
end

local inventories = {}
local inventory = {}

for line in input_file:lines() do
  if line:match("^%d+$") then
    inventory[#inventory + 1] = tonumber(line)
  else
    if #inventory > 0 then
      inventories[#inventories + 1] = inventory
      inventory = {}
    end
  end
end

if #inventory > 0 then
  inventories[#inventories + 1] = inventory
  inventory = nil
end


-- part1-2

local function compare(a, b) return a > b end

local function heap_insert(heap, value)
  heap[#heap + 1] = value

  if #heap == 1 then return end

  local i = #heap
  local parent = i // 2
  while i > 1 and compare(heap[i], heap[parent]) do
    heap[i], heap[parent] = heap[parent], heap[i]

    i = parent
    parent = i // 2
  end
end

local function heapify(heap, root)
  local l, r = root * 2, root * 2 + 1
  local next = root
  if heap[l] and compare(heap[l], heap[root]) then
    next = l
  end

  if heap[r] and compare(heap[r], heap[next]) then
    next = r
  end

  if next ~= root then
    heap[root], heap[next] = heap[next], heap[root]
    heapify(heap, next)
  end
end

local function extract_root(heap)
  if #heap == 0 then return nil end

  local value = heap[1]
  if #heap == 1 then
    heap[1] = nil
    return value
  end

  heap[1] = heap[#heap]
  heap[#heap] = nil
  heapify(heap, 1)

  return value
end

local heap = {}
for _, inventory in ipairs(inventories) do
  local sum = 0
  for _, calories in ipairs(inventory) do
    sum = sum + calories
  end

  heap_insert(heap, sum)
end

local max = {}
for i = 1, 3, 1 do
  max[#max + 1] = extract_root(heap)
end


io.write(string.format("Part 1: %i\n", max[1]))
io.write(string.format("Part 2: %i\t%i\t%i\n", max[1], max[2], max[3]))
