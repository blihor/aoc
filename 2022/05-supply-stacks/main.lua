local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i+1] then
    input_file = assert(io.open(arg[i+1], 'r'))
  end
end

local crates, instructions = input_file:read("*a"):match("(.+)\n\n(.+)")

local stacks = {}
for line in crates:gmatch("[^\n]+") do
  for i = 2, #line, 4 do
    local crate = line:sub(i, i)
    local index = i//4+1
    if crate ~= ' ' and not crate:match("%d") then
      if not stacks[index] then
        stacks[index] = {}
      end

      table.insert(stacks[index], 1, crate)
    end
  end
end

local function copy_table(t)
  local copy = {}

  for key, value in pairs(t) do
    local value_copy = value
    if type(value) == "table" then
      value_copy = copy_table(value)
    end
    copy[key] = value_copy
  end

  return copy
end

local function print_table(name, t)
  for key, value in pairs(t) do
    io.write(name, '[', key, '] = ', value, '\n')
  end
  io.write('\n')
end

local instructions_table = {}
for line in instructions:gmatch("[^\n]+") do
  local instruction = {}
  for command, qty in line:gmatch("(%w+) (%d+)") do
    instruction[command] = qty
  end
  table.insert(instructions_table, instruction)
end

-- part 1
do
  local l_stacks = copy_table(stacks)
  for _, instruction in ipairs(instructions_table) do
    local qty = instruction["move"]
    local from, to = tonumber(instruction["from"]), tonumber(instruction["to"])
    for i = 1, qty do
      local crate = table.remove(l_stacks[from])
      table.insert(l_stacks[to], crate)
    end
  end
  
  local message = ''
  for _, stack in ipairs(l_stacks) do
    message = message .. stack[#stack]
  end

  io.write('part 1: ', message, '\n')
end


-- part 2
do
  local l_stacks = copy_table(stacks)
  for _, instruction in ipairs(instructions_table) do
    local qty = instruction["move"]
    local from, to = tonumber(instruction["from"]), tonumber(instruction["to"])
    local pile = {}
    for i = 1, qty do
      local crate = table.remove(l_stacks[from])
      table.insert(pile, 1, crate)
    end

    for _, crate in ipairs(pile) do
      table.insert(l_stacks[to], crate)
    end
  end
  
  local message = ''
  for _, stack in ipairs(l_stacks) do
    message = message .. stack[#stack]
  end

  io.write('part 2: ', message, '\n')
end
