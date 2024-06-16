local function aux_f(xs, separator)
  local result
  do
    local acc = ""
    for _, x in ipairs(xs) do
      acc = (acc .. x .. separator)
    end
    result = acc
  end
  return result:sub(1, -2)
end
local function size(width, height)
  return ("size" .. "[" .. aux_f({width, height}, ",") .. "]")
end
local function label(x, y, text)
  return ("label[" .. x .. "," .. y .. ";" .. text .. "]")
end
local function position(x, y)
  return ("position" .. "[" .. aux_f({x, y}, ",") .. "]")
end
local function anchor(x, y)
  return ("anchor" .. "[" .. aux_f({x, y}, ",") .. "]")
end
local f
do
  local tokens_4_auto
  do
    tokens_4_auto = label(4, 2, "yes!")
  end
  f = {"formspec_version[4]", size(6, 4.2), position(2, 1), anchor(2, 2), tokens_4_auto}
end

function dump(o)
   if type(o) == 'table' then
      local s = '{ '
      for k,v in pairs(o) do
         if type(k) ~= 'number' then k = '"'..k..'"' end
         s = s .. '['..k..'] = ' .. dump(v) .. ','
      end
      return s .. '} '
   else
      return tostring(o)
   end
end

print(dump(f))
