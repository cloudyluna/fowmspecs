local function f_field_aux(xs, separator)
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
  return ("size" .. "[" .. f_field_aux({width, height}, ",") .. "]")
end
local function label_unesc(x, y, text)
  return ("label[" .. x .. "," .. y .. ";" .. text .. "]")
end
local function label(x, y, text)
  return label_unesc(x, y, minetest.formspec_escape(text))
end
local function position(x, y)
  return ("position" .. "[" .. f_field_aux({x, y}, ",") .. "]")
end
local function anchor(x, y)
  return ("anchor" .. "[" .. f_field_aux({x, y}, ",") .. "]")
end
local function get_version(_3fversion)
  local default_version = 4
  local valid_versions = {3, default_version}
  local res1 = default_version
  for _, vver in ipairs(valid_versions) do
    if (vver == (_3fversion or default_version)) then
      res1 = vver
    else
    end
  end
  return res1
end
local function formspec_version(_3fversion)
  return ("formspec_version[" .. get_version(_3fversion) .. "]")
end
local function field(_2_)
  local _arg_3_ = _2_
  local x = _arg_3_["x"]
  local y = _arg_3_["y"]
  local w = _arg_3_["w"]
  local h = _arg_3_["h"]
  local name = _arg_3_["name"]
  local lbl = _arg_3_["label"]
  local default = _arg_3_["default"]
  _G.assert((nil ~= default), "Missing argument default on init.fnl:37")
  _G.assert((nil ~= lbl), "Missing argument lbl on init.fnl:37")
  _G.assert((nil ~= name), "Missing argument name on init.fnl:37")
  _G.assert((nil ~= h), "Missing argument h on init.fnl:37")
  _G.assert((nil ~= w), "Missing argument w on init.fnl:37")
  _G.assert((nil ~= y), "Missing argument y on init.fnl:37")
  _G.assert((nil ~= x), "Missing argument x on init.fnl:37")
  return ("field[" .. x .. "," .. y .. ";" .. w .. "," .. h .. ";" .. name .. ";" .. lbl .. ";" .. default .. "]")
end
local function button(_4_)
  local _arg_5_ = _4_
  local x = _arg_5_["x"]
  local y = _arg_5_["y"]
  local w = _arg_5_["w"]
  local h = _arg_5_["h"]
  local name = _arg_5_["name"]
  local lbl = _arg_5_["label"]
  _G.assert((nil ~= lbl), "Missing argument lbl on init.fnl:40")
  _G.assert((nil ~= name), "Missing argument name on init.fnl:40")
  _G.assert((nil ~= h), "Missing argument h on init.fnl:40")
  _G.assert((nil ~= w), "Missing argument w on init.fnl:40")
  _G.assert((nil ~= y), "Missing argument y on init.fnl:40")
  _G.assert((nil ~= x), "Missing argument x on init.fnl:40")
  return ("button[" .. x .. "," .. y .. ";" .. w .. "," .. h .. ";" .. name .. ";" .. lbl .. "]")
end
local function _6_(...)
  local formspec_4_auto = {formspec_version(), (size(6, 3.476) or size(0, 0)), (nil or position(0, 0)), (nil or anchor(0, 0)), label(4, 2, "yes!"), label(2, 2, "woohoo!"), field({x = 0.375, y = 1.25, w = 5.25, h = 0.8, name = "number", label = "Number", default = 0}), button({x = 1.5, y = 2.3, w = 3, h = 0.8, name = "guess", label = "Guess"})}
  return formspec_4_auto
end
return print(dump(_6_(...)))
