local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i + 1] then
    input_file = assert(io.open(arg[i + 1], 'r'))
  end
end

local grid = {}
for line in input_file:lines() do
  local row = {}
  for i = 1, #line do
    row[#row + 1] = tonumber(line:sub(i, i))
  end
  grid[#grid + 1] = row
end

local hidden = {}
for _, r in ipairs(grid) do
  local row = {}
  for _, c in ipairs(r) do
    row[#row + 1] = 0
  end
  hidden[#hidden + 1] = row
end

-- {x, y} {c, r}
local directions = {
  ["left"] = { -1, 0 },
  ["right"] = { 1, 0 },
  ["top"] = { 0, -1 },
  ["bot"] = { 0, 1 },
}

local dir_to_start = {
  ["left"] = { #grid[1], 1 },
  ["right"] = { 1, 1 },
  ["top"] = { 1, #grid },
  ["bot"] = { 1, 1 },
}

local dir_to_mask = {
  ["left"] = 8,
  ["right"] = 4,
  ["top"] = 2,
  ["bot"] = 1,
}

local function ray(grid, hidden, r, c, direction)
  local dir = directions[direction]
  local max = grid[r][c]
  local nr, nc = r + dir[2], c + dir[1]

  while nr > 0 and nr <= #grid and nc > 0 and nc <= #grid[nr] do
    if grid[nr][nc] > max then
      max = grid[nr][nc]
    else
      hidden[nr][nc] = hidden[nr][nc]| dir_to_mask[direction]
    end

    nr, nc = nr + dir[2], nc + dir[1]
  end
end

for k, v in pairs(directions) do
  local c, r = table.unpack(dir_to_start[k]) -- start

  while r > 0 and r <= #grid and c > 0 and c <= #grid[r] do
    ray(grid, hidden, r, c, k)

    if v[1] == 0 then
      c = c + 1
    else
      r = r + 1
    end
  end
end

local visible_count = 0

for _, r in ipairs(hidden) do
  for _, c in ipairs(r) do
    io.write(c, '\t')
    if c ~= 15 then
      visible_count = visible_count + 1
    end
  end
  io.write('\n')
end

io.write(string.format("Trees visible: %i\n", visible_count))
