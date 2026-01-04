local input
for i = 1, #arg do
  if arg[i] == '-i' then
    input = io.open(arg[i+1], 'r')
  end
end


local data = {}
local chars = {}
for line in input:lines() do
  local row = {}
  local char_row = {}

  for match in line:gmatch('[%d%+%*]+') do
    table.insert(row, match)
  end
  table.insert(data, row)

  for i = 1, #line do
    table.insert(char_row, line:sub(i, i))
  end
  table.insert(chars, char_row)
end


-- part 1
local rows = #data
local cols = #data[1]
local grand_total = 0

for c = 1, cols do
  local to_add = true
  local result = 0

  if data[rows][c] == '*' then
    to_add = false
    result = 1
  end

  for r = 1, rows-1 do
    if to_add then
      result = result + data[r][c]
    else
      result = result * data[r][c]
    end
  end

  grand_total = grand_total + result
end


-- part 2
local c_rows = #chars
local c_cols = #chars[1]
local grand_total_p2 = 0
local numbers = {}

for c = c_cols, 1, -1 do
  local col = ''

  for r = 1, c_rows do
    col = col .. chars[r][c]
  end

  if col:sub(#col) ~= '*' and col:sub(#col) ~= '+' then
    table.insert(numbers, tonumber(col))
  else
    table.insert(numbers, tonumber(col:sub(1, #col -1)))
    local result = 0
    local to_add = true

    if col:sub(#col) == '*' then
      to_add = false
      result = 1
    end

    for _, num in ipairs(numbers) do
      if to_add then
        result = result + num
      else
        result = result * num
      end
    end

    grand_total_p2 = grand_total_p2 + result
    numbers = {}
  end
end

print('Grand total: ', grand_total)
print('Grand total p2: ', grand_total_p2)
