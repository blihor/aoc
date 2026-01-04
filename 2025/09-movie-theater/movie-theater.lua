local input
for i = 1, #arg do
  if arg[i] == '-i' then
    input = io.open(arg[i+1], 'r')
  end
end


-- data structure
Polygon = {}
function Polygon:new(points, edges)
  local obj = {
    points = points,
    edges = edges
  }
  setmetatable(obj, self)
  self.__index = self
  return obj
end
  
function Polygon:contains(point, verbose)
  local contains, eps = false, 1e-9
  local function rayseg(p, a, b)
    local function on_segment(p, a, b)
      local cross = (p.y - a.y) * (b.x - a.x) - (p.x - a.x) * (b.y - a.y)
      if math.abs(cross) > eps then 
        return false
      end

      local dot = (p.x - a.x) * (p.x - b.x) + (p.y - a.y) * (p.y - b.y)
      return dot <= eps
    end

    if on_segment(p, a, b) then
      return 'egde'
    end
    if a.y > b.y then
      a, b = b, a 
    end
    local py = p.y
    if py == a.y or py == b.y then
      py = py + eps
    end
    if py < a.y or py > b.y or p.x > math.max(a.x, b.x) then
      return false
    end
    if p.x < math.min(a.x, b.x) then
      return true
    end
    local red = a.x == b.x and math.huge or (b.y-a.y)/(b.x-a.x)
    local blu = a.x == p.x and math.huge or (py-a.y)/(p.x-a.x)
    return blu >= red
  end

  for i, a in ipairs(self.points) do
    local b = self.points[i%#self.points+1]
    local r = rayseg(point, a, b)
    if r == true then
      contains = not contains
    elseif r == 'egde' then
      return true
    end
  end

  return contains
end

-- read input
local points = {}
local edges = {}
local prev_point
for line in input:lines() do
  local comma_pos = line:find(',')
  local x, y = tonumber(line:sub(1, comma_pos - 1)), tonumber(line:sub(comma_pos + 1))
  table.insert(points, {x = x, y = y})

  if prev_point then
    table.insert(edges, {a={x=prev_point.x, y=prev_point.y}, b={x=x, y=y}})
  end

  prev_point = {x=x, y=y}
end

table.insert(edges, {a={x=points[#points].x, y=points[#points].y}, b={x=points[1].x, y=points[1].y}})

local polygon = Polygon:new(points, edges)


-- area calculator func
local function get_area(p1, p2)
  local a = math.abs(p2.x - p1.x) + 1
  local b = math.abs(p2.y - p1.y) + 1

  return a*b
end


-- part 1
-- calculate each area and find max
local max_area = 0
for i = 1, #polygon.points - 1 do
  for j = i + 1, #polygon.points do
    local area = get_area(polygon.points[i], polygon.points[j])
    if area > max_area then
      max_area = area
    end
  end
end


-- part 2
local function intersect(a, b, c, d)
  local function orient(a, b, c)
    return (b.x-a.x)*(c.y-a.y)-(b.y-a.y)*(c.x-a.x)
  end

  local o1 = orient(a, b, c)
  local o2 = orient(a, b, d)
  local o3 = orient(c, d, a)
  local o4 = orient(c, d, b)

  return o1*o2 < 0 and o3*o4 < 0
end

local function midpoint(a, b)
  return {
    x = (a.x + b.x) * 0.5,
    y = (a.y + b.y) * 0.5
  }
end

local max_area_p2 = 0
local a_max, b_max
for i = 1, #polygon.points - 1 do
  for j = i + 1, #polygon.points do
    local a, b = polygon.points[i], polygon.points[j]
    local c, d = {x = a.x, y = b.y}, {x = b.x, y = a.y}
    local c_contained, d_contained = polygon:contains(c), polygon:contains(d)
    if c_contained and d_contained then
      local rectangle_edges = {
        {a={x=a.x, y=a.y}, b={x=d.x, y=d.y}},
        {a={x=d.x, y=d.y}, b={x=b.x, y=b.y}},
        {a={x=b.x, y=b.y}, b={x=c.x, y=c.y}},
        {a={x=c.x, y=c.y}, b={x=a.x, y=a.y}},
      }
      local invalid = false

      for _, p_edge in ipairs(polygon.edges) do
        for _, r_edge in ipairs(rectangle_edges) do
          if intersect(p_edge.a, p_edge.b, r_edge.a, r_edge.b) then
            invalid = true
            break
          end
        end

        if invalid then
          break
        end
      end

      if not invalid then
        for _, r_edge in ipairs(rectangle_edges) do
          local m = midpoint(r_edge.a, r_edge.b)
          if not polygon:contains(m) then
            invalid = true
            break
          end
        end
      end

      if not invalid then
        local area = get_area(polygon.points[i], polygon.points[j])
        if area > max_area_p2 then
          a_max = a
          b_max = b
          max_area_p2 = area
        end
      end
    end
  end
end


print(max_area)
print(max_area_p2)
print(a_max.x, a_max.y, b_max.x, b_max.y)
