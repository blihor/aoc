local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i+1] then
    input_file = assert(io.open(arg[i+1], 'r'))
  end
end

local current_dir = nil
local root_dir = nil
for line in input_file:lines() do
  if line:sub(1, 1) == '$' then -- command
    local command = line:match("^%$ (%w+)")

    if command == "cd" then
      local argument = line:match("^%$%s%w+%s(.+)$")

      if argument == ".." then
        if current_dir and current_dir.name ~= "/" then
          current_dir = current_dir.parent
        end
      elseif argument == "/" then
        if not root_dir then
          root_dir = {
            name = "/",
            type = "dir",
            children = {size = 0},
            files = {} 
          }
        end

        current_dir = root_dir
      else
        if current_dir.children[argument] then
            current_dir = current_dir.children[argument]
        else
          local new_dir = {
            name = argument,
            type = "dir",
            parent = current_dir,
            children = {size = 0},
            files = {}
          }

          current_dir.children[argument] = new_dir
          current_dir.children.size = current_dir.children.size + 1
          current_dir = new_dir
        end
      end
    end
	else -- listed file/dir
		local dir = line:match("^dir (.+)$")
		
		if dir then
      if not current_dir.children[dir] then
        local new_dir = {
          name = dir,
          type = "dir",
          parent = current_dir,
          children = {size = 0},
          files = {}
        }


        current_dir.children[dir] = new_dir
        current_dir.children.size = current_dir.children.size + 1
      end
		else
			local size, filename = line:match("^(%d+)%s(.+)$")

      local new_file = {
        name = filename,
        type = "file",
        size = size
      }

      table.insert(current_dir.files, new_file)
		end
  end
end

local function keypairs(t, f)
  local a = {}

  for k in pairs(t) do
    a[#a+1] = k
  end

  table.sort(a, f)

  local i = 0
  return function()
    i = i + 1
    return a[i], t[a[i]]
  end
end

local function sort(a, b)
  return a > b
end

local function sum_files(n)
end

local function sum_folders(n)
end

local stack = {}
local visited = {}
local memo = {}

stack[#stack+1] = {dir = root_dir, next = 1}
visited[root_dir] = true

while #stack > 0 do
  local top = stack[#stack]

  print(top.dir.name, top.dir.children.size, top.next)
  if top.dir.children.size == 0 then
    print('Sum up file sizes')
    local sum = 0
    for _, file in ipairs(top.dir.files) do
      sum = sum + file.size
    end
    print('Sum = ', sum)
    memo[top.dir] = sum
    table.remove(stack)
  else
    if top.next > top.dir.children.size then
      print('Sum up folders and files')
      local file_sum = 0
      for _, file in ipairs(top.dir.files) do
        file_sum = file_sum + file.size
      end

      local dir_sum = 0
      for key, value in pairs(top.dir.children) do
        if key ~= 'size' then
          print(key, value)
          dir_sum = dir_sum + memo[value]
        end
      end
      print('Sum = ', file_sum + dir_sum)
      memo[top.dir] = file_sum + dir_sum
      table.remove(stack)
    else
      print('Looking for a child')
      local i = 1
      local child
      for key, value in keypairs(top.dir.children, sort) do
        if key ~= 'size' then
          print(key, value)
          if i == top.next then
            print('Found')
            child = value
            break
          end
          i = i + 1
        end
      end

      top.next = top.next + 1

      if not visited[child] then
        table.insert(stack, {dir = child, next = 1})
        visited[child] = true
      end
    end
  end
end

local sum = 0
local MAX = 10^5
local TOTAL = 7*10^7
local REQUIRED = 3*10^7
local USED = memo[root_dir]
local min = USED
for key, value in pairs(memo) do
  io.write(string.format("%s: %i\n", key.name, value))
  if value <= MAX then
    sum = sum + value
  end

  if TOTAL - REQUIRED - (USED - value) >= 0 then
    if value < min then
      min = value
    end
  end
end

io.write('part 1: ', sum, '\n')
io.write('part 2: ', min, '\n')
