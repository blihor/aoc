local strtools = require('strtools')
local ROOT
local TARGET

local input
for i = 1, #arg do
  if arg[i] == '-i' then
    input = io.open(arg[i+1], 'r')
  else
    local root = string.match(arg[i], '--root=(%a+)')
    local target = string.match(arg[i], '--target=(%a+)')

    if root then
      ROOT = root
    end

    if target then
      TARGET = target
    end
  end

  
end

local graph = {}
for line in input:lines() do
  local dev, outputs = table.unpack(strtools.split_string(line, ':'))
  outputs = strtools.split_string(outputs, ' ')

  graph[dev] = outputs
end

local path = {}
local stack = {}
local visited = {}
local memo = {}
table.insert(stack, {node=ROOT, next=1})
table.insert(path, ROOT)
visited[ROOT] = true


while #stack > 0 do
  local top = stack[#stack]

  if top.node == TARGET then
    memo[top.node] = 1
    table.remove(stack)
  else
    local neighbours = {}
    if graph[top.node] then
      neighbours = graph[top.node]
    end

    if top.next > #neighbours then
      local sum = 0
      for _, n in ipairs(neighbours) do
        sum = sum + memo[n]
      end
      memo[top.node] = sum
      table.remove(stack)
    else
      local n = neighbours[top.next]
      top.next = top.next + 1

      if not visited[n] then
        table.insert(stack, {node=n, next=1})
        table.insert(path, n)
        visited[n] = true
      end
    end
  end
end

print('Count: ', memo[ROOT])
