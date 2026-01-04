local input = io.open('main.in', 'r')
local test_input = io.open('test.in', 'r')
local curr_pos = 50
local prev_pos = nil
local zero_count = 0

for line in input:lines() do
  local direction = string.sub(line, 1, 1)
  local step = tonumber(string.sub(line, 2))

  zero_count = zero_count + step//100
  step = step%100

  prev_pos = curr_pos

  if direction == 'R' then
    curr_pos = (curr_pos + step) % 100

    if prev_pos > curr_pos then
      zero_count = zero_count + 1
    end
  else
    curr_pos = (curr_pos - step + 100) % 100

    if (prev_pos ~= 0 and prev_pos < curr_pos) or curr_pos == 0 then
      zero_count = zero_count + 1
    end
  end
end

print('Zero count: ', zero_count)
