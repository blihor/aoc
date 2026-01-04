local input
local connections_num
for i = 1, #arg do
  if arg[i] == '-i' then
    input = io.open(arg[i+1], 'r')
  else
    local num = string.match(arg[i], '(%d+)')
    if num then
      connections_num = tonumber(num)
    end
  end
end

local points = {}
for line in input:lines() do
  local point = {}
  for match in string.gmatch(line, '%d+') do
    table.insert(point, tonumber(match))
  end
  table.insert(points, point)
end

local function get_distance(p1, p2)
  local distance = 0

  for i = 1, math.min(#p1, #p2) do
    distance = distance + math.pow((p2[i]-p1[i]), 2)
  end

  distance = math.sqrt(distance)
  return distance
end

local distances = {}

for i = 1, #points - 1 do
  for j = i + 1, #points do
    local distance = get_distance(points[i], points[j])
    table.insert(distances, {i, j, distance})
  end
end

table.sort(distances, function (a, b)
  return a[3] < b[3]
end)

local parent = {}
for i = 1, #points do
  parent[i] = i
end

local conns = {}
for i = 1, #parent do
  conns[i] = 1
end


local function find_representative(i)
  if parent[i] == i then
    return i
  end

  return find_representative(parent[i])
end

local function unite_vertecies(i, j)
  local i_rep = find_representative(i)
  local j_rep = find_representative(j)

  if i_rep ~= j_rep then
    conns[j_rep] = conns[j_rep] + conns[i_rep]
    conns[i_rep] = 0
  end
  parent[i_rep] = j_rep
end

-- part 1
-- for k = 1, connections_num do
--   local i, j, distance = table.unpack(table.remove(distances, 1))
--   unite_vertecies(i, j)
-- end
--
--
-- -- TODO
-- -- check connections and count groups
-- local conns = {}
-- for i = 1, #parent do
--   conns[i] = 0
-- end
-- for i = 1, #parent do
--   local rep = find_representative(i)
--   conns[rep] = conns[rep] + 1 
-- end
--
-- table.sort(conns)
--
-- print(conns[#conns]*conns[#conns-1]*conns[#conns-2])

-- part 2
local last_i, last_j
local all_connected = false
while not all_connected and #distances > 0 do
  local i, j, distance = table.unpack(table.remove(distances, 1))
  last_i = i
  last_j = j
  unite_vertecies(i, j)
  for _, v in ipairs(conns) do
    if v == #conns then
      all_connected = true
    end
  end
end

print(points[last_i][1]*points[last_j][1])

--print(conns[#conns]*conns[#conns-1]*conns[#conns-2])
