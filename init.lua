local function size(width, height)
  return ("size[" .. width .. "," .. height .. "]")
end
local function label(x, y, text)
  return ("label[" .. x .. "," .. y .. ";" .. text .. "]")
end
local function position(x, y)
  do local _ = ("position[" .. x .. "," .. y .. "]") end
  local tokens_4_auto
  do
    tokens_4_auto = label(4, 2, "")
  end
  return {"formspec_version[4]", size(6, 4.2), "4", "2", tokens_4_auto}
end
return position
