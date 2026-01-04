--------------------
-- read args
--------------------
local file
local cell_size
local process_per_frame

for i, v in ipairs(arg) do
  -- read filename
  if v == '-i' then
    file = io.open(arg[i+1], 'r')
  end

  if v:match('%-%-speed=%d+') then
    process_per_frame = tonumber(v:sub(v:find('=') + 1))
  end

  if v:match('%-%-size=%d+') then
    cell_size = tonumber(v:sub(v:find('=') + 1))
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

-- remove rolls till there is nothing to remove(bfs)
local rolls_removed_count = 0
local rows = #neighbors
local cols = #neighbors[1]

local visited = {}
for r = 1, #grid do
  visited[r] = {}
end

local queue = {}
local start_r = rows/2
local start_c = cols/2
table.insert(queue, {start_r, start_c})
visited[start_r][start_c] = true

-- setup love
function love.load()
  local window_width = cols * cell_size
  local window_height = rows * cell_size

  love.window.setMode(window_width, window_height, {
    resizable=false
  })
end

function love.update(dt)
  local processed = 0

  while #queue > 0 and processed < process_per_frame do
    local r, c = unpack(table.remove(queue, 1))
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
          table.insert(queue, {nr, nc})
        end
      end
    end

    processed = processed + 1
  end
end

function love.draw()
  for r = 1, rows, 1 do
    for c = 1, cols, 1 do
      if neighbors[r][c] == -1 then
        love.graphics.setColor(0, 0.5, 0.5, 1)
      else
        love.graphics.setColor(0.5, 0, 0.5, 1)
      end

      love.graphics.rectangle('fill', (c-1)*cell_size, (r-1)*cell_size, cell_size, cell_size)
    end
  end
end
