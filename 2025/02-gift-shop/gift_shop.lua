local input_file = io.open('main.in')
local test_input_file = io.open('test.in')
local input = input_file:read('*l')
local test_input = test_input_file:read('*l')
local invalid_sum = 0

local fix_range = function (range)
  local dash_pos = string.find(range, '-')
  local min = string.sub(range, 1, dash_pos - 1)
  local max = string.sub(range, dash_pos + 1)
  local exp = 1

  -- fix min
  while 10^exp < tonumber(min) do
    exp = exp + 1
  end

  if exp % 2 == 1 then
    min = tostring(10^exp)

    local dot_pos = string.find(min ,'%.')
    if dot_pos then
      min = string.sub(min, 1, dot_pos - 1)
    end
  end

  -- fix max
  while 10^exp < tonumber(max) do
    exp = exp + 1
  end

  if exp % 2 == 1 then
    max = tostring(10^(exp-1)-1)

    local dot_pos = string.find(max ,'%.')
    if dot_pos then
      max = string.sub(max, 1, dot_pos - 1)
    end
  end

  if tonumber(max) < tonumber(min) then
    return nil
  end

  return min, max
end


local is_invalid = function (s)
  for i = 1, #s//2, 1 do
    if #s%i ~= 0 then
      goto continue
    end

    local sub = string.sub(s, 1, i)
    local repeated_sub = string.rep(sub, #s//i)

    if repeated_sub == s then
      return true
    end

    ::continue::
  end

  return false
end


for range in string.gmatch(input, '[^,]+') do
  local min, max = fix_range(range)

  -- check for invalid range
  if min == nil then
    goto continue
  end

  local half = string.sub(min, 1, #min/2)
  local invalid_suspect = half .. half

  while true do
    -- check for first suspect's being out of range
    if tonumber(invalid_suspect) > tonumber(max) then
      goto continue
    elseif tonumber(invalid_suspect) < tonumber(min) then
      goto inc
    else
      invalid_sum = invalid_sum + tonumber(invalid_suspect)
    end

    ::inc::
    half = tostring(tonumber(half) + 1)
    invalid_suspect = half .. half
  end

  ::continue::
end

print('Invalid ID sum: ', invalid_sum)

-- 23560874270

invalid_sum = 0

for range in string.gmatch(input, '[^,]+') do
  local dash_pos = string.find(range, '-')
  local min = string.sub(range, 1, dash_pos - 1)
  local max = string.sub(range, dash_pos + 1)

  for i=tonumber(min), tonumber(max), 1 do
    if is_invalid(tostring(i)) then
      invalid_sum = invalid_sum + i
    end
  end
end

print('Invalid ID sum part 2: ', invalid_sum)
