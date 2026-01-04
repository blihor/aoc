local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i+1] then
    input_file = assert(io.open(arg[i+1], 'r'))
  end
end

local streams = {}
for line in input_file:lines() do
  streams[#streams+1] = line
end


-- part 1, 2

do
  local LENGTH = 14
  local positions = {}
  for _, stream in ipairs(streams) do
    local l, r = 1, 1
    local set = {}

    while r - l < LENGTH and r <= #stream do
      local char = stream:sub(r, r)

      if not set[char] then
        set[char] = true
      else
        local lchar = stream:sub(l, l)
        while lchar ~= char do
          set[lchar] = nil
          l = l + 1
          lchar = stream:sub(l, l)
        end
        l = l + 1
      end

      r = r + 1
    end

    positions[#positions+1] = r - 1
    io.write('chunk: ', stream:sub(l, r - 1), '\n')
  end

  for _, pos in ipairs(positions) do
    io.write(pos, '\n')
  end
end
