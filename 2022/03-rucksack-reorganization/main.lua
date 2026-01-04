local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i+1] then
    input_file = assert(io.open(arg[i+1], 'r'))
  end
end

local backpacks = {}

for line in input_file:lines() do
  backpacks[#backpacks+1] = line
end

local function create_set(str)
  local set = {}

  for i = 1, #str do
    local char = str:sub(i, i)
    set[char] = true
  end

  return set
end

local function sum_priorities(shared)
  local diffs = {
    upper = 38,
    lower = 96,
  }

  local sum = 0
  for _, v in ipairs(shared) do
    local ascii = string.byte(v)
    sum = sum + ((ascii < 97) and (ascii - diffs.upper) or (ascii - diffs.lower))
  end

  return sum
end


-- part 1

do
  local shared = {}
  for _, backpack in ipairs(backpacks) do
    local first_comp, second_comp = backpack:sub(1, #backpack/2), backpack:sub(#backpack/2+1)
    local first_set, second_set = create_set(first_comp), create_set(second_comp)

    for key, _ in pairs(first_set) do
      if second_set[key] then shared[#shared+1] = key end
    end
  end

  local sum = sum_priorities(shared)
  io.write('part 1: ', sum, '\n')
end


-- part 2

do
  local shared = {}
  local group = {}
  for _, backpack in ipairs(backpacks) do
    local set = create_set(backpack)
    group[#group+1] = set

    if #group == 3 then
      for key, _ in pairs(set) do
        if group[1][key] and group[2][key] then shared[#shared+1] = key end
      end
      group = {}
    end
  end

  local sum = sum_priorities(shared)
  io.write('part 2: ', sum, '\n')
end
