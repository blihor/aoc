--------------------
-- read args
--------------------
local flags = {}
local file = nil

for i, v in ipairs(arg) do
  -- read filename
  if v == '-i' then
    file = io.open(arg[i+1], 'r')
  end

  -- read visualization option
  if v == '-v' then
    flags.visual = true
  end
end


--------------------
-- read file
--------------------
local grid = {}

for line in file:lines() do
  local row = {}

  for i = 1, #line do
    row[i] = line:sub(i, i)
  end

  table.insert(grid, row)
end


--------------------
-- part 1
--------------------
local rolls_accessed_count = 0
local directions = {
  --  y   x
  { 0,  1}, -- right
  { 1,  0}, -- down
  { 0, -1}, -- left
  {-1,  0}, -- up
  { 1,  1}, -- down-right
  { 1, -1}, -- down-left
  {-1, -1}, -- up-left
  {-1,  1}, -- up-right
}

for r = 1, #grid do
  for c = 1, #grid[r] do
    if grid[r][c] == '@' then
      local adjacent_rolls_count = 0

      for _, dir in ipairs(directions) do
        local nr, nc = r + dir[1], c + dir[2]

        if (nr > 0 and nr <= #grid) and (nc > 0 and nc <= #grid[r]) and
            grid[nr][nc] == '@' then
          adjacent_rolls_count = adjacent_rolls_count + 1
          if adjacent_rolls_count > 3 then
            break
          end
        end
      end

      if adjacent_rolls_count < 4 then
        rolls_accessed_count = rolls_accessed_count + 1
      end
    end
  end
end


--------------------
-- part 2
--------------------
local neighbors = {}

-- count neighbors for each cell
for r = 1, #grid do
  local row = {}

  for c = 1, #grid[r] do
    row[c] = -1 -- if there is .(dot) in this place

    if grid[r][c] == '@' then
      local adjacent_rolls_count = 0

      -- count neighbors for cell [r,c]
      for _, dir in ipairs(directions) do
        local nr, nc = r + dir[1], c + dir[2]

        if (nr > 0 and nr <= #grid) and (nc > 0 and nc <= #grid[r]) and
            grid[nr][nc] == '@' then
          adjacent_rolls_count = adjacent_rolls_count + 1
        end
      end

      row[c] = adjacent_rolls_count
    end
  end

  table.insert(neighbors, row)
end

-- remove rolls till there is nothing to remove(dfs)
local rolls_removed_count = 0
local rows = #neighbors
local cols = #neighbors[1]

local visited = {}
for r = 1, #grid do
  visited[r] = {}
end

local stack = {}
table.insert(stack, {1, 1})
visited[1][1] = true

while #stack > 0 do
  local r, c = table.unpack(table.remove(stack))
  local was_removed = false

  -- try to remove roll
  if neighbors[r][c] ~= -1 and neighbors[r][c] < 4 then
    rolls_removed_count = rolls_removed_count + 1
    neighbors[r][c] = -1
    was_removed = true
  end

  for _, dir in ipairs(directions) do
    local nr, nc = r + dir[1], c + dir[2]

    if (nr > 0 and nr <= rows) and (nc > 0 and nc <= cols) then
      -- decrease neighbors count in each neighbor cell
      if was_removed then
        if neighbors[nr][nc] ~= -1 then
          neighbors[nr][nc] = neighbors[nr][nc] - 1
          visited[nr][nc] = false
        end
      end

      if not visited[nr][nc] then
        visited[nr][nc] = true
        table.insert(stack, {nr, nc})
      end
    end
  end
end

print('Rolls accessed: ', rolls_accessed_count)
print('Rolls removed: ', rolls_removed_count)
