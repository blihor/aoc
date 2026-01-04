local input = io.open('main.in', 'r')
local test_input = io.open('test.in', 'r')
local low_joltage_sum = 0

for bank in input:lines() do
  local left, right = 1, 2
  local max = tonumber(bank:sub(left, left) .. bank:sub(right, right))

  while right <= #bank do
    if tonumber(bank:sub(right, right)) > tonumber(bank:sub(left, left)) and
        right ~= #bank then
      left = right
      max = tonumber(bank:sub(left, left) .. bank:sub(right+1, right+1))
    elseif tonumber(bank:sub(right, right)) > max%10 then
      max = tonumber(max//10 .. bank:sub(right, right))
    end

    right = right + 1
  end

  low_joltage_sum = low_joltage_sum + max
end

input:close()
input = io.open('03_lobby.in', 'r')


-- Monotonic stack p2
local Stack = {}
Stack.__index = Stack

function Stack:new() 
  return setmetatable({ _data = {} }, Stack)
end

function Stack:push(value)
  table.insert(self._data, value)
end

function Stack:pop()
  return table.remove(self._data)
end

function Stack:peek()
  return self._data[#self._data]
end

function Stack:size()
  return #self._data
end
  

local STACK_MAX_SIZE = 12
local high_joltage_sum = 0

for bank in input:lines() do
  local stack = Stack:new()
  local high_joltage = ''
  stack:push(bank:sub(1, 1))

  for i = 2, #bank, 1 do
    while stack:size() > 0 and STACK_MAX_SIZE - stack:size() <= #bank - i and
          tonumber(bank:sub(i, i)) > tonumber(stack:peek()) do
      stack:pop()
    end

    if stack:size() < STACK_MAX_SIZE then
      stack:push(bank:sub(i, i))
    end
  end

  for i = 1, stack:size(), 1 do
    high_joltage = stack:pop() .. high_joltage
  end

  high_joltage_sum = high_joltage_sum + tonumber(high_joltage)
end

print('Low joltage sum: ', low_joltage_sum)
print('High joltage sum: ', high_joltage_sum)

input:close()
test_input:close()
