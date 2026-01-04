local input
for i = 1, #arg do
  if arg[i] == '-i' then
    input = io.open(arg[i+1], 'r')
  end
end


local function split_string(str, delimiter) 
  local prev_pos = 0
  local cur_pos = 0
  local tokens = {}


  while cur_pos <= #str do
    cur_pos = string.find(str, delimiter, prev_pos + 1)

    if not cur_pos then
      cur_pos = #str + 1
    end

    if cur_pos then
      local token = string.sub(str, prev_pos + 1, cur_pos - 1)
      table.insert(tokens, token)
      prev_pos = cur_pos
    end
  end

  return tokens
end

local function toggle_lights(light_array, indecies)
  local on, off = '#', '.'
  for _, i in ipairs(indecies) do
    local index = tonumber(i) + 1
    local light = string.sub(light_array, index, index) 
    local beginning = string.sub(light_array, 1, index - 1)
    local ending = string.sub(light_array, index + 1)

    if light == on then
      light_array = beginning .. off .. ending
    else
      light_array = beginning .. on .. ending
    end
  end

  return light_array
end


-- process input
local instructions = {}
for line in input:lines() do
  local manual = split_string(line , ' ')
  local instruction = {}

  local light_array = string.sub(manual[1], 2, #manual[1] - 1)
  instruction['light_array'] = light_array

  local joltage_str = string.sub(manual[#manual], 2, #manual[#manual] - 1)
  local joltage = split_string(joltage_str, ',')
  instruction['joltage'] = joltage

  local buttons = {}
  for i = 2, #manual - 1 do
    local button_str = string.sub(manual[i], 2, #manual[i] - 1)
    local button = split_string(button_str, ',')
    table.insert(buttons, button)
  end
  instruction['buttons'] = buttons

  table.insert(instructions, instruction)
end


-- part 1 bfs
local min_sum = 0
for _, instruction in ipairs(instructions) do -- each array
  local min_path = math.maxinteger
  local light_array = instruction.light_array

  for i = 1, #instruction.buttons do -- try bfs starting from each button
    local q = {}
    local all_off_array = string.rep('.', #light_array)
    local seen = {}
    table.insert(seen, all_off_array)
    table.insert(q, {instruction.buttons[i], all_off_array, 0})

    while #q > 0 do
      local button, array_state, path = table.unpack(table.remove(q, 1))
      path = path + 1
      array_state = toggle_lights(array_state, button)

      local was_seen = false
      for _, arr in ipairs(seen) do
        if array_state == arr then
          was_seen = true
          break
        end
      end

      if array_state == light_array then
        if path < min_path then
          min_path = path
        end

        break
      end

      if not was_seen then
        table.insert(seen, array_state)
        for j = 1, #instruction.buttons do
          if instruction.buttons[j] ~= button then
            table.insert(q, {instruction.buttons[j], array_state, path})
          end
        end
      end
    end
  end

  min_sum = min_sum + min_path
end

print('min sum: ', min_sum)
