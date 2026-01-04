local input
for i = 1, #arg do
  if arg[i] == '-i' then
    input = io.open(arg[i+1], 'r')
  end
end

local grid = {}
for line in input:lines() do
  local row = {}
  for i = 1, #line do
    table.insert(row, line:sub(i, i))
  end

  table.insert(grid, row)
end

local rows = #grid
local cols = #grid[1]

local start_row = 2
local start_col = cols//2 + 1

local split_dirs = {{0, 1}, {0, -1}}
local beam_dir = {1, 0}

local visited = {}
for i = 1, rows do
  table.insert(visited, {})
end

local stack = {}
table.insert(stack, {start_row, start_col})

local splitters_count = 0
while #stack > 0 do
  local r, c = table.unpack(table.remove(stack))
  local splitter_found = false

  if grid[r][c] == '^' then -- splitter found. count it, split beam in two
    splitter_found = true
    splitters_count = splitters_count + 1
  end

  if splitter_found then
    for _, dir in ipairs(split_dirs) do
      local nr, nc = r + dir[1], c + dir[2]

      if (nr > 0 and nr <= rows) and (nc > 0 and nc <= cols) then
        if not visited[nr][nc] then
          table.insert(stack, {nr, nc})
          visited[nr][nc] = true
        end
      end
    end
  else
    local nr, nc = r + beam_dir[1], c + beam_dir[2]

    if (nr > 0 and nr <= rows) and (nc > 0 and nc <= cols) then
      if not visited[nr][nc] then
        table.insert(stack, {nr, nc})
        visited[nr][nc] = true
      end
    end
  end
end


local timelines = {}

timelines[start_col] = 1

for r = 1, #grid do
  for c = 1, #grid[r] do
    if grid[r][c] == '^' then
      for _, dir in ipairs(split_dirs) do
        local nc = c + dir[2]

        if not timelines[nc] then
          timelines[nc] = timelines[c]
        else
          timelines[nc] = timelines[nc] + timelines[c]
        end
      end

      timelines[c] = 0
    end
  end
end

local timelines_count = 0

for _, v in ipairs(timelines) do
  if v then
    timelines_count = timelines_count + v
  end
end


print('Splitters count: ', splitters_count)
print('Timelines count: ', timelines_count)
