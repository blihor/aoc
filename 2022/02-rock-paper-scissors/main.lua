local input_file
for i = 1, #arg do
  if arg[i] == '-i' and arg[i+1] then
    input_file = assert(io.open(arg[i+1], 'r'))
  end
end

-- part 1
local rounds = {}

do
  local shapes_scores = {
    ["A"] = 1,
    ["B"] = 2,
    ["C"] = 3,
    ["X"] = 1,
    ["Y"] = 2,
    ["Z"] = 3,
  }

  local lose2 = {
    ["X"] = "B",
    ["Y"] = "C",
    ["Z"] = "A"
  }

  local sum = 0

  for line in input_file:lines() do
    local opponent_shape, my_shape = line:match("^(%w)%s(%w)$")

    local outcome_score
    if shapes_scores[opponent_shape] == shapes_scores[my_shape] then
      outcome_score = 3
    else
      outcome_score = (lose2[my_shape] == opponent_shape) and 0 or 6
    end

    local total_score = shapes_scores[my_shape] + outcome_score
    sum = sum + total_score

    local round = {opponent_shape, my_shape, total_score}
    rounds[#rounds+1] = round
  end

  io.write("part 1: ", sum, "\n")
end

-- part 2
do
  local outcome_scores = {
    ["X"] = 0,
    ["Y"] = 3,
    ["Z"] = 6
  }

  local shapes_scores = {
    ["A"] = 1,
    ["B"] = 2,
    ["C"] = 3,
  }

  local lose2 = {
    ["A"] = "B",
    ["B"] = "C",
    ["C"] = "A"
  }

  local sum = 0
  for _, round in ipairs(rounds) do
    local opponent_shape, outcome, _ = table.unpack(round)
    local shape_score
    if outcome == "Y" then
      shape_score = shapes_scores[opponent_shape]
    else
      local win_shape = lose2[opponent_shape]
      local lose_shape = lose2[win_shape]
      shape_score = (outcome_scores[outcome] > 0) and shapes_scores[win_shape]
            or shapes_scores[lose_shape]
    end

    local total_score = outcome_scores[outcome] + shape_score
    sum = sum + total_score
  end

  io.write("part 2: ", sum, "\n")
end
