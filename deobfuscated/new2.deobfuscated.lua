---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
local function __DEXUTILITYJY10()
  ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
  local _type, _typeof, _pcall, _warn = type, typeof, pcall, warn
  local function fail()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    _warn("[DEXUTILITYVC88] Environment Check Failed")
    return false
  end
  local function check(f)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local s, r = _pcall(f)
    if (((not s)) or ((r ~= true))) then
      return fail()
    end
    return true
  end
  if (not check(function()
  if (((_type("") ~= "string") or (_type(0) ~= "number")) or (_type(nil) ~= "nil")) then
    return false
  end
  if (((_type(true) ~= "boolean") or (_type({}) ~= "table")) or (_type(print) ~= "function")) then
    return false
  end
  if ((math["floor"]((-1.25)) ~= (-2)) or (math["floor"](1.9) ~= 1)) then
    return false
  end
  if ((math["ceil"](1.2) ~= 2) or (math["abs"]((-17)) ~= 17)) then
    return false
  end
  if ((select("#", nil, false, nil) ~= 3) or (select(2, 7, 8, 9) ~= 8)) then
    return false
  end
  if ((tonumber(" -23 ") ~= (-23)) or (tonumber("ff", 16) ~= 255)) then
    return false
  end
  if ((tostring(1) ~= "1") or (tostring(true) ~= "true")) then
    return false
  end
  if ((not rawequal(print, print)) or rawequal({}, {})) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local ok, a, b, c = _pcall(function()
  return 1, nil, 3
end)
  if ((((not ok) or (a ~= 1)) or (b ~= nil)) or (c ~= 3)) then
    return false
  end
  local eok, e = _pcall(function()
  error(17, 0)
end)
  if (eok or (e ~= 17)) then
    return false
  end
  local r = table["pack"](_pcall(function(p, q, s)
  if (((p ~= 11) or (q ~= nil)) or (s ~= 33)) then
    error(29, 0)
  end
  return nil, "ok", nil, 77, nil
end, 11, nil, 33))
  if ((((r["n"] ~= 6) or (r[1] ~= true)) or (r[2] ~= nil)) or (r[3] ~= "ok")) then
    return false
  end
  if (((r[4] ~= nil) or (r[5] ~= 77)) or (r[6] ~= nil)) then
    return false
  end
  local xok, xv = xpcall(function()
  error(23, 0)
end, function(v)
  return (v * 2)
end)
  if (xok or (xv ~= 46)) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local t = {10, 20, 30}
  if (((#t) ~= 3) or (rawlen(t) ~= 3)) then
    return false
  end
  table["insert"](t, 2, 99)
  if ((t[2] ~= 99) or ((#t) ~= 4)) then
    return false
  end
  local rm = table["remove"](t, 2)
  if ((rm ~= 99) or ((#t) ~= 3)) then
    return false
  end
  local s = {3, 1, 2}
  table["sort"](s)
  if (((s[1] ~= 1) or (s[2] ~= 2)) or (s[3] ~= 3)) then
    return false
  end
  if (table["concat"]({"a", "b", "c"}, ",") ~= "a,b,c") then
    return false
  end
  local mt = {["__index"] = function(_, k)
  return (k .. "!")
end, ["__newindex"] = function(tt, k, v)
  rawset(tt, ("_" .. k), v)
end, ["__add"] = function()
  return 42
end, ["__tostring"] = function()
  return "obj"
end}
  local p = setmetatable({}, mt)
  if (p["abc"] ~= "abc!") then
    return false
  end
  p["k"] = 7
  if (rawget(p, "_k") ~= 7) then
    return false
  end
  if ((((p + p)) ~= 42) or (tostring(p) ~= "obj")) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  if (string["char"](65, 66, 67) ~= "ABC") then
    return false
  end
  if (string["byte"]("ABC", 2) ~= 66) then
    return false
  end
  if (string["sub"]("abcdef", 2, 4) ~= "bcd") then
    return false
  end
  if (string["rep"]("xy", 3) ~= "xyxyxy") then
    return false
  end
  if (string["reverse"]("abc\000") ~= "\000cba") then
    return false
  end
  if (string["format"]("%02x:%s", 15, "ok") ~= "0f:ok") then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  if ((math["min"](9, 3, 7) ~= 3) or (math["max"](9, 3, 7) ~= 9)) then
    return false
  end
  local nan = (0 / 0)
  if ((not ((nan ~= nan))) or (not ((math["huge"] > 1e+308)))) then
    return false
  end
  if (((((7 % 3)) ~= 1) or (((2 ^ 10)) ~= 1024)) or (math["floor"]((7 / 2)) ~= 3)) then
    return false
  end
  if ((((-(3)) ~= (-3)) or (((not nil)) ~= true)) or (((not 0)) ~= false)) then
    return false
  end
  if ((_type(bit32) == "table") and (_type(bit32["bxor"]) == "function")) then
    if (bit32["bxor"](1431655765, 252645135) ~= 1515870810) then
      return false
    end
    if ((bit32["band"](255, 15) ~= 15) or (bit32["bor"](1, 2) ~= 3)) then
      return false
    end
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local co = coroutine["create"](function(a, b)
  local c = coroutine["yield"]((a + b))
  return (c * 2)
end)
  local ok, v = coroutine["resume"](co, 2, 3)
  if ((not ok) or (v ~= 5)) then
    return false
  end
  local ok2, v2 = coroutine["resume"](co, 4)
  if ((not ok2) or (v2 ~= 8)) then
    return false
  end
  if (coroutine["status"](co) ~= "dead") then
    return false
  end
  local w = coroutine["wrap"](function()
  coroutine["yield"](1)
  return 2
end)
  if ((w() ~= 1) or (w() ~= 2)) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local g = game
  if ((_type(g) ~= "userdata") and (_typeof(g) ~= "Instance")) then
    return false
  end
  if (g["ClassName"] ~= "DataModel") then
    return false
  end
  if ((_typeof(workspace) ~= "Instance") or (workspace["Parent"] ~= g)) then
    return false
  end
  local rs = g:GetService("RunService")
  if ((_typeof(rs) ~= "Instance") or (rs["ClassName"] ~= "RunService")) then
    return false
  end
  if (g:GetService("Players") ~= g:GetService("Players")) then
    return false
  end
  if ((Enum["KeyCode"]["W"]["Name"] ~= "W") or (_type(Enum["KeyCode"]["W"]["Value"]) ~= "number")) then
    return false
  end
  if (_typeof(Vector3["new"]()) ~= "Vector3") then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local pl = game:GetService("Players")
  if (_typeof(pl) ~= "Instance") then
    return false
  end
  local lp = pl["LocalPlayer"]
  if ((_typeof(lp) ~= "Instance") or (lp["ClassName"] ~= "Player")) then
    return false
  end
  return true
end)) then
    return false
  end
  if (not check(function()
  local p = Instance["new"]("Part")
  p["Name"] = "fuck your env logger"
  local nameOk = (p["Name"] == "fuck your env logger")
  if (((not nameOk) or (not p:IsA("BasePart"))) or (not p:IsA("PVInstance"))) then
    p:Destroy()
    return false
  end
  p:Destroy()
  return true
end)) then
    return false
  end
  if (not check(function()
  return ((workspace["ClassName"] == "Workspace") and (game["ClassName"] == "DataModel"))
end)) then
    return false
  end
  if (not check(function()
  local p = Instance["new"]("Part")
  p["Name"] = "wow still logging this shit?"
  local sig = p:GetPropertyChangedSignal("Position")
  local ok = ((p["Name"] == "wow still logging this shit?") and (_typeof(sig) == "RBXScriptSignal"))
  p:Destroy()
  return ok
end)) then
    return false
  end
  if (not check(function()
  local f = Instance["new"]("Folder")
  f:SetAttribute("x", 123)
  local v = f:GetAttribute("x")
  f:Destroy()
  return (v == 123)
end)) then
    return false
  end
  if (not check(function()
  local t = setmetatable({}, {["__tostring"] = function()
  return "ok"
end})
  return (tostring(t) == "ok")
end)) then
    return false
  end
  if (not check(function()
  return (Enum["EasingStyle"]["Bounce"]["Name"] == "Bounce")
end)) then
    return false
  end
  if (not check(function()
  local ld = (loadstring or load)
  return ((_type(ld) == "function") and (_type(pcall) == "function"))
end)) then
    return false
  end
  return true
end
local function DEXUTILITYDB95()
  ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
  local _type, _typeof, _pcall = type, typeof, pcall
  local function _check(_fn)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _ok, _result = _pcall(_fn)
    return (_ok and (_result == true))
  end
  local _mark = "nKT2jX3R6BvDyD18dMrfTJMe2oTlloYd0pEjClK1Q5w58EYpZoxXj8CXCMcCEv8S"
  if ((#_mark) ~= 64) then
    return false
  end
  local _markHash = 0
  for _i = 1, (#_mark) do
    _markHash = (((((_markHash * 131) + string["byte"](_mark, _i)) + _i)) % 2147483647)
  end
  if (_markHash ~= 1641658806) then
    return false
  end
  local _seedSet = {{16, 34, 110, 57, 186, 184, 66, 157, 208, 20, 49, 222, 63, 61, 94, 111}, {34, 87, 36, 44, 245, 94, 149, 213, 234, 160, 73, 23, 222, 90, 199, 13, 207}, {208, 232, 4, 176, 12, 174, 42, 179, 171, 125, 135, 180, 73, 239, 153}}
  local _seedHash, _seedCount = 0, 0
  for _si, _seed in ipairs(_seedSet) do
    if (((_type(_seed) ~= "table") or ((#_seed) < 12)) or ((#_seed) > 24)) then
      return false
    end
    for _i = 1, (#_seed) do
      local _byte = _seed[_i]
      if ((((_type(_byte) ~= "number") or ((_byte % 1) ~= 0)) or (_byte < 1)) or (_byte > 255)) then
        return false
      end
      _seedCount = (_seedCount + 1)
      _seedHash = (((((_seedHash * 257) + _byte) + _seedCount)) % 2147483647)
    end
    if ((_si == 1) or (_si == 2)) then
      _seedCount = (_seedCount + 1)
      local _sep = ((((_si == 1) and 257) or 263))
      _seedHash = (((((_seedHash * 257) + _sep) + _seedCount)) % 2147483647)
    end
  end
  if (_seedHash ~= 1751405869) then
    return false
  end
  local function _fold(_seed, _mul, _add, _mod)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _value = 0
    for _i = 1, (#_seed) do
      _value = (((((_value * _mul) + _seed[_i]) + _add)) % _mod)
    end
    return _value
  end
  local _mult = {3, 5, 7, 9, 11, 13, 17, 19, 21, 23, 29, 31, 37, 41, 43, 47, 53, 59}
  local _a, _b, _c = _seedSet[1], _seedSet[2], _seedSet[3]
  local _v1 = _fold(_a, 23, 14, 239)
  if (_v1 == 0) then
    _v1 = 1
  end
  local _v2 = _mult[(((_fold(_a, 37, 3, 18) % 18)) + 1)]
  local _v3 = _fold(_a, 23, 3, 250)
  if (_v3 == 0) then
    _v3 = 1
  end
  local _v4 = _fold(_b, 37, 17, 241)
  if (_v4 == 0) then
    _v4 = 1
  end
  local _v5 = _mult[(((_fold(_b, 13, 3, 18) % 18)) + 1)]
  local _v6 = _fold(_b, 37, 11, 250)
  if (_v6 == 0) then
    _v6 = 1
  end
  local _v7 = _fold(_c, 31, 7, 241)
  if (_v7 == 0) then
    _v7 = 1
  end
  local _v8 = _mult[(((_fold(_c, 17, 9, 18) % 18)) + 1)]
  local _v9 = _fold(_c, 17, 13, 250)
  if (_v9 == 0) then
    _v9 = 1
  end
  local _odd = (((((((((_v1 + _v7) + _v2) + _v8)) % 8)) * 2)) + 1)
  local _offset = ((((_v4 + _v6) + _v9)) % 16)
  local _inverse = 0
  for _candidate = 1, 15 do
    if ((((_odd * _candidate)) % 16) == 1) then
      _inverse = _candidate
      break
    end
  end
  local _schedule = {_v1, _v2, _v3, _v4, _v5, _v6, _v7, _v8, _v9, _odd, _offset, _inverse}
  local _scheduleHash = 0
  for _i = 1, (#_schedule) do
    local _value = _schedule[_i]
    if ((((_type(_value) ~= "number") or ((_value % 1) ~= 0)) or (_value < 0)) or (_value > 255)) then
      return false
    end
    _scheduleHash = (((((_scheduleHash * 193) + _value) + _i)) % 2147483647)
  end
  if (_scheduleHash ~= 188330250) then
    return false
  end
  if (((((((_odd % 2) ~= 1) or (_offset < 0)) or (_offset > 15)) or (_inverse < 1)) or (_inverse > 15)) or ((((_odd * _inverse)) % 16) ~= 1)) then
    return false
  end
  local function _xor(_x, _y)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    _x, _y = (_x % 256), (_y % 256)
    local _result, _power = 0, 1
    for _i = 1, 8 do
      local _xb, _yb = (_x % 2), (_y % 2)
      if (_xb ~= _yb) then
        _result = (_result + _power)
      end
      _x = math["floor"]((((_x - _xb)) / 2))
      _y = math["floor"]((((_y - _yb)) / 2))
      _power = (_power * 2)
    end
    return _result
  end
  if ((_xor(165, 60) ~= 153) or (_xor(153, 60) ~= 165)) then
    return false
  end
  if (not _check(function()
  if ((_type(_VERSION) ~= "string") or (_type(task) ~= "table")) then
    return false
  end
  return ((((_type(task["spawn"]) == "function") and (_type(task["defer"]) == "function")) and (_type(task["delay"]) == "function")) and (_type(task["wait"]) == "function"))
end)) then
    return false
  end
  if (not _check(function()
  local _cf = CFrame["new"](5, 2, 1)
  local _point = Vector3["new"](1, 0, 0)
  local _roundTrip = _cf:PointToObjectSpace(_cf:PointToWorldSpace(_point))
  return ((_typeof(_roundTrip) == "Vector3") and (((_roundTrip - _point))["Magnitude"] < 1e-05))
end)) then
    return false
  end
  if (not _check(function()
  return ((Enum["Font"]["SourceSans"]["Name"] == "SourceSans") and (Enum["EasingStyle"]["Bounce"]["Name"] == "Bounce"))
end)) then
    return false
  end
  if (not _check(function()
  local _part = Instance["new"]("Part")
  local _ok = (_part:IsA("BasePart") and _part:IsA("PVInstance"))
  _part:Destroy()
  return _ok
end)) then
    return false
  end
  if (not _check(function()
  local _tweenService = game:GetService("TweenService")
  local _part = Instance["new"]("Part")
  local _tween = _tweenService:Create(_part, TweenInfo["new"](0.1), {["Transparency"] = 1})
  local _ok = ((_typeof(_tween) == "Instance") and _tween:IsA("Tween"))
  _part:Destroy()
  return _ok
end)) then
    return false
  end
  if (not _check(function()
  return ((_typeof(game:GetService("SoundService")["AmbientReverb"]) == "EnumItem") and (_type(game:GetService("Lighting"):GetMinutesAfterMidnight()) == "number"))
end)) then
    return false
  end
  if (not _check(function()
  local _event = Instance["new"]("BindableEvent")
  local _signalOk = (_typeof(_event["Event"]) == "RBXScriptSignal")
  local _connection = _event["Event"]:Connect(function()

end)
  local _connected = ((_typeof(_connection) == "RBXScriptConnection") and (_connection["Connected"] == true))
  _connection:Disconnect()
  local _disconnected = (_connection["Connected"] == false)
  _event:Destroy()
  return ((_signalOk and _connected) and _disconnected)
end)) then
    return false
  end
  if (not _check(function()
  local _input = game:GetService("UserInputService")
  return ((((_typeof(_input) == "Instance") and (_type(_input["TouchEnabled"]) == "boolean")) and (_type(_input["KeyboardEnabled"]) == "boolean")) and (_typeof(_input:GetLastInputType()) == "EnumItem"))
end)) then
    return false
  end
  if (not _check(function()
  local _gui = game:GetService("GuiService")
  local _topLeft, _bottomRight = _gui:GetGuiInset()
  return ((_typeof(_topLeft) == "Vector2") and (_typeof(_bottomRight) == "Vector2"))
end)) then
    return false
  end
  if (not _check(function()
  local _http = game:GetService("HttpService")
  local _first = _http:GenerateGUID(false)
  local _second = _http:GenerateGUID(false)
  return (((_type(_first) == "string") and ((#_first) == 36)) and (_first ~= _second))
end)) then
    return false
  end
  if (not _check(function()
  local _raycast = RaycastParams["new"]()
  _raycast["CollisionGroup"] = "Default"
  return ((_raycast["IgnoreWater"] == false) and (_raycast["CollisionGroup"] == "Default"))
end)) then
    return false
  end
  local _camera = workspace["CurrentCamera"]
  if (_camera ~= nil) then
    if (not _check(function()
  local _ray = _camera:ScreenPointToRay(100, 100)
  return ((_typeof(_ray["Origin"]) == "Vector3") and (_typeof(_ray["Direction"]) == "Vector3"))
end)) then
      return false
    end
  end
  if (not _check(function()
  local _sample = function(a, b)
  return a, b
end
  return ((_type(debug) == "table") and (_type(debug["info"]) == "function"))
end)) then
    return false
  end
  if (not _check(function()
  local _sample = function(a, b)
  return a, b
end
  local _source, _line, _name = debug["info"](_sample, "sln")
  return (((_type(_source) == "string") and (_type(_line) == "number")) and (_type(_name) == "string"))
end)) then
    return false
  end
  if (not _check(function()
  local _sample = function(a, b)
  return a, b
end
  local _count, _vararg = debug["info"](_sample, "a")
  return ((_type(_count) == "number") and (_type(_vararg) == "boolean"))
end)) then
    return false
  end
  if (not _check(function()
  local _source = debug["info"](1, "s")
  return (_type(_source) == "string")
end)) then
    return false
  end
  if (not _check(function()
  return (((_type(islclosure) == "function") and (islclosure(function()

end) == true)) and (islclosure(print) == false))
end)) then
    return false
  end
  if (not _check(function()
  return (((_type(iscclosure) == "function") and (iscclosure(print) == true)) and (iscclosure(function()

end) == false))
end)) then
    return false
  end
  if (not _check(function()
  return (_type(newcclosure) == "function")
end)) then
    return false
  end
  if (not _check(function()
  local _wrapped = newcclosure(function(_a, _b)
  return (_a + _b)
end)
  return ((_type(_wrapped) == "function") and (_wrapped(19, 23) == 42))
end)) then
    return false
  end
  if (not _check(function()
  local _wrapped = newcclosure(function()
  return true
end)
  return ((iscclosure(_wrapped) == true) and (islclosure(_wrapped) == false))
end)) then
    return false
  end
  if (not _check(function()
  local _sample = function()

end
  local _result = isexecutorclosure(_sample)
  return ((_type(isexecutorclosure) == "function") and (_type(_result) == "boolean"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(checkcaller) == "function") and (_type(checkcaller()) == "boolean"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(getgenv) == "function") and (_type(getgenv()) == "table"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(getrenv) == "function") and (_type(getrenv()) == "table"))
end)) then
    return false
  end
  if (not _check(function()
  return ((_type(getfenv) == "function") and (_type(getfenv(0)) == "table"))
end)) then
    return false
  end
  if (not _check(function()
  if (_type(identifyexecutor) ~= "function") then
    return false
  end
  local _name, _version = identifyexecutor()
  return (_type(_name) == "string")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(hookfunction) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(getgc) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(getconnections) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(getnamecallmethod) == "function")
end)) then
    return false
  end
  if (not _check(function()
  return (_type(printidentity) == "function")
end)) then
    return false
  end
  if (not _check(function()
  if ((_type(setidentity) ~= "function") or (_type(printidentity) ~= "function")) then
    return false
  end
  local _oldIdentity
  local _identityGetter = (getthreadidentity or getidentity)
  if (_type(_identityGetter) == "function") then
    local _got, _value = _pcall(_identityGetter)
    if (_got and (_type(_value) == "number")) then
      _oldIdentity = _value
    end
  end
  local _setOk, _setError = _pcall(setidentity, 5)
  if (not _setOk) then
    return false
  end
  local _printOk, _reported = _pcall(printidentity)
  local _verified = true
  if (_printOk and (_type(_reported) == "number")) then
    _verified = ((_reported == 5))
  elseif (_printOk and (_type(_identityGetter) == "function")) then
    local _readOk, _actual = _pcall(_identityGetter)
    if (_readOk and (_type(_actual) == "number")) then
      _verified = ((_actual == 5))
    end
  end
  if (_oldIdentity ~= nil) then
    _pcall(setidentity, _oldIdentity)
  end
  return (_printOk and _verified)
end)) then
    return false
  end
  return true
end
do
  local ok, res = pcall(function()
  return (__DEXUTILITYJY10() and __DEXUTILITYDB95())
end)
  if ((not ok) or (res ~= true)) then
    warn("[DEXUTILITYVC88] Environment Check Failed")
    return 
  end
  warn("[DEXUTILITYVC88] Environment Tested")
end
return (function()
  local KGvnM = function(u, v)
  local r, p = 0, 1
  for _ = 1, 24 do
    local ub, vb = (u % 2), (v % 2)
    if (ub ~= vb) then
      r = (r + p)
    end
    u = (((u - ub)) / 2)
    v = (((v - vb)) / 2)
    p = (p * 2)
  end
  return r
end
  local Z7Lu = function(x, y, z)
  local h = ((((((x * 1103515) + (y * 12345)) + (z * 7919)) + 17)) % 16777216)
  h = ((((h * 2654435) + 97)) % 16777216)
  h = (((h + math["floor"]((h / 8192)))) % 16777216)
  h = ((((h * 40503) + 12345)) % 16777216)
  return h
end
  local I1s = {10, 29, 219, 240, 134, 20, 169, 42, 111, 37, 114, 209, 243, 212, 161, 77}
  local gbW = function(s)
  local v = 0
  for i = (#s), 1, (-1) do
    local h = ((((3285010 * i) + 13809582)) % 16777216)
    h = ((((h * 2654435) + 97)) % 16777216)
    h = (((h + math["floor"]((h / 8192)))) % 16777216)
    local k = (((I1s[((h % 16) + 1)] + (math["floor"]((h / 65536)) % 256))) % 256)
    v = ((v * 256) + (((string["byte"](s, i) - k)) % 256))
  end
  return v
end
  local mpsR0t = function(k1, k2, k3, k4)
  local e1 = k1
  local a1, b1 = (k1 % 16777216), (math["floor"]((k1 / 16777216)) % 16777216)
  local a2 = (k2 % 16777216)
  local a3, b3 = (k3 % 16777216), (math["floor"]((k3 / 16777216)) % 16777216)
  local a4 = (k4 % 16777216)
  local VWfGPM, GRc, w3V = 0, a3, b3
  local G3Sfz = {}
  local NXS = 256
  local lwG, N5gC7 = a1, b1
  local FcWsq, HOqbDT, mqhB = 0, 498855, 996145
  local nC83 = {}
  return {function(v, fid)
  return KGvnM(v, Z7Lu(a3, b3, (fid + 1)))
end, function(id)
  local s = Z7Lu(a1, (id + 1), b1)
  return ((2 * ((s % 128))) + 1), (math["floor"]((s / 256)) % 256)
end, function(i)
  while (VWfGPM <= i) do
    GRc, w3V = w3V, (((((GRc * 1103515) + (w3V * 12345)) + 7919)) % 16777216)
    G3Sfz[VWfGPM] = (w3V % 256)
    VWfGPM = (VWfGPM + 1)
  end
  return G3Sfz[i]
end, function(i, ch, x, ln)
  local sk = Z7Lu((((a3 + 1)) % 16777216), i, (((ch + b3)) % 16777216))
  return Z7Lu((sk + 1), (x + 1), ln)
end, function(j)
  return (((((j * 7) + (a3 * 31)) + (b3 * 17))) % 1000003)
end, function(n, sm)
  return ((((((a3 * 29) + (b3 * 43)) + (n * 131)) + sm)) % 65536)
end, function(x, t, n, pm, pi)
  return KGvnM(t[((((x + e1)) % n) + 1)], ((((x * pm) + pi)) % 256))
end, function(x, t, n, pm, pi)
  return (((t[((((x + e1)) % n) + 1)] + ((((x * pm) + pi)) % 256))) % 256)
end, function(c, s)
  return (((((a2 * 8191) + (c * 65537)) + (s * 257))) % 16777216)
end, function(s)
  return ((((s * 97) + (a2 * 37))) % 256)
end, function(s)
  return ((((s * 131) + (a2 * 53))) % 256)
end, function(i, pm, pi)
  return (((((i * pm) + pi) + (a2 * 37))) % 256)
end, function(i, s)
  return (((a4 + (i * s))) % 256)
end, function(i)
  while (FcWsq <= i) do
    HOqbDT, mqhB = mqhB, (((((HOqbDT * 1103515) + (mqhB * 12345)) + 7919)) % 16777216)
    nC83[FcWsq] = (mqhB % 256)
    FcWsq = (FcWsq + 1)
  end
  return nC83[i]
end, function(i)
  NXS = (NXS - 1)
  lwG, N5gC7 = N5gC7, (((((lwG * 1103515) + (N5gC7 * 12345)) + 7919)) % 16777216)
  return (N5gC7 % ((NXS + 1)))
end}
end
  local QaZDq7 = function(T)
  if (type(T) ~= "table") then
    return nil
  end
  local tok, s1, s2, s3, s4 = T[1], T[2], T[3], T[4], T[5]
  if (((((type(tok) ~= "number") or (type(s1) ~= "number")) or (type(s2) ~= "number")) or (type(s3) ~= "number")) or (type(s4) ~= "number")) then
    return nil
  end
  local tl = (tok % 16777216)
  local th = (math["floor"]((tok / 16777216)) % 16777216)
  return mpsR0t((KGvnM(s1, tl) + (KGvnM(gbW("\218\005\170Zv\127"), th) * 16777216)), (KGvnM(s2, tl) + (KGvnM(gbW(">\166kZv\127"), th) * 16777216)), (KGvnM(s3, tl) + (KGvnM(gbW("X\144\142Zv\127"), th) * 16777216)), (KGvnM(s4, tl) + (KGvnM(gbW("2\004\242Zv\127"), th) * 16777216)))
end
  local qlv
  do
    local function _nLo(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 24 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    qlv = _nLo
  end
  local D21 = (unpack or table["unpack"])
  local EDl = (((getfenv and getfenv())) or _G)
  local j6D
  local IQr
  local vrL
  local xRP
  local qSM
  local Kij
  do
    local function _bx(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _ba(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) and (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _bo(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) or (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    j6D = _ba
    IQr = _bo
    Kij = _bx
    vrL = function(a)
  return (4294967295 - ((a % 4294967296)))
end
    xRP = function(a, c)
  return (((a * ((2 ^ c)))) % 4294967296)
end
    qSM = function(a, c)
  return math["floor"]((a / ((2 ^ c))))
end
  end
  local zWn = setmetatable({}, {["__index"] = function()
  return nil
end})
  zWn = nil
  local function tQ8(HYo, s9A, D58, xCl, iMa, vFF, eUw, VB9, aBs, oGA, ivM, TdO, UXB, jfh, P9g, EKM, KkZ, sw2, Pb9, uhG, MEi, HpH, I24, tFh, uoL, Hgy, bps, wEB)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local VBh = function(s, alpha, _FtVjx, _fnQDo)
  local _XExhVXqmc = {}
  local _qAYWj = 0
  for _, cp in utf8["codes"](alpha) do
    _qAYWj = (_qAYWj + 1)
    _XExhVXqmc[cp] = (_qAYWj - 1)
  end
  local _ejdwCen = {}
  local _CkWzsyh = 0
  for _, cp in utf8["codes"](s) do
    _CkWzsyh = (_CkWzsyh + 1)
    _ejdwCen[_CkWzsyh] = cp
  end
  local _AzZDtUPmA = buffer["create"](_CkWzsyh)
  local _ciCYOycyw = 0
  local _YhVJJIOiU = 1
  while (_YhVJJIOiU <= _CkWzsyh) do
    local _zJQmbdQaW = ((_CkWzsyh - _YhVJJIOiU) + 1)
    if (_zJQmbdQaW > 5) then
      _zJQmbdQaW = 5
    end
    if (_zJQmbdQaW < 2) then
      break
    end
    local _jRSST = 0
    for _ATbgbsa = 0, (_zJQmbdQaW - 1) do
      _jRSST = ((_jRSST * 85) + _XExhVXqmc[_ejdwCen[(_YhVJJIOiU + _ATbgbsa)]])
    end
    for _ATbgbsa = _zJQmbdQaW, 4 do
      _jRSST = ((_jRSST * 85) + 84)
    end
    local _EIsbPvaY = (_zJQmbdQaW - 1)
    if (_EIsbPvaY >= 1) then
      _ciCYOycyw = (_ciCYOycyw + 1)
      local _HHjpsREc = (math["floor"]((_jRSST / (bit32["bxor"](16830035, 52819)))) % 256)
      buffer["writeu8"](_AzZDtUPmA, (_ciCYOycyw - 1), bit32["bxor"](_HHjpsREc, (((_FtVjx + (((_ciCYOycyw - 1)) * _fnQDo))) % 256)))
    end
    if (_EIsbPvaY >= 2) then
      _ciCYOycyw = (_ciCYOycyw + 1)
      local _HHjpsREc = (math["floor"]((_jRSST / 65536)) % 256)
      buffer["writeu8"](_AzZDtUPmA, (_ciCYOycyw - 1), bit32["bxor"](_HHjpsREc, (((_FtVjx + (((_ciCYOycyw - 1)) * _fnQDo))) % 256)))
    end
    if (_EIsbPvaY >= 3) then
      _ciCYOycyw = (_ciCYOycyw + 1)
      local _HHjpsREc = (math["floor"]((_jRSST / 256)) % 256)
      buffer["writeu8"](_AzZDtUPmA, (_ciCYOycyw - 1), bit32["bxor"](_HHjpsREc, (((_FtVjx + (((_ciCYOycyw - 1)) * _fnQDo))) % 256)))
    end
    if (_EIsbPvaY >= 4) then
      _ciCYOycyw = (_ciCYOycyw + 1)
      local _HHjpsREc = (_jRSST % 256)
      buffer["writeu8"](_AzZDtUPmA, (_ciCYOycyw - 1), bit32["bxor"](_HHjpsREc, (((_FtVjx + (((_ciCYOycyw - 1)) * _fnQDo))) % 256)))
    end
    _YhVJJIOiU = (_YhVJJIOiU + 5)
  end
  return buffer["readstring"](_AzZDtUPmA, 0, _ciCYOycyw)
end
    local LMJ = function(_BLTWZUu, _urMmIinX)
  local _MZnCZjb = {["_BLTWZUu"] = _BLTWZUu, ["_urMmIinX"] = _urMmIinX, ["_OstAWNSI"] = 0, ["_EmxDaqj"] = 0, ["_llwfMStb"] = 4294967295}
  return _MZnCZjb
end
    local Ax4 = function(_YlUyEBmrI)
  local _HHjpsREc
  if (_YlUyEBmrI["_OstAWNSI"] < _YlUyEBmrI["_urMmIinX"]) then
    _HHjpsREc = buffer["readu8"](_YlUyEBmrI["_BLTWZUu"], _YlUyEBmrI["_OstAWNSI"])
  else
    _HHjpsREc = 0
  end
  _YlUyEBmrI["_OstAWNSI"] = (_YlUyEBmrI["_OstAWNSI"] + 1)
  return _HHjpsREc
end
    local BlH = function(_YlUyEBmrI)
  if (_YlUyEBmrI["_llwfMStb"] < (bit32["bxor"](16814932, 37716))) then
    _YlUyEBmrI["_llwfMStb"] = bit32["lshift"](_YlUyEBmrI["_llwfMStb"], 8)
    _YlUyEBmrI["_EmxDaqj"] = bit32["bor"](bit32["lshift"](_YlUyEBmrI["_EmxDaqj"], 8), Ax4(_YlUyEBmrI))
  end
end
    local ala = function(_YlUyEBmrI, probs, _qAYWj)
  local _OstAWNSI = probs[_qAYWj]
  local _nDENaL = (bit32["rshift"](_YlUyEBmrI["_llwfMStb"], 11) * _OstAWNSI)
  local _aZNVm
  if (_YlUyEBmrI["_EmxDaqj"] < _nDENaL) then
    _YlUyEBmrI["_llwfMStb"] = _nDENaL
    probs[_qAYWj] = (_OstAWNSI + bit32["rshift"]((2048 - _OstAWNSI), 5))
    _aZNVm = 0
  else
    _YlUyEBmrI["_llwfMStb"] = (_YlUyEBmrI["_llwfMStb"] - _nDENaL)
    _YlUyEBmrI["_EmxDaqj"] = (_YlUyEBmrI["_EmxDaqj"] - _nDENaL)
    probs[_qAYWj] = (_OstAWNSI - bit32["rshift"](_OstAWNSI, 5))
    _aZNVm = 1
  end
  BlH(_YlUyEBmrI)
  return _aZNVm
end
    local dbv = function(_YlUyEBmrI, nbits)
  local _hgxuP = 0
  for _ = 1, nbits do
    _YlUyEBmrI["_llwfMStb"] = bit32["rshift"](_YlUyEBmrI["_llwfMStb"], 1)
    local _JcVqM
    if (_YlUyEBmrI["_EmxDaqj"] >= _YlUyEBmrI["_llwfMStb"]) then
      _YlUyEBmrI["_EmxDaqj"] = (_YlUyEBmrI["_EmxDaqj"] - _YlUyEBmrI["_llwfMStb"])
      _JcVqM = 1
    else
      _JcVqM = 0
    end
    _hgxuP = ((_hgxuP * 2) + _JcVqM)
    BlH(_YlUyEBmrI)
  end
  return _hgxuP
end
    local O3p = function(_YlUyEBmrI, probs, _wEagLa, nbits)
  local _KMLCh = 1
  for _ = 1, nbits do
    _KMLCh = ((_KMLCh * 2) + ala(_YlUyEBmrI, probs, (_wEagLa + _KMLCh)))
  end
  return (_KMLCh - bit32["lshift"](1, nbits))
end
    local YCN = function(_YlUyEBmrI, probs, _wEagLa, nbits)
  local _KMLCh = 1
  local _hgxuP = 0
  for _qAYWj = 0, (nbits - 1) do
    local _HHjpsREc = ala(_YlUyEBmrI, probs, (_wEagLa + _KMLCh))
    _KMLCh = ((_KMLCh * 2) + _HHjpsREc)
    _hgxuP = (_hgxuP + bit32["lshift"](_HHjpsREc, _qAYWj))
  end
  return _hgxuP
end
    local lhh = function(_nmLgiTRP, _RMlMiwQE, _Wcrtxtt, _mabypJH, _YgukleRrt)
  local mVD = (bit32["bxor"](50026, 51050))
  local egg = (bit32["bxor"](9557, 9813))
  local _okRlNE = buffer["fromstring"](_nmLgiTRP)
  local _qbnRvT = (#_nmLgiTRP)
  local _YlUyEBmrI = LMJ(_okRlNE, _qbnRvT)
  Ax4(_YlUyEBmrI)
  for _ = 1, 4 do
    _YlUyEBmrI["_EmxDaqj"] = bit32["bor"](bit32["lshift"](_YlUyEBmrI["_EmxDaqj"], 8), Ax4(_YlUyEBmrI))
  end
  local _VCGIBpLT = bit32["lshift"](1, _YgukleRrt)
  local _qAWovxlMR = (_VCGIBpLT - 1)
  local _KIkfXeHZX = (bit32["lshift"](1, _mabypJH) - 1)
  local _hYAmWXG, _mLLnAbuBJ = {}, {}
  for s = 0, 11 do
    _hYAmWXG[s] = {}
    _mLLnAbuBJ[s] = {}
    for _OstAWNSI = 0, (_VCGIBpLT - 1) do
      _hYAmWXG[s][_OstAWNSI] = mVD
      _mLLnAbuBJ[s][_OstAWNSI] = mVD
    end
  end
  local _dKcixbeSn, _loPFHpVe, _DYlmCzXN, _ERzlhTyc = {}, {}, {}, {}
  for s = 0, 11 do
    _dKcixbeSn[s] = mVD
    _loPFHpVe[s] = mVD
    _DYlmCzXN[s] = mVD
    _ERzlhTyc[s] = mVD
  end
  local _IltNeTRgR = {}
  for _qAYWj = 0, 3 do
    _IltNeTRgR[_qAYWj] = {}
    for _ATbgbsa = 0, 64 do
      _IltNeTRgR[_qAYWj][_ATbgbsa] = mVD
    end
  end
  local _NVoHsHpnC = {}
  for _qAYWj = 0, 114 do
    _NVoHsHpnC[_qAYWj] = mVD
  end
  local _QrheCB = {}
  for _qAYWj = 0, 16 do
    _QrheCB[_qAYWj] = mVD
  end
  local function newLenDec()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _gigUvFEie = {["choice"] = {mVD, mVD}, ["low"] = {}, ["mid"] = {}, ["high"] = {}}
    for _OstAWNSI = 0, (_VCGIBpLT - 1) do
      _gigUvFEie["low"][_OstAWNSI] = {}
      _gigUvFEie["mid"][_OstAWNSI] = {}
      for _qAYWj = 0, 8 do
        _gigUvFEie["low"][_OstAWNSI][_qAYWj] = mVD
        _gigUvFEie["mid"][_OstAWNSI][_qAYWj] = mVD
      end
    end
    for _qAYWj = 0, 256 do
      _gigUvFEie["high"][_qAYWj] = mVD
    end
    return _gigUvFEie
  end
  local function decodeLen(_gigUvFEie, _ddjCXGMy)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    if (ala(_YlUyEBmrI, _gigUvFEie["choice"], 1) == 0) then
      return O3p(_YlUyEBmrI, _gigUvFEie["low"][_ddjCXGMy], 0, 3)
    end
    if (ala(_YlUyEBmrI, _gigUvFEie["choice"], 2) == 0) then
      return (8 + O3p(_YlUyEBmrI, _gigUvFEie["mid"][_ddjCXGMy], 0, 3))
    end
    return (16 + O3p(_YlUyEBmrI, _gigUvFEie["high"], 0, 8))
  end
  local _YZUuqbHrN = newLenDec()
  local _TVylqkTP = newLenDec()
  local _vvRpLbPM = {}
  local _XUHlpEOX = bit32["lshift"](egg, (_Wcrtxtt + _mabypJH))
  for _qAYWj = 0, _XUHlpEOX do
    _vvRpLbPM[_qAYWj] = mVD
  end
  local _NPlmth = 0
  local _tmAQg, _QtkZJ, _QlJfy, _IKoTCmUk = 0, 0, 0, 0
  local _AzZDtUPmA = buffer["create"]((((_RMlMiwQE > 0) and _RMlMiwQE) or 1))
  local _jqquSvYTi = 0
  while (_jqquSvYTi < _RMlMiwQE) do
    local _ddjCXGMy = (_jqquSvYTi % _VCGIBpLT)
    if (ala(_YlUyEBmrI, _hYAmWXG[_NPlmth], _ddjCXGMy) == 0) then
      local _QvYztCfh = 0
      if (_jqquSvYTi > 0) then
        _QvYztCfh = buffer["readu8"](_AzZDtUPmA, (_jqquSvYTi - 1))
      end
      local _bhUOy = (bit32["lshift"](bit32["band"](_jqquSvYTi, _KIkfXeHZX), _Wcrtxtt) + bit32["rshift"](_QvYztCfh, (8 - _Wcrtxtt)))
      local _wEagLa = (_bhUOy * egg)
      local _KMLCh = 1
      if (_NPlmth < 7) then
        while (_KMLCh < 256) do
          _KMLCh = ((_KMLCh * 2) + ala(_YlUyEBmrI, _vvRpLbPM, (_wEagLa + _KMLCh)))
        end
      else
        local _NfFzvT = buffer["readu8"](_AzZDtUPmA, ((_jqquSvYTi - _tmAQg) - 1))
        while (_KMLCh < 256) do
          _NfFzvT = bit32["band"]((_NfFzvT * 2), 511)
          local _RrSOVXm = bit32["band"](bit32["rshift"](_NfFzvT, 8), 1)
          local _HHjpsREc = ala(_YlUyEBmrI, _vvRpLbPM, ((_wEagLa + bit32["lshift"]((1 + _RrSOVXm), 8)) + _KMLCh))
          _KMLCh = ((_KMLCh * 2) + _HHjpsREc)
          if (_RrSOVXm ~= _HHjpsREc) then
            while (_KMLCh < 256) do
              _KMLCh = ((_KMLCh * 2) + ala(_YlUyEBmrI, _vvRpLbPM, (_wEagLa + _KMLCh)))
            end
            break
          end
        end
      end
      buffer["writeu8"](_AzZDtUPmA, _jqquSvYTi, (_KMLCh % 256))
      _jqquSvYTi = (_jqquSvYTi + 1)
      if (_NPlmth < 4) then
        _NPlmth = 0
      elseif (_NPlmth < 10) then
        _NPlmth = (_NPlmth - 3)
      else
        _NPlmth = (_NPlmth - 6)
      end
    else
      local _TaHXBrzXw
      if (ala(_YlUyEBmrI, _dKcixbeSn, _NPlmth) == 1) then
        if (ala(_YlUyEBmrI, _loPFHpVe, _NPlmth) == 0) then
          if (ala(_YlUyEBmrI, _mLLnAbuBJ[_NPlmth], _ddjCXGMy) == 0) then
            _NPlmth = ((((_NPlmth < 7)) and 9) or 11)
            buffer["writeu8"](_AzZDtUPmA, _jqquSvYTi, buffer["readu8"](_AzZDtUPmA, ((_jqquSvYTi - _tmAQg) - 1)))
            _jqquSvYTi = (_jqquSvYTi + 1)
            _TaHXBrzXw = (-1)
          end
        else
          local _SGdjjT
          if (ala(_YlUyEBmrI, _DYlmCzXN, _NPlmth) == 0) then
            _SGdjjT = _QtkZJ
          else
            if (ala(_YlUyEBmrI, _ERzlhTyc, _NPlmth) == 0) then
              _SGdjjT = _QlJfy
            else
              _SGdjjT = _IKoTCmUk
              _IKoTCmUk = _QlJfy
            end
            _QlJfy = _QtkZJ
          end
          _QtkZJ = _tmAQg
          _tmAQg = _SGdjjT
        end
        if (_TaHXBrzXw ~= (-1)) then
          _TaHXBrzXw = (decodeLen(_TVylqkTP, _ddjCXGMy) + 2)
          _NPlmth = ((((_NPlmth < 7)) and 8) or 11)
        end
      else
        _IKoTCmUk, _QlJfy, _QtkZJ = _QlJfy, _QtkZJ, _tmAQg
        _TaHXBrzXw = (decodeLen(_YZUuqbHrN, _ddjCXGMy) + 2)
        _NPlmth = ((((_NPlmth < 7)) and 7) or 10)
        local _xTZElc = (_TaHXBrzXw - 2)
        if (_xTZElc > 3) then
          _xTZElc = 3
        end
        local _bevJygxh = O3p(_YlUyEBmrI, _IltNeTRgR[_xTZElc], 0, 6)
        if (_bevJygxh < 4) then
          _tmAQg = _bevJygxh
        else
          local _cGlMUU = (bit32["rshift"](_bevJygxh, 1) - 1)
          _tmAQg = bit32["lshift"](bit32["bor"](2, bit32["band"](_bevJygxh, 1)), _cGlMUU)
          if (_bevJygxh < 14) then
            _tmAQg = (_tmAQg + YCN(_YlUyEBmrI, _NVoHsHpnC, (_tmAQg - _bevJygxh), _cGlMUU))
          else
            _tmAQg = (_tmAQg + bit32["lshift"](dbv(_YlUyEBmrI, (_cGlMUU - 4)), 4))
            _tmAQg = (_tmAQg + YCN(_YlUyEBmrI, _QrheCB, 0, 4))
          end
        end
      end
      if (_TaHXBrzXw ~= (-1)) then
        for _ = 1, _TaHXBrzXw do
          if (_jqquSvYTi >= _RMlMiwQE) then
            break
          end
          buffer["writeu8"](_AzZDtUPmA, _jqquSvYTi, buffer["readu8"](_AzZDtUPmA, ((_jqquSvYTi - _tmAQg) - 1)))
          _jqquSvYTi = (_jqquSvYTi + 1)
        end
      end
    end
  end
  return _AzZDtUPmA
end
    local ZVI = function(_ZUEPrGVVy, _ivRPqUsw, maskKey, maskStep, _RMlMiwQE, _Wcrtxtt, _mabypJH, _YgukleRrt)
  return lhh(VBh(_ZUEPrGVVy, _ivRPqUsw, maskKey, maskStep), _RMlMiwQE, _Wcrtxtt, _mabypJH, _YgukleRrt)
end
    local mHG_unp
    local mHG_done
    local function mHG_rb(i)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((string["byte"](oGA, (i + 1)) - HYo[3](i))) % 256)
    end
    local function mHG_pm(pos)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((((pos * 131) + (ivM * 17)) + 73)) % 256)
    end
    local function mHG_dec()
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      if mHG_done then
        return mHG_unp
      end
      mHG_done = true
      local mHG_buf = buffer["create"](P9g)
      local mHG_dl = (jfh - 3)
      local mHG_m = 7
      for mHG_i = 0, (mHG_dl - 1) do
        mHG_m = ((((((mHG_m * 131) + string["byte"](oGA, (mHG_i + 1))) + (mHG_i * 7)) + (HYo[3](mHG_i) * 31))) % 1000003)
      end
      local mHG_t = ((string["byte"](oGA, (mHG_dl + 1)) + (string["byte"](oGA, (mHG_dl + 2)) * 256)) + (string["byte"](oGA, (mHG_dl + 3)) * 65536))
      if (mHG_t ~= mHG_m) then
        return nil
      end
      local mHG_n = (mHG_rb(12) + (mHG_rb(13) * 256))
      if ((mHG_n < 1) or ((25 + (mHG_n * 14)) > jfh)) then
        return nil
      end
      local mHG_hp = (14 + (mHG_n * 14))
      if ((mHG_hp + 8) ~= mHG_dl) then
        return nil
      end
      local mHG_h = 0
      for mHG_i = 1, mHG_n do
        local mHG_e = (14 + (((mHG_i - 1)) * 14))
        local mHG_f = {}
        local mHG_o = mHG_e
        for mHG_k = 1, 4 do
          local mHG_id = mHG_rb(((8 + mHG_k) - 1))
          local mHG_w = ((((mHG_id == 1)) and 2) or 4)
          local mHG_v = (mHG_rb(mHG_o) + (mHG_rb((mHG_o + 1)) * 256))
          if (mHG_w == 4) then
            mHG_v = ((mHG_v + (mHG_rb((mHG_o + 2)) * 65536)) + (mHG_rb((mHG_o + 3)) * 16777216))
          end
          mHG_f[mHG_id] = mHG_v
          mHG_o = (mHG_o + mHG_w)
        end
        local mHG_st = (mHG_f[0] - 1)
        local mHG_ln = mHG_f[1]
        local mHG_of = mHG_f[2]
        local mHG_wt = mHG_f[3]
        if (((((mHG_st < 0) or (mHG_ln < 1)) or (mHG_of < jfh)) or ((mHG_of + mHG_ln) > EKM)) or ((mHG_st + mHG_ln) > P9g)) then
          return nil
        end
        local mHG_d = 7
        for mHG_j = 0, (mHG_ln - 1) do
          local mHG_x = (mHG_st + mHG_j)
          local mHG_v = (((string["byte"](oGA, ((mHG_of + mHG_j) + 1)) - HYo[4](mHG_i, mHG_h, mHG_x, mHG_ln))) % 256)
          mHG_v = (((UXB[(mHG_v + 1)] - HYo[8](mHG_x, VB9, aBs, I24, tFh))) % 256)
          mHG_v = qlv(mHG_v, HYo[7](mHG_x, vFF, eUw, MEi, HpH))
          mHG_v = qlv(mHG_v, HYo[13](mHG_x, sw2))
          buffer["writeu8"](mHG_buf, mHG_x, mHG_v)
          mHG_d = (((((mHG_d * 131) + mHG_v) + HYo[5](mHG_j))) % 1000003)
        end
        if ((mHG_wt ~= 0) and (mHG_d ~= mHG_wt)) then
          return nil
        end
        mHG_h = mHG_d
      end
      local mHG_raw = lhh(buffer["tostring"](mHG_buf), KkZ, uoL, Hgy, bps)
      if (not mHG_raw) then
        return nil
      end
      local mHG_mb = buffer["create"](KkZ)
      for mHG_i = 0, (KkZ - 1) do
        buffer["writeu8"](mHG_mb, mHG_i, (((buffer["readu8"](mHG_raw, mHG_i) + mHG_pm(mHG_i))) % 256))
      end
      mHG_raw = nil
      mHG_unp = mHG_mb
      return mHG_unp
    end
    local function GMN(proto)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local mHG_u = mHG_dec()
      if (not mHG_u) then
        return nil
      end
      local mHG_off = HYo[1](proto["Mmt"], 1)
      local mHG_bl = HYo[1](proto["yVo"], 2)
      if (((mHG_off < 0) or (mHG_bl < 8)) or ((mHG_off + mHG_bl) > KkZ)) then
        return nil
      end
      local mHG_pb = buffer["create"](mHG_bl)
      for mHG_i = 0, (mHG_bl - 1) do
        buffer["writeu8"](mHG_pb, mHG_i, (((buffer["readu8"](mHG_u, (mHG_off + mHG_i)) - mHG_pm((mHG_off + mHG_i)))) % 256))
      end
      return mHG_pb
    end
    for sAK = 1, wEB do
      local zSa = iMa[sAK]
      if (type(zSa) ~= "table") then
        do
          return function()

end
        end
      end
      if (type(zSa["fMH"]) ~= "table") then
        do
          return function()

end
        end
      end
      local zSa_off = HYo[1](zSa["Mmt"], 1)
      local zSa_bl = HYo[1](zSa["yVo"], 2)
      if (((type(zSa_off) ~= "number") or (zSa_off < 0)) or (zSa_bl < 8)) then
        do
          return function()

end
        end
      end
      if ((zSa_off + zSa_bl) > KkZ) then
        do
          return function()

end
        end
      end
    end
    for sAK = 1, wEB do
      setmetatable(iMa[sAK], {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    end
    local PnC = {}
    local e9n = {}
    for sAK = 0, 255 do
      e9n[(sAK + 1)] = sAK
    end
    for sAK = 255, 1, (-1) do
      local sN9 = HYo[15](sAK)
      e9n[(sAK + 1)], e9n[(sN9 + 1)] = e9n[(sN9 + 1)], e9n[(sAK + 1)]
    end
    for sAK = 0, 255 do
      PnC[(sAK + 1)] = string["byte"](TdO, (e9n[(sAK + 1)] + 1))
    end
    local Wh3
    Wh3 = function(e2L, qRC, ...)
  local Mdt = {...}
  local Boj = select("#", ...)
  local YoM = GMN(e2L)
  if (not YoM) then
    return 
  end
  local NQP = (buffer["readu8"](YoM, 0) + (buffer["readu8"](YoM, 1) * 256))
  local HOj = buffer["readu8"](YoM, 2)
  local rlp = (buffer["readu8"](YoM, 4) + (buffer["readu8"](YoM, 5) * 256))
  local XRk = (buffer["readu8"](YoM, 6) + (buffer["readu8"](YoM, 7) * 256))
  local GPq = {}
  local AMT = buffer["readu8"](YoM, 3)
  for sAK = 1, NQP do
    GPq[((AMT + sAK) - 1)] = Mdt[sAK]
  end
  local dZj = e2L["fMH"]
  local YMK = 1
  local tgM = (AMT + NQP)
  local Xjg
  local SLy = HYo[1](e2L["m0D"], 3)
  local sQC = HYo[1](e2L["sQC"], 4)
  local fAh = HYo[1](e2L["fAh"], 5)
  local jQ8 = function(Osu)
  local _h = (((((((sQC * ((Osu + 1))) + (fAh * 7919)) + (SLy * 2654435)) + (Osu * 40503)) + 17)) % 16777216)
  _h = ((((_h * 2654435) + 97)) % 16777216)
  _h = (((_h + math["floor"]((_h / 8192)))) % 16777216)
  return (_h % 65536)
end
  local FC7, UJn = HYo[2](SLy)
  local UAH = 1
  for GuM = 1, 8 do
    UAH = (((UAH * ((2 - (FC7 * UAH))))) % 256)
  end
  local uby = HYo[1](e2L["yVo"], 2)
  local NrQ = function(zDn)
  if (zDn <= 63) then
    if (zDn <= 38) then
      if (zDn <= 15) then
        if (zDn <= 7) then
          if (zDn <= 3) then
            if (zDn <= 2) then
              if (zDn <= 1) then
                if (zDn == 1) then
                  GPq[42] = (((GPq[38] or 0)) + 8)
                else
                  return 
                end
              else
                if (zDn == 2) then
                  local _junk = (((YMK % 7)) + 1)
                else
                  return 
                end
              end
            else
              if (zDn == 3) then
                local f3C = 18443
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                GPq[MLg] = GPq[COf]
              else
                return 
              end
            end
          else
            if (zDn <= 4) then
              if (zDn == 4) then
                GPq[26] = (GPq[1] or 0)
              else
                return 
              end
            else
              if (zDn <= 6) then
                if (zDn <= 5) then
                  if (zDn == 5) then
                    local DQf = 14263
                    local MLg = ((((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536)) - 32768)
                    YMK = (YMK + 2)
                    YMK = (YMK + MLg)
                  else
                    return 
                  end
                else
                  if (zDn == 6) then
                    local i5R = 64644
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg][1] = GPq[COf]
                  else
                    return 
                  end
                end
              else
                if (zDn == 7) then
                  local K9c = 5252
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local FnN = D58[(COf + 1)]
                  local eeT
                  if (FnN and (FnN[1] == 0)) then
                    eeT = s9A[FnN[2]][FnN[3]]
                  else
                    eeT = xCl((COf + 1), SLy)
                  end
                  EDl[eeT] = GPq[MLg]
                else
                  return 
                end
              end
            end
          end
        else
          if (zDn <= 9) then
            if (zDn <= 8) then
              if (zDn == 8) then
                local oWV = 38951
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                GPq[MLg] = ((COf ~= 0))
                if (lMY ~= 0) then
                  YMK = ((YMK + 1) + 6)
                end
              else
                return 
              end
            else
              if (zDn == 9) then
                local PSQ = 53343
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local pLV = GPq[COf]
                GPq[MLg] = (pLV / GPq[lMY])
              else
                return 
              end
            end
          else
            if (zDn <= 11) then
              if (zDn <= 10) then
                if (zDn == 10) then
                  local _junk = (((YMK % 7)) + 3)
                else
                  return 
                end
              else
                if (zDn == 11) then
                  local BCk = 42053
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local IoI = D58[(COf + 1)]
                  local RZr
                  if (IoI and (IoI[1] == 0)) then
                    RZr = s9A[IoI[2]][IoI[3]]
                  else
                    RZr = xCl((COf + 1), SLy)
                  end
                  GPq[MLg] = RZr
                else
                  return 
                end
              end
            else
              if (zDn <= 13) then
                if (zDn <= 12) then
                  if (zDn == 12) then
                    local WlZ = 21388
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local _t6w = GPq[MLg]
                    local _ezT
                    if (COf == 0) then
                      _ezT = ((tgM - MLg) - 1)
                    else
                      _ezT = (COf - 1)
                    end
                    local _UzV = table["pack"](_t6w(D21(GPq, (MLg + 1), (MLg + _ezT))))
                    local _ijX = _UzV["n"]
                    if (lMY == 0) then
                      for _ppx = 1, _ijX do
                        GPq[((MLg + _ppx) - 1)] = _UzV[_ppx]
                      end
                      tgM = (MLg + _ijX)
                    else
                      local _Qhv = (lMY - 1)
                      for _ppx = 1, _Qhv do
                        GPq[((MLg + _ppx) - 1)] = _UzV[_ppx]
                      end
                    end
                  else
                    return 
                  end
                else
                  if (zDn == 13) then
                    GPq[7] = (((GPq[32] or 0)) + 0)
                  else
                    return 
                  end
                end
              else
                if (zDn <= 14) then
                  if (zDn == 14) then
                    GPq[43] = (((GPq[39] or 0)) + 5)
                  else
                    return 
                  end
                else
                  if (zDn == 15) then
                    local d2l = 20140
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local sQR = D58[(COf + 1)]
                    local rNl
                    if (sQR and (sQR[1] == 0)) then
                      rNl = s9A[sQR[2]][sQR[3]]
                    else
                      rNl = xCl((COf + 1), SLy)
                    end
                    GPq[MLg][rNl] = GPq[lMY]
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      else
        if (zDn <= 26) then
          if (zDn <= 21) then
            if (zDn <= 17) then
              if (zDn <= 16) then
                if (zDn == 16) then
                  local SgZ = 34798
                  local COf = ((((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536)) - 32768)
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg] = (GPq[MLg] + GPq[(MLg + 2)])
                  local _Akh = GPq[(MLg + 2)]
                  local _ppx = GPq[MLg]
                  local _rQT = GPq[(MLg + 1)]
                  if ((((_Akh >= 0) and (_ppx <= _rQT))) or (((_Akh < 0) and (_ppx >= _rQT)))) then
                    GPq[(MLg + 3)] = _ppx
                    YMK = (YMK + COf)
                  end
                else
                  return 
                end
              else
                if (zDn == 17) then
                  local onB = 38324
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local XfR = GPq[COf]
                  GPq[MLg] = (XfR + GPq[lMY])
                else
                  return 
                end
              end
            else
              if (zDn <= 19) then
                if (zDn <= 18) then
                  if (zDn == 18) then
                    local rl1 = 58405
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local _tR5 = HYo[1](dZj[(COf + 1)], ((16 + COf) + 1))
                    local _K0Y = iMa[_tR5]
                    local _nb = GMN(_K0Y)
                    local _MT6 = 0
                    if _nb then
                      _MT6 = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                    end
                    local _mIf = {}
                    for _ppx = 1, _MT6 do
                      local _mmR = (((UAH * ((((buffer["readu8"](YoM, (YMK + 7)) - UJn)) % 256)))) % 256)
                      YMK = (YMK + 1)
                      if (((_mmR == qlv(189, 248)) or (_mmR == qlv(127, qlv(127, qlv(35, 197)))))) then
                        local _nIt = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        local _XDf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        _mIf[_ppx] = GPq[_nIt]
                      else
                        local _nIt = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        local _XDf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        _mIf[_ppx] = qRC[(_nIt + 1)]
                      end
                    end
                    local _Rgi = _K0Y
                    GPq[MLg] = function(...)
  return Wh3(_Rgi, _mIf, ...)
end
                  else
                    return 
                  end
                else
                  if (zDn == 19) then
                    local Dt9 = 59993
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local BXf = D58[(COf + 1)]
                    local yWg
                    if (BXf and (BXf[1] == 0)) then
                      yWg = s9A[BXf[2]][BXf[3]]
                    else
                      yWg = xCl((COf + 1), SLy)
                    end
                    GPq[MLg] = yWg
                  else
                    return 
                  end
                end
              else
                if (zDn <= 20) then
                  if (zDn == 20) then
                    local CDQ = 57515
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = {GPq[COf]}
                  else
                    return 
                  end
                else
                  if (zDn == 21) then
                    local bGA = 55163
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local zSV = GPq[COf]
                    GPq[MLg] = (zSV + GPq[lMY])
                  else
                    return 
                  end
                end
              end
            end
          else
            if (zDn <= 23) then
              if (zDn <= 22) then
                if (zDn == 22) then
                  local Suh = 5105
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local hBE = D58[(lMY + 1)]
                  local nBq
                  if (hBE and (hBE[1] == 0)) then
                    nBq = s9A[hBE[2]][hBE[3]]
                  else
                    nBq = xCl((lMY + 1), SLy)
                  end
                  GPq[MLg] = GPq[COf][nBq]
                else
                  return 
                end
              else
                if (zDn == 23) then
                  GPq[31] = nil
                else
                  return 
                end
              end
            else
              if (zDn <= 25) then
                if (zDn <= 24) then
                  if (zDn == 24) then
                    local fvp = 20440
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = (-GPq[COf])
                  else
                    return 
                  end
                else
                  if (zDn == 25) then
                    GPq[33] = (((GPq[35] or 0)) + 4)
                  else
                    return 
                  end
                end
              else
                if (zDn == 26) then
                  local Lue = 61305
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg][GPq[COf]] = GPq[lMY]
                else
                  return 
                end
              end
            end
          end
        else
          if (zDn <= 33) then
            if (zDn <= 30) then
              if (zDn <= 29) then
                if (zDn <= 27) then
                  if (zDn == 27) then
                    local e9O = 7717
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    if (((GPq[COf] < GPq[lMY])) ~= ((MLg ~= 0))) then
                      YMK = ((YMK + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (zDn == 29) then
                    GPq[(tgM + 1)] = GPq[tgM]
                  else
                    return 
                  end
                end
              else
                if (zDn == 30) then
                  GPq[35] = (((GPq[4] or 0)) + 4)
                else
                  return 
                end
              end
            else
              if (zDn <= 31) then
                if (zDn == 31) then
                  GPq[56] = (((GPq[53] or 0)) + 8)
                else
                  return 
                end
              else
                if (zDn <= 32) then
                  if (zDn == 32) then
                    local _junk = (((YMK % 7)) + 3)
                  else
                    return 
                  end
                else
                  if (zDn == 33) then
                    local Ln1 = 6488
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = (GPq[COf] - GPq[lMY])
                  else
                    return 
                  end
                end
              end
            end
          else
            if (zDn <= 34) then
              if (zDn == 34) then
                local cVX = 54077
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                GPq[MLg] = (GPq[COf] % GPq[lMY])
              else
                return 
              end
            else
              if (zDn <= 37) then
                if (zDn <= 35) then
                  if (zDn == 35) then
                    local kMA = 45202
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local wKj = GPq[COf]
                    GPq[MLg] = (wKj / GPq[lMY])
                  else
                    return 
                  end
                else
                  if (zDn == 37) then
                    local jlX = 46873
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = (GPq[COf] * GPq[lMY])
                  else
                    return 
                  end
                end
              else
                if (zDn == 38) then
                  local Zjj = 11316
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg] = GPq[COf]
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (zDn <= 49) then
        if (zDn <= 44) then
          if (zDn <= 40) then
            if (zDn <= 39) then
              if (zDn == 39) then
                local _junk = GPq[17]
                GPq[38] = _junk
              else
                return 
              end
            else
              if (zDn == 40) then
                local HTP = 36773
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                GPq[MLg][1] = GPq[COf]
              else
                return 
              end
            end
          else
            if (zDn <= 41) then
              if (zDn == 41) then
                local IFU = 13991
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local xJV = D58[(COf + 1)]
                local eIF
                if (xJV and (xJV[1] == 0)) then
                  eIF = s9A[xJV[2]][xJV[3]]
                else
                  eIF = xCl((COf + 1), SLy)
                end
                GPq[MLg] = EDl[eIF]
              else
                return 
              end
            else
              if (zDn <= 42) then
                if (zDn == 42) then
                  local WYp = 44892
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg] = GPq[COf][GPq[lMY]]
                else
                  return 
                end
              else
                if (zDn <= 43) then
                  if (zDn == 43) then
                    GPq[(tgM + 1)] = GPq[tgM]
                  else
                    return 
                  end
                else
                  if (zDn == 44) then
                    local _junk = (((YMK % 7)) + 3)
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (zDn <= 46) then
            if (zDn <= 45) then
              if (zDn == 45) then
                local _junk = (((YMK % 7)) + 7)
              else
                return 
              end
            else
              if (zDn == 46) then
                GPq[37] = nil
              else
                return 
              end
            end
          else
            if (zDn <= 48) then
              if (zDn <= 47) then
                if (zDn == 47) then
                  local a0a = 14858
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg] = (not GPq[COf])
                else
                  return 
                end
              else
                if (zDn == 48) then
                  local _junk = GPq[34]
                  GPq[16] = _junk
                else
                  return 
                end
              end
            else
              if (zDn == 49) then
                local _junk = GPq[31]
                GPq[12] = _junk
              else
                return 
              end
            end
          end
        end
      else
        if (zDn <= 53) then
          if (zDn <= 50) then
            if (zDn == 50) then
              local jkH = 14164
              local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
              YMK = (YMK + 2)
              local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
              YMK = (YMK + 2)
              local _m6C = GPq[MLg]
              local _VCw = (((_m6C ~= nil) and (_m6C ~= false)))
              if (_VCw ~= ((COf ~= 0))) then
                YMK = ((YMK + 1) + 2)
              end
            else
              return 
            end
          else
            if (zDn <= 51) then
              if (zDn == 51) then
                local i60 = 23309
                local COf = ((((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536)) - 32768)
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local _t6w = GPq[MLg]
                local _FOA = GPq[(MLg + 1)]
                local _m6C = GPq[(MLg + 2)]
                local _UzV = {_t6w(_FOA, _m6C)}
                if (_UzV[1] ~= nil) then
                  GPq[(MLg + 2)] = _UzV[1]
                  for _ppx = 1, lMY do
                    GPq[((MLg + 2) + _ppx)] = _UzV[_ppx]
                  end
                  YMK = (YMK + COf)
                end
              else
                return 
              end
            else
              if (zDn <= 52) then
                if (zDn == 52) then
                  local sik = 11835
                  local COf = ((((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536)) - 32768)
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg] = (GPq[MLg] - GPq[(MLg + 2)])
                  YMK = (YMK + COf)
                else
                  return 
                end
              else
                if (zDn == 53) then
                  local yr6 = 37268
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local _t6w = GPq[MLg]
                  local _ezT
                  if (COf == 0) then
                    _ezT = ((tgM - MLg) - 1)
                  else
                    _ezT = (COf - 1)
                  end
                  local _UzV = table["pack"](_t6w(D21(GPq, (MLg + 1), (MLg + _ezT))))
                  local _ijX = _UzV["n"]
                  if (lMY == 0) then
                    for _ppx = 1, _ijX do
                      GPq[((MLg + _ppx) - 1)] = _UzV[_ppx]
                    end
                    tgM = (MLg + _ijX)
                  else
                    local _Qhv = (lMY - 1)
                    for _ppx = 1, _Qhv do
                      GPq[((MLg + _ppx) - 1)] = _UzV[_ppx]
                    end
                  end
                else
                  return 
                end
              end
            end
          end
        else
          if (zDn <= 57) then
            if (zDn <= 54) then
              if (zDn == 54) then
                local hZU = 19454
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local _VCw = GPq[MLg]
                local _I3y = (((lMY - 1)) * 50)
                local _H8c = ((((COf == 0)) and (((tgM - MLg) - 1))) or COf)
                for _ppx = 1, _H8c do
                  _VCw[(_I3y + _ppx)] = GPq[(MLg + _ppx)]
                end
              else
                return 
              end
            else
              if (zDn <= 56) then
                if (zDn == 56) then
                  local MEC = 57538
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local PfI = D58[(COf + 1)]
                  local Ee5
                  if (PfI and (PfI[1] == 0)) then
                    Ee5 = s9A[PfI[2]][PfI[3]]
                  else
                    Ee5 = xCl((COf + 1), SLy)
                  end
                  GPq[MLg][Ee5] = GPq[lMY]
                else
                  return 
                end
              else
                if (zDn == 57) then
                  local OYH = 18762
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local WoL = D58[(COf + 1)]
                  local zW8
                  if (WoL and (WoL[1] == 0)) then
                    zW8 = s9A[WoL[2]][WoL[3]]
                  else
                    zW8 = xCl((COf + 1), SLy)
                  end
                  GPq[MLg] = zW8
                else
                  return 
                end
              end
            end
          else
            if (zDn <= 59) then
              if (zDn <= 58) then
                if (zDn == 58) then
                  local Ge5 = 33175
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local JxO = D58[(lMY + 1)]
                  local G6j
                  if (JxO and (JxO[1] == 0)) then
                    G6j = s9A[JxO[2]][JxO[3]]
                  else
                    G6j = xCl((lMY + 1), SLy)
                  end
                  GPq[(MLg + 1)] = GPq[COf]
                  GPq[MLg] = GPq[COf][G6j]
                else
                  return 
                end
              else
                if (zDn == 59) then
                  local _junk = GPq[44]
                  GPq[38] = _junk
                else
                  return 
                end
              end
            else
              if (zDn <= 60) then
                if (zDn == 60) then
                  local _junk = GPq[2]
                  GPq[30] = _junk
                else
                  return 
                end
              else
                if (zDn <= 62) then
                  if (zDn <= 61) then
                    if (zDn == 61) then
                      local MF4 = 13904
                      local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                      YMK = (YMK + 2)
                      local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                      YMK = (YMK + 2)
                      local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                      YMK = (YMK + 2)
                      if (((GPq[COf] < GPq[lMY])) ~= ((MLg ~= 0))) then
                        YMK = ((YMK + 1) + 2)
                      end
                    else
                      return 
                    end
                  else
                    if (zDn == 62) then
                      local xbP = 46588
                      local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                      YMK = (YMK + 2)
                      local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                      YMK = (YMK + 2)
                      local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                      YMK = (YMK + 2)
                      GPq[MLg] = math["floor"]((GPq[COf] / GPq[lMY]))
                    else
                      return 
                    end
                  end
                else
                  if (zDn == 63) then
                    local Drf = 52441
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = (GPq[lMY] + GPq[COf])
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      end
    end
  else
    if (zDn <= 83) then
      if (zDn <= 71) then
        if (zDn <= 68) then
          if (zDn <= 66) then
            if (zDn <= 64) then
              if (zDn == 64) then
                local zcf = 26738
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local _FOA = GPq[COf]
                for _ppx = (COf + 1), lMY do
                  _FOA = (_FOA .. GPq[_ppx])
                end
                GPq[MLg] = _FOA
              else
                return 
              end
            else
              if (zDn <= 65) then
                if (zDn == 65) then
                  local _junk = (((YMK % 7)) + 9)
                else
                  return 
                end
              else
                if (zDn == 66) then
                  local X2J = 266
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local fBC = D58[(COf + 1)]
                  local OeG
                  if (fBC and (fBC[1] == 0)) then
                    OeG = s9A[fBC[2]][fBC[3]]
                  else
                    OeG = xCl((COf + 1), SLy)
                  end
                  EDl[OeG] = GPq[MLg]
                else
                  return 
                end
              end
            end
          else
            if (zDn <= 67) then
              if (zDn == 67) then
                local _junk = GPq[18]
                GPq[22] = _junk
              else
                return 
              end
            else
              if (zDn == 68) then
                local QlH = 63495
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                GPq[MLg] = GPq[COf][GPq[lMY]]
              else
                return 
              end
            end
          end
        else
          if (zDn <= 69) then
            if (zDn == 69) then
              local HYv = 18384
              local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
              YMK = (YMK + 2)
              local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
              YMK = (YMK + 2)
              local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
              YMK = (YMK + 2)
              if (((GPq[COf] == GPq[lMY])) ~= ((MLg ~= 0))) then
                YMK = ((YMK + 1) + 2)
              end
            else
              return 
            end
          else
            if (zDn <= 70) then
              if (zDn == 70) then
                local pDJ = 14234
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local _m6C = GPq[COf]
                local _VCw = (((_m6C ~= nil) and (_m6C ~= false)))
                if (_VCw == ((lMY ~= 0))) then
                  GPq[MLg] = _m6C
                else
                  YMK = ((YMK + 1) + 2)
                end
              else
                return 
              end
            else
              if (zDn == 71) then
                local CBE = 18176
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                GPq[MLg] = GPq[COf][1]
              else
                return 
              end
            end
          end
        end
      else
        if (zDn <= 75) then
          if (zDn <= 72) then
            if (zDn == 72) then
              local wWH = 24
              local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
              YMK = (YMK + 2)
              local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
              YMK = (YMK + 2)
              GPq[MLg] = qRC[(COf + 1)][1]
            else
              return 
            end
          else
            if (zDn <= 73) then
              if (zDn == 73) then
                local LjU = 43377
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local _t6w = GPq[MLg]
                local _ezT
                if (COf == 0) then
                  _ezT = ((tgM - MLg) - 1)
                else
                  _ezT = (COf - 1)
                end
                local _UzV = table["pack"](_t6w(D21(GPq, (MLg + 1), (MLg + _ezT))))
                local _ijX = _UzV["n"]
                if (lMY == 0) then
                  for _ppx = 1, _ijX do
                    GPq[((MLg + _ppx) - 1)] = _UzV[_ppx]
                  end
                  tgM = (MLg + _ijX)
                else
                  local _Qhv = (lMY - 1)
                  for _ppx = 1, _Qhv do
                    GPq[((MLg + _ppx) - 1)] = _UzV[_ppx]
                  end
                end
              else
                return 
              end
            else
              if (zDn <= 74) then
                if (zDn == 74) then
                  local pBE = 2183
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  qRC[(COf + 1)][1] = GPq[MLg]
                else
                  return 
                end
              else
                if (zDn == 75) then
                  local qNP = 55095
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg] = qRC[(COf + 1)][1]
                else
                  return 
                end
              end
            end
          end
        else
          if (zDn <= 77) then
            if (zDn <= 76) then
              if (zDn == 76) then
                local znz = 41611
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local Haj = D58[(lMY + 1)]
                local ELw
                if (Haj and (Haj[1] == 0)) then
                  ELw = s9A[Haj[2]][Haj[3]]
                else
                  ELw = xCl((lMY + 1), SLy)
                end
                GPq[MLg] = GPq[COf][ELw]
              else
                return 
              end
            else
              if (zDn == 77) then
                local a39 = 41199
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local _m6C = GPq[MLg]
                local _VCw = (((_m6C ~= nil) and (_m6C ~= false)))
                if (_VCw ~= ((COf ~= 0))) then
                  YMK = ((YMK + 1) + 2)
                end
              else
                return 
              end
            end
          else
            if (zDn <= 80) then
              if (zDn <= 79) then
                if (zDn <= 78) then
                  if (zDn == 78) then
                    GPq[37] = (GPq[2] or 0)
                  else
                    return 
                  end
                else
                  if (zDn == 79) then
                    local WCX = 49611
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = GPq[COf][1]
                  else
                    return 
                  end
                end
              else
                if (zDn == 80) then
                  local _junk = GPq[6]
                  GPq[63] = _junk
                else
                  return 
                end
              end
            else
              if (zDn <= 82) then
                if (zDn <= 81) then
                  if (zDn == 81) then
                    local Ojd = 61231
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = math["floor"]((GPq[COf] / GPq[lMY]))
                  else
                    return 
                  end
                else
                  if (zDn == 82) then
                    local WpL = 47610
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local glX = GPq[COf]
                    GPq[MLg] = (glX - GPq[lMY])
                  else
                    return 
                  end
                end
              else
                if (zDn == 83) then
                  local _junk = GPq[52]
                  GPq[30] = _junk
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (zDn <= 106) then
        if (zDn <= 92) then
          if (zDn <= 86) then
            if (zDn <= 85) then
              if (zDn <= 84) then
                if (zDn == 84) then
                  local _junk = GPq[62]
                  GPq[15] = _junk
                else
                  return 
                end
              else
                if (zDn == 85) then
                  GPq[7] = (GPq[1] or 0)
                else
                  return 
                end
              end
            else
              if (zDn == 86) then
                local _junk = (((YMK % 7)) + 2)
              else
                return 
              end
            end
          else
            if (zDn <= 89) then
              if (zDn <= 88) then
                if (zDn <= 87) then
                  if (zDn == 87) then
                    GPq[1] = (((GPq[44] or 0)) + 0)
                  else
                    return 
                  end
                else
                  if (zDn == 88) then
                    local uWa = 56409
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = (GPq[COf] ^ GPq[lMY])
                  else
                    return 
                  end
                end
              else
                if (zDn == 89) then
                  local bBk = 59803
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local Stt = D58[(COf + 1)]
                  local ej6
                  if (Stt and (Stt[1] == 0)) then
                    ej6 = s9A[Stt[2]][Stt[3]]
                  else
                    ej6 = xCl((COf + 1), SLy)
                  end
                  GPq[MLg] = EDl[ej6]
                else
                  return 
                end
              end
            else
              if (zDn <= 91) then
                if (zDn <= 90) then
                  if (zDn == 90) then
                    local vS3 = 21784
                    local MLg = ((((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536)) - 32768)
                    YMK = (YMK + 2)
                    YMK = (YMK + MLg)
                  else
                    return 
                  end
                else
                  if (zDn == 91) then
                    local s23 = 22677
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = {}
                  else
                    return 
                  end
                end
              else
                if (zDn == 92) then
                  local nsg = 1279
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  for _ppx = MLg, (MLg + COf) do
                    GPq[_ppx] = nil
                  end
                else
                  return 
                end
              end
            end
          end
        else
          if (zDn <= 97) then
            if (zDn <= 95) then
              if (zDn <= 94) then
                if (zDn <= 93) then
                  if (zDn == 93) then
                    local P8O = 11796
                  else
                    return 
                  end
                else
                  if (zDn == 94) then
                    local oHa = 45732
                  else
                    return 
                  end
                end
              else
                if (zDn == 95) then
                  GPq[(tgM + 1)] = GPq[tgM]
                else
                  return 
                end
              end
            else
              if (zDn <= 96) then
                if (zDn == 96) then
                  local Mbu = 9764
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg][GPq[COf]] = GPq[lMY]
                else
                  return 
                end
              else
                if (zDn == 97) then
                  GPq[34] = (((GPq[21] or 0)) + 9)
                else
                  return 
                end
              end
            end
          else
            if (zDn <= 102) then
              if (zDn <= 99) then
                if (zDn <= 98) then
                  if (zDn == 98) then
                    local nxX = 23491
                    local MLg = ((((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536)) - 32768)
                    YMK = (YMK + 2)
                    YMK = (YMK + MLg)
                  else
                    return 
                  end
                else
                  if (zDn == 99) then
                    local k5I = 3192
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = (#(GPq[COf]))
                  else
                    return 
                  end
                end
              else
                if (zDn <= 101) then
                  if (zDn <= 100) then
                    if (zDn == 100) then
                      local _junk = GPq[52]
                      GPq[45] = _junk
                    else
                      return 
                    end
                  else
                    if (zDn == 101) then
                      GPq[44] = (GPq[57] or 0)
                    else
                      return 
                    end
                  end
                else
                  if (zDn == 102) then
                    local dWm = 18540
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    GPq[MLg] = (GPq[lMY] * GPq[COf])
                  else
                    return 
                  end
                end
              end
            else
              if (zDn <= 103) then
                if (zDn == 103) then
                  local mST = 62306
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  GPq[MLg] = (GPq[COf] - GPq[lMY])
                else
                  return 
                end
              else
                if (zDn <= 105) then
                  if (zDn <= 104) then
                    if (zDn == 104) then
                      GPq[(tgM + 1)] = GPq[tgM]
                    else
                      return 
                    end
                  else
                    if (zDn == 105) then
                      GPq[42] = nil
                    else
                      return 
                    end
                  end
                else
                  if (zDn == 106) then
                    GPq[31] = (((GPq[58] or 0)) + 3)
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      else
        if (zDn <= 113) then
          if (zDn <= 110) then
            if (zDn <= 107) then
              if (zDn == 107) then
                GPq[46] = (GPq[7] or 0)
              else
                return 
              end
            else
              if (zDn <= 108) then
                if (zDn == 108) then
                  local Pdf = 46707
                  local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                  YMK = (YMK + 2)
                  if (COf == 0) then
                    local _xSy = (Boj - NQP)
                    if (_xSy < 0) then
                      _xSy = 0
                    end
                    for _ppx = 1, _xSy do
                      GPq[((MLg + _ppx) - 1)] = Mdt[(NQP + _ppx)]
                    end
                    tgM = (MLg + _xSy)
                  else
                    local _Qhv = (COf - 1)
                    for _ppx = 1, _Qhv do
                      GPq[((MLg + _ppx) - 1)] = Mdt[(NQP + _ppx)]
                    end
                  end
                else
                  return 
                end
              else
                if (zDn <= 109) then
                  if (zDn == 109) then
                    GPq[29] = (((GPq[60] or 0)) + 2)
                  else
                    return 
                  end
                else
                  if (zDn == 110) then
                    local _junk = GPq[10]
                    GPq[54] = _junk
                  else
                    return 
                  end
                end
              end
            end
          else
            if (zDn <= 112) then
              if (zDn <= 111) then
                if (zDn == 111) then
                  GPq[(tgM + 1)] = GPq[tgM]
                else
                  return 
                end
              else
                if (zDn == 112) then
                  GPq[45] = (((GPq[57] or 0)) + 9)
                else
                  return 
                end
              end
            else
              if (zDn == 113) then
                local CSA = 7045
                local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                YMK = (YMK + 2)
                if (((GPq[COf] <= GPq[lMY])) ~= ((MLg ~= 0))) then
                  YMK = ((YMK + 1) + 2)
                end
              else
                return 
              end
            end
          end
        else
          if (zDn <= 120) then
            if (zDn <= 116) then
              if (zDn <= 114) then
                if (zDn == 114) then
                  GPq[6] = nil
                else
                  return 
                end
              else
                if (zDn <= 115) then
                  if (zDn == 115) then
                    local _junk = GPq[63]
                    GPq[26] = _junk
                  else
                    return 
                  end
                else
                  if (zDn == 116) then
                    local eeM = 41482
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    qRC[(COf + 1)][1] = GPq[MLg]
                  else
                    return 
                  end
                end
              end
            else
              if (zDn <= 118) then
                if (zDn <= 117) then
                  if (zDn == 117) then
                    local twh = 12251
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local _tR5 = HYo[1](dZj[(COf + 1)], ((16 + COf) + 1))
                    local _K0Y = iMa[_tR5]
                    local _nb = GMN(_K0Y)
                    local _MT6 = 0
                    if _nb then
                      _MT6 = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                    end
                    local _mIf = {}
                    for _ppx = 1, _MT6 do
                      local _mmR = (((UAH * ((((buffer["readu8"](YoM, (YMK + 7)) - UJn)) % 256)))) % 256)
                      YMK = (YMK + 1)
                      if (((_mmR == qlv(235, 174)) or (_mmR == qlv(74, qlv(74, 230))))) then
                        local _nIt = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        local _XDf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        _mIf[_ppx] = GPq[_nIt]
                      else
                        local _nIt = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        local _XDf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                        YMK = (YMK + 2)
                        _mIf[_ppx] = qRC[(_nIt + 1)]
                      end
                    end
                    local _Rgi = _K0Y
                    GPq[MLg] = function(...)
  return Wh3(_Rgi, _mIf, ...)
end
                  else
                    return 
                  end
                else
                  if (zDn == 118) then
                    local cQY = 23070
                    local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
                    YMK = (YMK + 2)
                    if (((GPq[COf] == GPq[lMY])) ~= ((MLg ~= 0))) then
                      YMK = ((YMK + 1) + 2)
                    end
                  else
                    return 
                  end
                end
              else
                if (zDn <= 119) then
                  if (zDn == 119) then
                    local _junk = GPq[17]
                    GPq[23] = _junk
                  else
                    return 
                  end
                else
                  if (zDn == 120) then
                    GPq[19] = (GPq[37] or 0)
                  else
                    return 
                  end
                end
              end
            end
          else
            if (zDn <= 121) then
              if (zDn == 121) then
                GPq[44] = (((GPq[41] or 0)) + 0)
              else
                return 
              end
            else
              if (zDn <= 123) then
                if (zDn <= 122) then
                  if (zDn == 122) then
                    local ZL5 = 7716
                    local _ = (1 + 1)
                  else
                    return 
                  end
                else
                  if (zDn == 123) then
                    local B9k = 17039
                    local _ = 0
                  else
                    return 
                  end
                end
              else
                if (zDn <= 124) then
                  if (zDn == 124) then
                    local GEW = 61328
                    do

                    end
                  else
                    return 
                  end
                else
                  if (zDn == 126) then
                    local C9h = 25343
                    local _ = 0
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
  while true do
    if (YMK > (uby - 8)) then
      return 
    end
    local EDN = buffer["readu8"](YoM, (YMK + 7))
    YMK = (YMK + 1)
    local ZDv = (((UAH * ((((EDN - UJn)) % 256)))) % 256)
    if (PnC[(ZDv + 1)] == 28) then
      local y02 = 13940
      local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
      YMK = (YMK + 2)
      local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
      YMK = (YMK + 2)
      if (COf == 0) then
        return D21(GPq, MLg, (tgM - 1))
      elseif (COf == 1) then
        return 
      else
        return D21(GPq, MLg, ((MLg + COf) - 2))
      end
    else
      if (PnC[(ZDv + 1)] == 36) then
        local frI = 33061
        local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
        YMK = (YMK + 2)
        local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
        YMK = (YMK + 2)
        if (COf == 0) then
          return D21(GPq, MLg, (tgM - 1))
        elseif (COf == 1) then
          return 
        else
          return D21(GPq, MLg, ((MLg + COf) - 2))
        end
      else
        if (PnC[(ZDv + 1)] == 55) then
          local qWm = 50224
          local lMY = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
          YMK = (YMK + 2)
          local MLg = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
          YMK = (YMK + 2)
          local COf = (((((buffer["readu8"](YoM, (YMK + 7)) + (buffer["readu8"](YoM, (YMK + 8)) * 256)) - jQ8((YMK - 1)))) % 65536))
          YMK = (YMK + 2)
          local _t6w = GPq[MLg]
          local _ezT
          if (COf == 0) then
            _ezT = ((tgM - MLg) - 1)
          else
            _ezT = (COf - 1)
          end
          return _t6w(D21(GPq, (MLg + 1), (MLg + _ezT)))
        else
          local zDn = (PnC[(ZDv + 1)] or 0)
          if (zDn ~= 0) then
            NrQ(zDn)
          else
            return 
          end
        end
      end
    end
  end
end
    return Wh3
  end
  local GxT = {}
  local LMh = false
  local djl = function()
  local wuB = {240, 10, 176, 178, 225, 143, 48, 119, 5, 5, 19, 193, 116, 217, 190, 134}
  local iT6 = function(s)
  local v = 0
  for i = (#s), 1, (-1) do
    local h = ((((13657951 * i) + 12116089)) % 16777216)
    h = ((((h * 2654435) + 97)) % 16777216)
    h = (((h + math["floor"]((h / 8192)))) % 16777216)
    local k = (((wuB[((h % 16) + 1)] + (math["floor"]((h / 65536)) % 256))) % 256)
    v = ((v * 256) + (((string["byte"](s, i) - k)) % 256))
  end
  return v
end
  local WRx = function(u, v)
  local r, p = 0, 1
  for _ = 1, 24 do
    local ub, vb = (u % 2), (v % 2)
    if (ub ~= vb) then
      r = (r + p)
    end
    u = (((u - ub)) / 2)
    v = (((v - vb)) / 2)
    p = (p * 2)
  end
  return r
end
  local aAj = function()
  local uOc = buffer["create"](4)
  local j9S = buffer["readu32"]((function()
  local b = buffer["create"](4)
  buffer["writef32"](b, 0, 0.5)
  return b
end)(), 0)
  local Q7S = buffer["readu32"]((function()
  local b = buffer["create"](4)
  buffer["writef32"](b, 0, 3.25)
  return b
end)(), 0)
  local npv = (#string["rep"]("xy", 3))
  local xTV = math["floor"]((math["sqrt"](44100) * 1000))
  local w1W = ((((((j9S * 72) + (Q7S * 42)) + (npv * 81)) + 7134440)) % 16777216)
  w1W = ((((w1W * 2654435) + 97)) % 16777216)
  w1W = (((w1W + math["floor"]((w1W / 8192)))) % 16777216)
  local daH = ((((((npv * 16) + (xTV * 18)) + (j9S * 16)) + 3016764)) % 16777216)
  daH = ((((daH * 2654435) + 97)) % 16777216)
  daH = (((daH + math["floor"]((daH / 8192)))) % 16777216)
  return w1W, daH
end
  local AJ4 = function()
  local e8u, uFG, i5M = pcall(aAj)
  if ((((e8u and (type(uFG) == "number")) and (uFG == uFG)) and (type(i5M) == "number")) and (i5M == i5M)) then
    return uFG, i5M
  end
  return 765278, 765279
end
  local IZU = function(_k1, _k2, _m1, _m2)
  return (WRx(iT6(_k1), _m1) + (WRx(iT6(_k2), _m2) * 16777216))
end
  local RpC
  do
    local function _kIL(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 24 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    RpC = _kIL
  end
  local yLV = (unpack or table["unpack"])
  local iUi = (((getfenv and getfenv())) or _G)
  local uKj
  local pK7
  local BBq
  local We1
  local nBo
  local R3Q
  do
    local function _bx(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if (ab ~= bb) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _ba(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) and (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    local function _bo(a, b)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local r, p = 0, 1
      for _ = 1, 32 do
        local ab, bb = (a % 2), (b % 2)
        if ((ab == 1) or (bb == 1)) then
          r = (r + p)
        end
        a = (((a - ab)) / 2)
        b = (((b - bb)) / 2)
        p = (p * 2)
      end
      return r
    end
    uKj = _ba
    pK7 = _bo
    R3Q = _bx
    BBq = function(a)
  return (4294967295 - ((a % 4294967296)))
end
    We1 = function(a, c)
  return (((a * ((2 ^ c)))) % 4294967296)
end
    nBo = function(a, c)
  return math["floor"]((a / ((2 ^ c))))
end
  end
  local function WxD()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local Fom = mpsR0t(IZU("_\210\"j*\196", ";\148\158j*\196", AJ4()), IZU("\021\1318j*\196", "\146\131%j*\196", AJ4()), IZU("\146\245\148j*\196", "\1508\156j*\196", AJ4()), IZU("\212\213\153j*\196", "\173SDj*\196", AJ4()))
    local cub = ">I0jvey&6;rR%X+<mL@WHd8934U|*,z(_2{hQ=EwAJ.PNkuDq/Gs)gVpaZTYnt}Kc5SloBxf!1C$?#ib:M7FO"
    local YF7 = {}
    for d9Z = 1, (#cub) do
      YF7[string["byte"](cub, d9Z)] = (d9Z - 1)
    end
    local MRP = function(Ak8)
  local GVz = (#Ak8)
  local af7 = buffer["create"]((math["floor"](((GVz * 4) / 5)) + 8))
  local uZ8 = 0
  local d9Z = 1
  while (d9Z <= GVz) do
    local SZg = ((GVz - d9Z) + 1)
    if (SZg > 5) then
      SZg = 5
    end
    if (SZg < 2) then
      break
    end
    local b82 = 0
    for aBK = 0, (SZg - 1) do
      b82 = ((b82 * 85) + YF7[string["byte"](Ak8, (d9Z + aBK))])
    end
    for aBK = SZg, 4 do
      b82 = ((b82 * 85) + 84)
    end
    local YhB = (SZg - 1)
    if (YhB >= 1) then
      buffer["writeu8"](af7, uZ8, (math["floor"]((b82 / 16777216)) % 256))
      uZ8 = (uZ8 + 1)
    end
    if (YhB >= 2) then
      buffer["writeu8"](af7, uZ8, (math["floor"]((b82 / 65536)) % 256))
      uZ8 = (uZ8 + 1)
    end
    if (YhB >= 3) then
      buffer["writeu8"](af7, uZ8, (math["floor"]((b82 / 256)) % 256))
      uZ8 = (uZ8 + 1)
    end
    if (YhB >= 4) then
      buffer["writeu8"](af7, uZ8, (b82 % 256))
      uZ8 = (uZ8 + 1)
    end
    d9Z = (d9Z + 5)
  end
  return buffer["readstring"](af7, 0, uZ8)
end
    local euR0 = {}
    euR0[1] = RpC(240, 100)
    euR0[2] = RpC(134, 61)
    euR0[3] = RpC(227, RpC(45, 225))
    euR0[4] = RpC(9, 173)
    local zyA = RpC(207, RpC(207, RpC(202, 61775)))
    euR0[5] = RpC(55, RpC(55, 59))
    local ud2 = RpC(138, RpC(138, 5801))
    euR0[6] = RpC(251, RpC(51, 1))
    euR0[7] = RpC(203, RpC(203, 6))
    euR0[8] = RpC(60, RpC(53, 121))
    local CCW = RpC(197, RpC(92, 64343))
    euR0[9] = RpC(150, RpC(163, 213))
    euR0[10] = RpC(12, 123)
    local mUg = RpC(229, 63619)
    local Wg80 = (#euR0)
    setmetatable(euR0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local WnB0 = {}
    WnB0[1] = RpC(45, 99)
    WnB0[2] = RpC(255, RpC(255, RpC(251, 28)))
    WnB0[3] = RpC(88, RpC(146, 48))
    local Xqi = RpC(15, RpC(57, 4953))
    WnB0[4] = RpC(74, RpC(74, RpC(179, 138)))
    local NxY = RpC(107, RpC(107, 50719))
    WnB0[5] = RpC(173, RpC(173, RpC(244, 69)))
    local h8B = RpC(8, RpC(8, 50337))
    WnB0[6] = RpC(195, RpC(195, 185))
    local chQ = RpC(165, RpC(165, RpC(88, 42395)))
    WnB0[7] = RpC(1, RpC(1, 98))
    local E48 = RpC(143, RpC(58, 42597))
    WnB0[8] = RpC(140, RpC(140, 47))
    WnB0[9] = RpC(10, RpC(10, 224))
    WnB0[10] = RpC(52, RpC(141, 33))
    WnB0[11] = RpC(62, 193)
    local YUP0 = (#WnB0)
    setmetatable(WnB0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local euR1 = {}
    euR1[1] = RpC(235, 253)
    euR1[2] = RpC(113, RpC(61, 215))
    local KJN = RpC(146, 19402)
    euR1[3] = RpC(150, 19)
    local Exa = RpC(159, RpC(159, 18078))
    euR1[4] = RpC(97, RpC(97, RpC(84, 181)))
    euR1[5] = RpC(149, RpC(216, 136))
    euR1[6] = RpC(142, 101)
    local KI3 = RpC(39, RpC(39, RpC(189, 50052)))
    euR1[7] = RpC(174, RpC(83, 128))
    local jdv = RpC(90, RpC(97, 25574))
    euR1[8] = RpC(115, RpC(95, 164))
    euR1[9] = RpC(187, RpC(187, 231))
    euR1[10] = RpC(193, RpC(5, 120))
    local xqg = RpC(114, RpC(114, RpC(243, 65282)))
    euR1[11] = RpC(37, RpC(37, RpC(53, 123)))
    euR1[12] = RpC(132, RpC(132, RpC(168, 9)))
    euR1[13] = RpC(31, RpC(9, 189))
    euR1[14] = RpC(91, RpC(91, RpC(149, 179)))
    euR1[15] = RpC(40, RpC(40, RpC(8, 173)))
    local Wg81 = (#euR1)
    setmetatable(euR1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local WnB1 = {}
    WnB1[1] = RpC(45, 8)
    WnB1[2] = RpC(239, RpC(239, RpC(3, 90)))
    WnB1[3] = RpC(100, RpC(100, RpC(91, 108)))
    WnB1[4] = RpC(12, RpC(12, RpC(3, 181)))
    WnB1[5] = RpC(169, RpC(169, RpC(178, 125)))
    WnB1[6] = RpC(92, RpC(92, RpC(31, 163)))
    WnB1[7] = RpC(195, 24)
    WnB1[8] = RpC(174, RpC(174, 174))
    WnB1[9] = RpC(17, RpC(214, 54))
    WnB1[10] = RpC(155, RpC(155, RpC(198, 40)))
    WnB1[11] = RpC(231, RpC(231, RpC(28, 235)))
    local SLY = RpC(159, 18803)
    local YUP1 = (#WnB1)
    setmetatable(WnB1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local euR2 = {}
    euR2[1] = RpC(48, 154)
    euR2[2] = RpC(233, 131)
    local VMy = RpC(48, RpC(48, RpC(115, 11342)))
    euR2[3] = RpC(174, RpC(174, RpC(176, 189)))
    local ovh = RpC(9, RpC(73, 17173))
    euR2[4] = RpC(63, RpC(63, 226))
    local GMD = RpC(208, RpC(208, RpC(34, 21180)))
    euR2[5] = RpC(78, RpC(56, 123))
    euR2[6] = RpC(236, RpC(70, 86))
    euR2[7] = RpC(210, RpC(210, RpC(138, 175)))
    local cEC = RpC(50, RpC(37, 29084))
    euR2[8] = RpC(162, RpC(226, 30))
    local e8o = RpC(182, RpC(36, 35704))
    euR2[9] = RpC(58, RpC(58, RpC(108, 245)))
    local uHN = RpC(14, RpC(14, 23691))
    local Wg82 = (#euR2)
    setmetatable(euR2, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local WnB2 = {}
    WnB2[1] = RpC(18, RpC(18, RpC(167, 199)))
    WnB2[2] = RpC(96, RpC(96, 152))
    local H8l = RpC(13, 53872)
    WnB2[3] = RpC(84, RpC(84, RpC(37, 229)))
    WnB2[4] = RpC(202, RpC(16, 242))
    local YUP2 = (#WnB2)
    setmetatable(WnB2, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local LNB = {}
    LNB[1] = {}
    LNB[1][3] = (((RpC(12030679, Fom[9](0, 9)) + ((((inf > 0) and 0) or 0)))))
    LNB[1][6] = (((RpC(15651337, Fom[9](0, 18)) + ((((inf > 0) and 0) or 0)))))
    LNB[1][9] = 29
    LNB[1][11] = (((RpC(16015493, Fom[9](0, 33)) + ((((inf > 0) and 0) or 0)))))
    LNB[1][13] = 5
    LNB[1][14] = 4
    LNB[1][15] = 3
    LNB[1][17] = ((RpC(7889921, Fom[9](0, 51)) + (((RpC(11892637, Fom[9](0, 52)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[1][18] = (((RpC(2063389, Fom[9](0, 54)) + ((((inf > 0) and 0) or 0)))))
    LNB[1][24] = 10
    LNB[1][27] = 0
    LNB[1][29] = 16
    LNB[1][30] = "\228R\154b\031\016\027g\178\017"
    LNB[1][33] = ((RpC(6188046, Fom[9](0, 99)) + (((RpC(11904995, Fom[9](0, 100)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[1][34] = "\228^\154N!\132\025G\176w\217\255#6\160)VB"
    LNB[1][35] = ((RpC(6375236, Fom[9](0, 105)) + (((RpC(11906379, Fom[9](0, 106)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[1][36] = ((RpC(8517910, Fom[9](0, 108)) + (((RpC(11907197, Fom[9](0, 109)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2] = {}
    LNB[2][2] = 8
    LNB[2][3] = 15
    LNB[2][6] = ((RpC(11949333, Fom[9](1, 18)) + (((RpC(11949806, Fom[9](1, 19)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][7] = ((RpC(6002713, Fom[9](1, 21)) + (((RpC(11950408, Fom[9](1, 22)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][8] = 1
    LNB[2][9] = 17
    LNB[2][11] = (((((RpC(11953189, Fom[9](1, 33)) + ((((inf > 0) and 0) or 0))))) + 0.19999999999999996))
    LNB[2][13] = ((RpC(11954730, Fom[9](1, 39)) + (((RpC(11955115, Fom[9](1, 40)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][14] = ((RpC(14702911, Fom[9](1, 42)) + (((RpC(11955798, Fom[9](1, 43)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][15] = ((RpC(6112541, Fom[9](1, 45)) + (((RpC(11956558, Fom[9](1, 46)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][17] = ((RpC(15477868, Fom[9](1, 51)) + (((RpC(11958125, Fom[9](1, 52)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][18] = 11
    LNB[2][21] = 77
    LNB[2][22] = 1024
    LNB[2][24] = "\168\014\182U\174\174\214\217\136\213\225\029\169\214\230\145Il\136U\215\019\128\132"
    LNB[2][26] = (-1366)
    LNB[2][28] = (((((RpC(11966294, Fom[9](1, 84)) + ((((inf > 0) and 0) or 0))))) + 0.25))
    LNB[2][31] = (((RpC(5682754, Fom[9](1, 93)) + ((((inf > 0) and 0) or 0)))))
    LNB[2][35] = 2
    LNB[2][36] = ((RpC(12165216, Fom[9](1, 108)) + (((RpC(11972735, Fom[9](1, 109)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][40] = ((RpC(14937646, Fom[9](1, 120)) + (((RpC(11975721, Fom[9](1, 121)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[2][41] = (((RpC(11935215, Fom[9](1, 123)) + ((((inf > 0) and 0) or 0)))))
    LNB[2][47] = (((((RpC(11980945, Fom[9](1, 141)) + ((((inf > 0) and 0) or 0))))) + 0.8999999999999999))
    LNB[2][49] = (RpC(11982486, Fom[9](1, 147)))
    LNB[2][50] = 23
    LNB[2][51] = 6
    LNB[2][53] = 255
    LNB[2][56] = 9
    LNB[3] = {}
    LNB[3][3] = 18
    LNB[3][4] = ((RpC(12013328, Fom[9](2, 12)) + (((RpC(12013584, Fom[9](2, 13)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[3][6] = "\131\144\227Hy5\224\221\233\131\155\248\177\211\203\024\005J"
    LNB[3][7] = 33
    LNB[3][12] = ((RpC(14687964, Fom[9](2, 36)) + (((RpC(12019829, Fom[9](2, 37)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[3][13] = (((RpC(13404547, Fom[9](2, 39)) + ((((inf > 0) and 0) or 0)))))
    LNB[3][22] = (((RpC(11987360, Fom[9](2, 66)) + ((((inf > 0) and 0) or 0)))))
    LNB[3][23] = 46
    LNB[3][32] = ((RpC(8444629, Fom[9](2, 96)) + (((RpC(12035323, Fom[9](2, 97)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    LNB[3][39] = 32
    LNB[3][40] = 7
    LNB[3][41] = 965
    LNB[3][47] = ((RpC(15868928, Fom[9](2, 141)) + (((RpC(12046775, Fom[9](2, 142)) + ((((inf > 0) and 0) or 0)))) * 16777216)))
    local hji = {}
    hji[1] = MRP(".DIat4n")
    hji[2] = MRP("_{i._2Q")
    hji[3] = MRP("||b#JsQ")
    hji[4] = MRP(",to_Jf0")
    hji[5] = MRP("+a9VK+w")
    hji[6] = MRP("_*jEV%!")
    hji[7] = MRP("oW;9YfO")
    hji[8] = MRP("lnIZY")
    hji[9] = MRP("JtUpx")
    hji[10] = MRP("|k(ak")
    hji[11] = MRP("$Sjb*6l|")
    hji[12] = "\199\171a"
    hji[13] = MRP("!KW#jqEM")
    hji[14] = "wcX"
    hji[15] = MRP("#Y!KE>K9")
    hji[16] = "6{A"
    hji[17] = MRP("?2n<Q*XS+")
    hji[18] = "\210\001"
    hji[19] = MRP("y:@XK?ccM")
    hji[20] = "`W"
    hji[21] = MRP("eG/x/?Lq")
    hji[22] = MRP("}pXD4")
    hji[23] = MRP("K}./_N{J")
    hji[24] = MRP("*7rnf")
    hji[25] = MRP("D)T$*hn_")
    hji[26] = MRP("lw}dC")
    hji[27] = MRP("}{vN*liGtY")
    hji[28] = "kC"
    hji[29] = MRP("f?<iblK+!y")
    hji[30] = "\003z"
    hji[31] = "\167g\140"
    hji[32] = MRP("X<bLX4n")
    hji[33] = MRP("JYG$y")
    hji[34] = MRP("8Zz6D")
    hji[35] = "\188"
    hji[36] = MRP("y(?dKCSHP")
    hji[37] = MRP(".{jYVhys")
    hji[38] = MRP("(8poDP59")
    hji[39] = MRP("MHTT6UO")
    hji[40] = "e\166R"
    hji[41] = MRP("0M&g|")
    hji[42] = MRP("qjC/a")
    hji[43] = MRP("vW&ew")
    hji[44] = ""
    hji[45] = MRP(")jj7{J{c")
    hji[46] = MRP("d#4YJx.7")
    hji[47] = MRP(",)ko#liq")
    hji[48] = "aK\246"
    hji[49] = MRP("&lQAD0a@C")
    hji[50] = MRP(";TKR5oS")
    hji[51] = MRP("ux}LYf0")
    hji[52] = MRP("N.Qtsdk")
    hji[53] = MRP("xtgzBDq")
    hji[54] = MRP("AC.xb")
    hji[55] = MRP("s|B9x")
    hji[56] = MRP("YC@0T")
    hji[57] = MRP("0p>1y")
    hji[58] = MRP("h.:bP")
    hji[59] = MRP("nMjR+")
    hji[60] = MRP("$mmt!")
    hji[61] = MRP("2F)xi_w")
    hji[62] = MRP("ly<&S9R")
    hji[63] = MRP("V_OD_bn")
    hji[64] = MRP("hsl|p")
    hji[65] = "7\158\142"
    hji[66] = MRP(")DsGTWtX")
    hji[67] = "\253"
    hji[68] = MRP("9wefG")
    hji[69] = MRP("W5THa")
    hji[70] = MRP("qKggyh0")
    hji[71] = "\254u"
    hji[72] = "\204"
    hji[73] = MRP("Ev0_68sHV")
    hji[74] = "\177"
    hji[75] = MRP("_UF0U")
    hji[76] = MRP("xV{QZ")
    hji[77] = MRP("mwV$a")
    hji[78] = MRP("tZ}xj=s")
    hji[79] = MRP("#$OBh0$")
    hji[80] = MRP("Z=?ky%!")
    hji[81] = MRP("?mv$u")
    hji[82] = "nv"
    hji[83] = "qy"
    hji[84] = "\219"
    hji[85] = MRP("NEp{IbuM")
    hji[86] = "bk\252"
    hji[87] = "C\186\222"
    hji[88] = MRP("?x}/s")
    hji[89] = MRP(",Ym8)hO")
    hji[90] = MRP("PCi|d")
    hji[91] = MRP(";&i@7")
    hji[92] = "\249G\242"
    hji[93] = MRP("R>>}*DiEE")
    hji[94] = MRP("J;;QlDMWd")
    hji[95] = "Y"
    hji[96] = MRP("HI_MG&_/f")
    hji[97] = MRP("BW_>K{35R")
    hji[98] = MRP("&<0Z{CF&{")
    hji[99] = MRP(")ujH)i2ni")
    hji[100] = "'"
    hji[101] = MRP("yo9ab!19")
    hji[102] = MRP("S+Y;Q,2y")
    hji[103] = MRP("B@a12xU7")
    hji[104] = "\251\"\219"
    hji[105] = "\188"
    hji[106] = MRP("Y|nAw;m;2")
    hji[107] = "h"
    hji[108] = MRP("YDE=neqTS")
    hji[109] = MRP(";4i2cziY")
    hji[110] = MRP("?AYgH{?5R")
    hji[111] = MRP("cnhIY%75A")
    hji[112] = MRP("ZHj8l")
    hji[113] = MRP("bGH>Am|Ui")
    hji[114] = "U"
    hji[115] = MRP("4RRE,")
    hji[116] = MRP("c1a<J8B")
    hji[117] = MRP("GQ)?O6Cs8")
    hji[118] = "H/\006"
    hji[119] = MRP("59g=F)=c{")
    hji[120] = MRP("h|.@L")
    hji[121] = MRP("Dz4S.9WM")
    local YcH = function(FXr, xSh)
  local HLU = ((((((FXr * 2654435) + (xSh * 40503)) + (14712600 * 7919)) + 17)) % 16777216)
  HLU = ((((HLU * 2654435) + 97)) % 16777216)
  HLU = (((HLU + math["floor"]((HLU / 8192)))) % 16777216)
  return HLU
end
    for V6w = 1, 3 do
      setmetatable(LNB[V6w], {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    end
    setmetatable(LNB, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local Pwo = {}
    do
      local YKB = MRP("w*iK0&eTr8Zyx6/3Buyi$%qi@.C7Tqr)TYfn:bp%*T7fubITwSuc&H@+.I2Qcxvmn_qbMW>)XC*GgmSx@(HI>oYXK9QQD)svoG5FV.U(L8D0oY$RteiA)$R%XBB&cT(h#5UQRl;?=_fNN+ZknR#2D@}dB9w,F%*a:*UG*qjl&9<SP6sSc3@iEO%=(0u.bkZe>7@Wp4P%BFcD.=t8zOe5F96plrd/9uck:11&@vJ)m;o;|5npYaWl7*jXK9joVWCu;Iai@*$CYKkH,k(#93!MsLHP/*JbwLe$}clta76kh:FKjfLB}gk0ajHFgTnf9ZPTw>7HM&eG|ZZyte/3B;x$$%qiV.C7TPr)/gft9%T%A?,(Cba|KBucmU2+JG<{BVtn?_qmw&I/R!#Gg{be@zYcFx4a)lQQEAqeriRylZ_ZZ8D0Uk#n3{PA4q0R6Zn;JT(MH|U6Bpe?=95{NJOBcUv@yN}D!q,z4w=n:jC2Aqj?X3<o>e3S;V7?2!d$@0Wm>/lI$)(W7)uRxU<Yk=S9TUeS&,6plrzQ4R0d|1!C;0.W#4h42tI@YF=?F(?>l>#tFpGu;IgiXLh/!KkH9N(8VjB7H}DWS(2DeLnNFSf?fd$hRKa2jP$ncgLsJZH:>3|f9ZPtw&vH)&elm4Z6@0Q3B;lC$%leHPfb>k,?siNt9%T%z3!jLbIT.Suc&}W{hzT;5%8Wn_DDj,>)X:,5}<oL@(r#toYvZ9QQE=Deri0jVB}P98Ukad!q931A4qe%rib!qT(MH/U6Bpe?=_fhNJOBc2rW{S}D!sz,Fj8o:U2hOn?u|K<SP6GScU+q{+wi8IaYz3si;5!Wp{u%fG_.|=tX|cyh)Jrp!,nF9f}8c+yD,xJ#/F*;|CSFYarl7NQQ%$#}PFAkw__?XmO*@K!DD/Vt#SaMih,</pi;NLXS7)l{E?&hR!Y2vo&TggLsD0d8|2zfUCV0w7BSy(BH3+Z{jR/*0*)?$%qM@.CFygQ>abKt9%T%,>pNkil#IYucmU&+JG<{xsT0:_q&2y>bJ4=G:}0K@wHU$oYXK4Q=NXVvJ9h?V.NA@8Cz&5!$G2bA{h166j+bwT(h:S..&va?E5cDN.>6!%WsG;},.(U,Fj8p:U2hOp=rNu<ljEaSQ7/et+%c<0W<?u)H|B>WcANRBF1Gw=t825r9(5dplI@29f}vn1i6kGJ#Gls;|F!#YaWx7(?06=#tFpGu;IgiX@_W2KkH9N(8Vjo7HKlV/*ny$Le$o5!15a4hXHGGjmqqngLnDId/Vs(fG$uxwrq/>&elm9ZyxRG,U)u;$%qM@PL3luraV|3t9X<UTq$LNb,>qSDyPhd+s)cJcxX8}_D*b>%<VT5GVT5o@Zim;L90n_QK5//vJ_.6V.U=W9maJD!/aWRA4DOR6j+bEYIeubU;0l%?=9CQq0.f!Ri$N*}HkQ,,F%*p:Mj6+:<ZTQm6)e/f?|292!jSmI?1cksbsSLWp4=%BF1GAEzoeMwL%44aQpwQ,Ump%1!C%j.W#&z;,AxyYartM|2N.di(g2l:.R:XXNL{@BUiI>(8VyBMihU</zLybLe$}cl{D7;hwy8qwm3EIgNiGId8QQPf6LdMw>7LM&elW3}@1563B;xC$l@+d.?Zfjr)ADxn:x/%,>DIg{0jgrDy{_&+BI3Gcp;4e_D=70>)X#*tCzke@_PfNoYvZ3QQDP/vos+;rSb#G8D0Uk!q94WA4q6Xd@%LMT(!Xo|eSQH?=J#SN+ZqYLTi|W}H!Vzz4dPY:U.26D$")
      local auw = 1
      local function EKi()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        local ndV = (((string["byte"](YKB, auw) - Fom[12](auw, 231, 220))) % 256)
        auw = (auw + 1)
        return ndV
      end
      local function NYr()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        while (auw <= (#YKB)) do
          local ndV = EKi()
          if (ndV == 0) then
            local sGe, mVr, bQG, iul = EKi(), EKi(), EKi(), EKi()
            Pwo[((#Pwo) + 1)] = {0, (sGe + (mVr * 256)), (bQG + (iul * 256))}
          else
            local bQG = (EKi() + (EKi() * 256))
            local iul = {1}
            for RRw = 1, bQG do
              local sGe, mVr = EKi(), EKi()
              local B2i, r5j = EKi(), EKi()
              local D1F, mvG = EKi(), EKi()
              local LLw, gda = EKi(), EKi()
              local EXA, tVm = EKi(), EKi()
              iul[(RRw + 1)] = {(sGe + (mVr * 256)), (((B2i + (r5j * 256))) + (((D1F + (mvG * 256))) * 65536)), (LLw + (gda * 256)), (EXA + (tVm * 256))}
            end
            Pwo[((#Pwo) + 1)] = iul
          end
        end
      end
      local ODr = pcall(NYr)
      if (not ODr) then
        Pwo = {}
      end
    end
    setmetatable(Pwo, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local function AXf(TbS, qPv, m49)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local RXA = buffer["create"]((#TbS))
      for V6w = 1, (#TbS) do
        local S9f = (V6w - 1)
        local WD5 = string["byte"](TbS, V6w)
        local Ak7
        if (qPv == 1) then
          Ak7 = RpC(((((((math["floor"](((WD5) / 2)) + (((((WD5) * 128)) % 256)))) - ((((WnB0[((S9f % YUP0) + 1)] + (((((S9f * 263624) + 396620) + Fom[11](m49))) % 256)))) % 256))) % 256)), RpC(euR0[((S9f % Wg80) + 1)], (((((S9f * 335244) + 54096) + Fom[10](m49))) % 256)))
        elseif (qPv == 2) then
          Ak7 = RpC(((((((math["floor"](((WD5) / 8)) + (((((WD5) * 32)) % 256)))) - ((((WnB1[((S9f % YUP1) + 1)] + (((((S9f * 271223) + 753600) + Fom[11](m49))) % 256)))) % 256))) % 256)), RpC(euR1[((S9f % Wg81) + 1)], (((((S9f * 240729) + 347814) + Fom[10](m49))) % 256)))
        elseif (qPv == 3) then
          Ak7 = RpC(((((((math["floor"](((WD5) / 32)) + (((((WD5) * 8)) % 256)))) - ((((WnB2[((S9f % YUP2) + 1)] + (((((S9f * 469605) + 734338) + Fom[11](m49))) % 256)))) % 256))) % 256)), RpC(euR2[((S9f % Wg82) + 1)], (((((S9f * 216033) + 717864) + Fom[10](m49))) % 256)))
        end
        buffer["writeu8"](RXA, S9f, Ak7)
      end
      return buffer["readstring"](RXA, 0, (#TbS))
    end
    local nLp
    nLp = function(xSh, FXr)
  local YSc = Pwo[xSh]
  if (not YSc) then
    return nil
  end
  if (YSc[1] == 0) then
    return LNB[YSc[2]][YSc[3]]
  end
  local HLU = YcH(FXr, xSh)
  local OpH = {}
  for YRk = 2, (#YSc) do
    local sPV = YSc[YRk]
    if (sPV[1] == FXr) then
      for QZ9 = 0, (sPV[3] - 1) do
        local V02 = ((sPV[2] + QZ9) + 1)
        OpH[((#OpH) + 1)] = AXf(hji[V02], ((((sPV[4] + QZ9)) % 3) + 1), HLU)
      end
    end
  end
  return table["concat"](OpH)
end
    local LeQ = {}
    LeQ[1] = RpC(61, RpC(61, RpC(206, 96)))
    LeQ[2] = RpC(64, RpC(176, 98))
    local QQR = RpC(10, RpC(10, RpC(7, 6777)))
    LeQ[3] = RpC(26, RpC(26, RpC(254, 60)))
    local Cfh = RpC(81, RpC(81, 3289))
    LeQ[4] = RpC(124, RpC(242, 17))
    local c7M = (#LeQ)
    setmetatable(LeQ, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local dSB = {}
    dSB[1] = RpC(87, RpC(50, 222))
    local o1A = RpC(184, 47005)
    dSB[2] = RpC(255, 145)
    dSB[3] = RpC(139, RpC(139, RpC(41, 86)))
    local rHs = RpC(128, RpC(75, 33946))
    dSB[4] = RpC(73, 4)
    local Adm = (#dSB)
    setmetatable(dSB, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local f16 = {}
    f16[1] = 0
    f16[2] = 8
    f16[3] = 16
    f16[4] = 24
    f16[5] = 32
    f16[6] = 40
    f16[7] = 48
    f16[8] = 56
    f16[9] = 64
    f16[10] = 72
    f16[11] = 80
    f16[12] = 88
    f16[13] = 96
    f16[14] = 104
    f16[15] = 112
    f16[16] = 120
    f16[17] = 128
    f16[18] = 136
    f16[19] = 144
    f16[20] = 152
    f16[21] = 160
    f16[22] = 168
    f16[23] = 176
    f16[24] = 184
    f16[25] = 192
    f16[26] = 200
    f16[27] = 208
    f16[28] = 216
    f16[29] = 224
    f16[30] = 232
    f16[31] = 240
    f16[32] = 248
    f16[33] = 1
    f16[34] = 9
    f16[35] = 17
    f16[36] = 25
    f16[37] = 33
    f16[38] = 41
    f16[39] = 49
    f16[40] = 57
    f16[41] = 65
    f16[42] = 73
    f16[43] = 81
    f16[44] = 89
    f16[45] = 97
    f16[46] = 105
    f16[47] = 113
    f16[48] = 121
    f16[49] = 129
    f16[50] = 137
    f16[51] = 145
    f16[52] = 153
    f16[53] = 161
    f16[54] = 169
    f16[55] = 177
    f16[56] = 185
    f16[57] = 193
    f16[58] = 201
    f16[59] = 209
    f16[60] = 217
    f16[61] = 225
    f16[62] = 233
    f16[63] = 241
    f16[64] = 249
    f16[65] = 2
    f16[66] = 10
    f16[67] = 18
    f16[68] = 26
    f16[69] = 34
    f16[70] = 42
    f16[71] = 50
    f16[72] = 58
    f16[73] = 66
    f16[74] = 74
    f16[75] = 82
    f16[76] = 90
    f16[77] = 98
    f16[78] = 106
    f16[79] = 114
    f16[80] = 122
    f16[81] = 130
    f16[82] = 138
    f16[83] = 146
    f16[84] = 154
    f16[85] = 162
    f16[86] = 170
    f16[87] = 178
    f16[88] = 186
    f16[89] = 194
    f16[90] = 202
    f16[91] = 210
    f16[92] = 218
    f16[93] = 226
    f16[94] = 234
    f16[95] = 242
    f16[96] = 250
    f16[97] = 3
    f16[98] = 11
    f16[99] = 19
    f16[100] = 27
    f16[101] = 35
    f16[102] = 43
    f16[103] = 51
    f16[104] = 59
    f16[105] = 67
    f16[106] = 75
    f16[107] = 83
    f16[108] = 91
    f16[109] = 99
    f16[110] = 107
    f16[111] = 115
    f16[112] = 123
    f16[113] = 131
    f16[114] = 139
    f16[115] = 147
    f16[116] = 155
    f16[117] = 163
    f16[118] = 171
    f16[119] = 179
    f16[120] = 187
    f16[121] = 195
    f16[122] = 203
    f16[123] = 211
    f16[124] = 219
    f16[125] = 227
    f16[126] = 235
    f16[127] = 243
    f16[128] = 251
    f16[129] = 4
    f16[130] = 12
    f16[131] = 20
    f16[132] = 28
    f16[133] = 36
    f16[134] = 44
    f16[135] = 52
    f16[136] = 60
    f16[137] = 68
    f16[138] = 76
    f16[139] = 84
    f16[140] = 92
    f16[141] = 100
    f16[142] = 108
    f16[143] = 116
    f16[144] = 124
    f16[145] = 132
    f16[146] = 140
    f16[147] = 148
    f16[148] = 156
    f16[149] = 164
    f16[150] = 172
    f16[151] = 180
    f16[152] = 188
    f16[153] = 196
    f16[154] = 204
    f16[155] = 212
    f16[156] = 220
    f16[157] = 228
    f16[158] = 236
    f16[159] = 244
    f16[160] = 252
    f16[161] = 5
    f16[162] = 13
    f16[163] = 21
    f16[164] = 29
    f16[165] = 37
    f16[166] = 45
    f16[167] = 53
    f16[168] = 61
    f16[169] = 69
    f16[170] = 77
    f16[171] = 85
    f16[172] = 93
    f16[173] = 101
    f16[174] = 109
    f16[175] = 117
    f16[176] = 125
    f16[177] = 133
    f16[178] = 141
    f16[179] = 149
    f16[180] = 157
    f16[181] = 165
    f16[182] = 173
    f16[183] = 181
    f16[184] = 189
    f16[185] = 197
    f16[186] = 205
    f16[187] = 213
    f16[188] = 221
    f16[189] = 229
    f16[190] = 237
    f16[191] = 245
    f16[192] = 253
    f16[193] = 6
    f16[194] = 14
    f16[195] = 22
    f16[196] = 30
    f16[197] = 38
    f16[198] = 46
    f16[199] = 54
    f16[200] = 62
    f16[201] = 70
    f16[202] = 78
    f16[203] = 86
    f16[204] = 94
    f16[205] = 102
    f16[206] = 110
    f16[207] = 118
    f16[208] = 126
    f16[209] = 134
    f16[210] = 142
    f16[211] = 150
    f16[212] = 158
    f16[213] = 166
    f16[214] = 174
    f16[215] = 182
    f16[216] = 190
    f16[217] = 198
    f16[218] = 206
    f16[219] = 214
    f16[220] = 222
    f16[221] = 230
    f16[222] = 238
    f16[223] = 246
    f16[224] = 254
    f16[225] = 7
    f16[226] = 15
    f16[227] = 23
    f16[228] = 31
    f16[229] = 39
    f16[230] = 47
    f16[231] = 55
    f16[232] = 63
    f16[233] = 71
    f16[234] = 79
    f16[235] = 87
    f16[236] = 95
    f16[237] = 103
    f16[238] = 111
    f16[239] = 119
    f16[240] = 127
    f16[241] = 135
    f16[242] = 143
    f16[243] = 151
    f16[244] = 159
    f16[245] = 167
    f16[246] = 175
    f16[247] = 183
    f16[248] = 191
    f16[249] = 199
    f16[250] = 207
    f16[251] = 215
    f16[252] = 223
    f16[253] = 231
    f16[254] = 239
    f16[255] = 247
    f16[256] = 255
    local av8 = {}
    local tUf = 12063838
    local Arx = MRP(("Q:SUPreA2fLGeO(%ZyhKx./VIEtHF1fsnuJnD!*.LKix5GPb,le.,6e&YbH|WB,y{v<zh1L@|SF!)4R#UUdHfUx{=7$gH5wck.0mhcgzg42StmCcf!:DDk{6,#RyT@A4o(h#q<vfP|(=!M%CU/p,6Pf3(,OQ2*Uh=z+bT}K(#qGN|4Kz!s2dYUi)(ZLd/KZcCpB;)q@7U:?}80KLMBkd1vuZ5GK.6lsWd61$*|)>c(E0_,)%LX=Eeo<V4Ug;Rey/GC++}JTF5T0?YND3+BwZP1d*d)|w/{8lz5;0$(w<L?h<+6fTX%d{;pfqRa7Al:v7Q0!l/vYos4Y)/z>E;{M)Dam5qB2FE14A#)HpEHGG5,(cO/g<}c?Rp69=4Oc}4pU9Jva.SR#?=9vN3_X&*Rrv)/7#)5u>tV(9e?)$jykwb!de!7qI0F4v&y#=(jGTibLK8N@M5U|EFWw+$|_)3S|;,m9CrUqqHKgl=7,Q=ETfYGM%o(B!b$&nAswCR.e.(wAIaF(/!L:RI6O3:vGCn#eS68y)xTHsfKQnKgr._!J,mkz7Iz_$w=y/pE$z@G&#V.SNlWps1A{5&$)M2QRW4F|qW+OE.0%O2?G|UHnpS80#urQi;6KB}hY57tETj.B!/tZA+Bxa/&7{:!v.8(+.%Uh=Ao1UMb/K,5)1Y1#LXERYcdp$N,0,&T(0xSvH/!,W=/{B5nn(,PP0=1G90X8>(Vzlh=gSGC}L96V}i?GMkH&/pD?Ry_oQdd@eureREUx+>c5z}%jA}{cG/N.FebQ,lJ>&F=5JNU1xB(:S6xLGt*w>Rvb/i&H>e*<V#+VP<e+*5.+x,(p:R2oPq?@m/K*A|>Bv_ji<sko#jZKGI4(jem3ib/azbShG3oOCo_NjQT;=2Hmlv0OisnI9p2;3s=snp1kT6w.q6(<I+G&fTc@t4Gqf9oaO1q:ahfH:L0.0XYcf7Tdu5Xs@&{DAcYrc0C+R?C,fG.J/u,a}9Bg:w1W&43!3cH5)1G<H3u|0w|zi>{lm&5qE7BxAaaN#&w2Udp*2+up&V+Q>k<}L.k.B;A*=pcWPPBtKT|T:H.jT@/>vfr;Th+1!s=xEj1M}Cu7Uv47*_#NN;EHo5wAJP_o.S44%X>l9mKt(cZ#l.QRR*CT3n(8$3xyYrpn/xW)}Z!4S!j3F2x:s1S5y.0RUaYI#(C/9%/mRK*utCPk(mR#ge>c{oT#JOZZgNQ?l8/4L@UU(iPpw;./|+Oin5EsoP94s1=$)PQJ;myE9Iu,*!6r?iZ&_yeG;iNL;@tuj&_EBL_(xtxVB=etkPRL$xT(ia,vkAS&X9Ln$Ga4GDfbar#n)zi_%Zo7uJ9.@D}Z:u/&DI?r4/inI5M?t<$zdS6mwbZ7@g$K&B?K9{K(9glqyI7;!dVv1>+)cF.lk7d_#+:l)Z+P}U9+Q1Y(iA+v&H|}tG(_,S*@/l2xXG$GD0d@Kq?:3LSeU!aNcN;(%&Fcy+:uZq57#N;+RynjFFfD:;(2fI<V8VIri81{2%8g/:Q?_N,/ntz:cmRQ#ErNv{2|U:ozRs1xo;,9$C@W:_2@49hrZ.|osZjbRRg43ZtW#LtvoxdtV>7!9v#v}ra*};I/<+#}IZ27eAp&:,xab2=&}Cf=u(@K|CT_C/u}&eL2W(>DY)VEhM_CpGgV$%A73${_=*R0X/p0<iOd?VEWfN+$?QTlp!jRAgOTp9Z*6}eQ}E<,3Lxa*hZEj=@8rA?vQtX6ijKxM=k$s$#s3rcKZq5Qptff*S;wvo<.<w0.VK)=g.F/=&w7<9wmxPNGNe5B&$vim_6O:<_<i.?lN|=ag%h3MlWbj_>!e7,dn4V5L3>#&Ym;kRrl3lNA<5MWL+We#uDAy6n0pX39**Y*MhH|dB|@C%bkT=i:/&.M:rUPlNeKm6L2!k3lpb|Vofp7Zj86F>o)K=fjQ%+uI7<xh&&uI/Q+BzxE96?wOio*&H#jR}{Ipf.h}bz>zTTpI3oPnqycBdqVK#)/Yr;no?Es3<lNVgVV982gFWIlW=;F*?:YSYo?cE|6mW9vB;(Ph;t3t>wV3Y8Q>RuAzTkA{+GnR|m6@JCKCT|?3!nBW&xjg%ET_YW,JSD81.<;R5tEDT57pZY.2<28G>?YyeS(&kIh1c&U{L_9T(#Z4o4iU@rkeGynsPz6SkT?oGh<XU5Z8RYvy*,,&DGC|WFITq6VTGTtVnEs>b48U{204}&@ajWL|F,md9Wks%rs9ahl8}8oeg}RcqN7)1j}su=a{&oohOAh.(Zw?tX#eB*OkWh*_anqp:!!V$}R,Pf@C@tn=u6qDVKK|clU2@+cdcy*u0p#?X:Al@s8gQMiMQsIlmSp@A72>wLj.QRE@)Qv5BOauLbcmjw;)kUiz}*XI)VBUv,1U2Gw?8;QcU{(gXSFnladh+6m9vf#3>O<,9=yAbL%/Cfo$u#URgz,iFZb_!h|1,}?&tP%C*:k?rnP{:&DFYfK,tT>yP+i,QJAPZceXeuI@|?B$EyqFn7A6hP:BxKHN=NulyNABO/L(2D$Tz|h?!V49ri78}r&0e%L!KB}GzU=#$qEUpmMyRfYUVGYUqIv5P#lT5n0f#DRQA*UXTkl,?r{}}}0Np9f?/;*0r,CC<,L{i=>hG3SIr5&r,6OA8C&IkQp{)as&|d6>|.qI_)&MrENo$/Z$C,TV=M%Pev_m0mBhDy#V_,@Kg1AJ$@eFoZ2Eh+huqK((BaJV/?>|z9v6Kf|en#(bb|*SFg2DiLXqkosMx,njv=LM>{pEzklLJgu2vF%7<f&PvivVV86P7!s6c8N1KhN)4P+d9CbAh%rhw{ch:XsA!zZrrII|@S+b}yT>1$O>s:i%kJ,>@E$nW%{3eU>.kMc/hN.|pOb$+|7IJ6Z!/7$;Btz9jergfice#mtMbvLh@ZMX;;*yL(4XLE9GMQg>F7ldUZCtq<kMUBa8l(xcc*eX6+0Z0p0J>L)DklY4ScT+cw1ogz;M<1%+./(pSzLBnC&D:1;Q5LpT{bgPL6{R(rq*>4Tud!m2NxUhqbjUu3{)8xeP_XcVKTv(*#*A<JY.%YB{&jLfc<caY4)YXBS)sqVKnJSDqS.nTl%H5=!oR.;!)brjZxBm:+B;+puloW@SPxx5O}nguG15&f+N:!b=|JR?D_*v:g/pYq03T,i_;_S;oMcRM*ee3a7O_F#K/G<xoa/jR{}#!A8xK8vGm@Yp}kXVmnG.R;=SwiqTdnOn|VRwsq,wKLGD<=5,kVS5$SP<V,{=$Y<5c*?GHlZLxZr?75$CZ;55Df@,N(e_e%M.TEcZ&IY$YY?KN|xleSYr3s_SZtTH;(8rk{jod@VAB+zyk5VMfz>*smn!.B1V_m#cSvmu?Y<qpR,WoZd}.E5GsTKE&dMsrGiRP#<a7%8fZdbi(g:&##+irOC8tTT:bDBS4vR}Gfu(y:1Qsy}D0)WX,+%Hi,kT)i%rBQ|kFfVY)9x0zgd;v0JDT>,qh+9=ZPo?)T5>E?2De8a:TbI@1grF@yiO0LwSs01tS)b)63bGF.#lpxoGB+S,o,cPEdxPm{!MY?:C=M8SNi;|uV#l?eO=v&?>T=>j*U2LX?2BKT|DZ3X9*1Dlh9EbJUy}h:wLBDYcV7gz_:h:r5XOA)0?N+n0(/oXsj#>ocJIi.e{B5zJ9Fm9u$Y8d!9s!G?4IV/O|8}SrZNY0h@n3h:no7N=S2r@2f7C|kNc;DTpPL%94A0N&sHrE{r0_&uo1gl&?XyspxX+!pEbuq?5Ws*0GXCIIz<P(;J>f,6YKp@qlL)H794ZAtu?yucFu?lwZc$$y;ru{Vkg>:d./1aD1qncSYjfpChz|9!XI#kNmekB;Z@X?TMOSkKEc5,,0XI|#Bh65d7,e{,#08QMi>lX?E9IXV5cPehKbhccMcpmxOq7;W+!=hCT#:BGX3LaD1mn/FJOORi;BI==!!LIO2KF{nv;(cqIZzQ<KI&k.&=uboL{cbiXo>cxr_K%2r{fm/T|tI.6/)s|I2D1=eGeQrCJM7@k>b&=!iyVQw&u@V#(Ve7BbMWH#OFD}zxqnNd36yJM>l2M?;:%vfB8yu6oeLoB@PmW{nMB:8llH79N_%eG|S}5;kq8fnr}}?D&494Ty8/hFAc$" .. (",W|Tk$}0<oT%<yG>zMxb5(Q%<Y$M69q7Bxt)afl0uKqY?AjvMBtMa|Vrr+dIV?if(HWN9v:noPpEJob*6L)t81j@1Q_R!My+j(RmT&3oou.Gs|:fepCJiPn.bX{F$>8CwolhWrb8Nk4hYhc<0DnPALs!Q1GTcSX0Q1_4)1@IK)mPuPY&ywW/x+eP4,eCulS=DG#O0QlJo)#X.,=lNGfH+3{:qWDZ{A/T,z,jH@rN,IN6?MrTx|aK|cQgskZwAhS/9ccwc0(%N!gg|I+k#U8YV0z8@G;A<yU:pqmjX4dZc}91!!hnqaO*U&4PCgbIznt2y6?{khk(*tO|7DPBE>rYwZ=D:!sM?(Q_1!1NdCYlD1dV>dnBt<TQ!v>!t!i*IBEgQAn{G9Eox/qkUYKakG7n&>;r8wzFMH{bMa_f}iy<f}xbtqh*@!BASBfk)y$5H.}?If._<<S@nSr<gYCSH0=UDcZ2(@=@T:UrnJ6D.Lpz$()@!CJouWFiGu.Fc+ZeowSw;k(!ZZ*V2zxjA7WnqqWLA8sy#2k/0T9tB4((vwG@:p.x%%&0zu,MVu&avzjl}{1Qb_t$:x14rhVdA9#eZnkD5({?(liTvOQ&ju&}aftNd&?(B2?i0{>4Bb/8aHlZSmGUd$;+B82c|P?IaTv4%YO3%S>C#DgZ7}_/Z=g1Fnm>XuS5gIdAYl$kZc0T5#CdjCM<b*qX%V,J$&jI(QFdVn,dl7LVc<l_&XR3vp4&4!.t;p#vOm<D1>H7dA58lu.<ZVSV;yrXDd|Cx$@Gdr<%SbaPUW%12#}g.1ayp/3fr6$3FM>?5WW%6|/:JRXPEuAR83uylh*K{w{(Bd)9=ld*LH{)IzX:K/iwL{5|NC;n|z!Ce:{E$8aaImj:ZCM*mGlku.95ZVA+xm%B*P!#WoJx7bfP>6*EIqJgj>f2M9<a%c/=Wh/)<w(+D:lNZe;;D.ThEDk6:pn_?My{0.TYjeXG@!k;YfrCe6{G1;1:LKMhdjN_@G1.e2s8M;kYBb>}FI!*@=:xWS<X$M05#7#CzzdqO2owj$:c:4n+viZi0cd!h|MYhluVblcosIobO*#>BZS!Rw6in912nh|w94hJeyO=:+YBOvfL9PiJ,ygZ6IM)1xZ%?Vw;9GDvt(4G<1du+dG|%j)pwk&=WUGbl:5E)0&ts&=5HbC+8GmPwCdax3qRCxeo=D<$9{,X*2m48:Omne#tu${dLYh}1AkVI@u+8MdRs0I(3P5@Xb7:Q)Rfs|VPURV,|8{Rl1xQXh8G@xS(QyxT%9nS6iyG>HzJM!uHv=#1)lB.i_egnH}xY:OFiMTZ6T5QTY7=H%&TnIbLC1anJ;vuM4Hy|,M8Af&=Bc9%TKSthuV+M*nIyQF7rJb,vE*etiw!iMMTUh8cUorIEH}{S}@1bxPB&RI4Or$0TWQA{1CLy7UTYpH@ZpGx.5U5tfB770:S<H?v(6!h3qAflaQn;xH)p<J7ent2ancu:)YKLA6qn)4O0rrsS$6LkWdl(%RAs?cTNf01XR$Waf*V?ERi6:#r)<JXqYXZ{W7Bm6dc_CX(dAM4lNuh29;:@hoOsoK7&G1|13Qri4L&!V8y=.(r/GXP7ZvLrEf/BcA{E8_{zTJ>i5.ZK$Pg&kk93oY31?@DxG*1n8i3tuQuyy|}W=Iz=o:QV+tF;&(_?=1K?jW7QbF6!n,{HNw8K)ZBChhC{2KB6l_@&I#V;Zp9FaLZhrYlj11f.kd*MrRquO$Vl=fl0W+H%lRh(jU}<bRu+#+d}|$$SB,33Rbdf%fpQptB$H;ho8=b}vb$wo9_TD,w!.2(EI#e>*m|c+QOZj=*<0,8_usfv&{VLO=<{|0HL=f3*Y_OGLd(6_%(V/.E2S}7{rXjG{e%8$CqI#6l9|}@pbj#t/MZ%xo,8vBp*jMA09K{Cw;sAk{:}RbS%intfkF7>K/%@6bZ7bE/R3(>un8U7%|;0PQ/{t_bcy.J/=8<r!z_E;Ut{D1S;YrbCD0.7wWL8Su)GuhDDc!&x4v.?(b|3P|jGQX3=N./%TJq:NMBiP+p&PSe=)$wr%uYV:3f*gEZs/@G8ft0#fe2HR@mHS3Q.Mhjiv#3h8HM#|:%D2+b}y!7+/!9o$81bjWB/E@cM_w*Vl)EfQJ8rVj{N$CzANJZ=:KM%:_fic.2/u2!l@rv>XA+o*yMlY}FMrIH88cATR)|>S13L@YM)ETqfCS1Mv%gka)(3?Q|T1KM3|slT4n*tf:aY%5fgDADtwV2hd9DnADh%t44hFV(_BQcTbq0t%(MEZT+DI,!R%Yt_j>Lb&,jpM#beJ6uLuwDBL/tt,SP@>qVXKPbARD_.!DkG,joB+i_Tpz{Y6S=rISS;&C&!,X=wKR|2>lCqY0WE%?$fjxdbM;0f8#+JvQx+|XmAe1s>1.*Aa;Z|FdF4bJbF=0(Wb=0p;L8eD3)t$P4BuYv+&jrcBhhz3k58V(HqADkYgiwnD(U,q>2WJ5|1gQcADgHP}XmCh,5Hia*za:b7lvz3x:HLEuDXrPe;8lv{8CMwO3bObavlkXH8HW</>afB3pJ=&}fW,Tub+h84gwPBuvU4a&I2AXQvjZ<bNb_j0#n,!@jn!DWOEqNYpsdM9n5.6m?PDeM711FzDLV&>dLq8dII.EVfJEU}o=SRiX4tllfil.@ctO%lvSS1(JLRYX4MXO)U=05LRxw{PS$lD/5&D;AVA1g!+Hf?W.H_b$@.,zMIvIcPqD(H6.$D%?X{2+rvZVZl=q.63e#!nE>Z1e}s8Awm>qi#t%=}JWHKQm<l:=ucAuHARQL0j|P|w!,oZFo%$pC@(:hH+wAoa6r=e;Mg8%T?2(;y)<d&tO/PCMzLxNQ&dZ&>2_hyXwd9HoP>BX9gNDeovt=r<Ud4n.mUKxPzw4c;c$}hH/a}d42@4oUxU?cUlcxCoAzMe>9+|Zg$u!EWo&tCKG1S{7g,TH)T+>#FAn)b>@lkIvYU$W2AgHWR;z!s6aM%%mo_<HM8+m_8o6b#vQMc(9p$m>Q/rBYGy<Xyui5d::w;>9Tq*w0)q?MdLB}s&10hn01LV;LRW.K1Ex0hTn{80|m90{Ptn_W_n@H|#nv+?f.r&gHjp2@(,lxznh7$o#8SUZEJ@F)9:7,Dfz8BuQ4V:+/0,OVG?jEJ4=v+d.>D4.<P@(z0c$oBfT_!ki5fF@)rB1hwt5HEE#$_%&Io0WczR>t9MMiSp;vO6r0mABKH6+N0qLFC);RUFI(2fJ2.B.WuOn$W9n*hvuezR?wQra&!{t0am5s&i+DJos/ZWp1(Nih>P.$0#}InK0RWMp8=v!<d,m%?9QTydhMkLA_zt!qVz@/xBu=9tZWab,k}vKVCirTgxgoeWjf6wY7@wz%>>:8nQZYGV&>NdDpk15,kWM*+3JP*BWtsiNH{gt@xd6d0c,WAOJJ&_Crmm99DQaiz2EMIoJ|h+M=LYqA>i:U!<.mBhT4$?5B$c.3_PDCu<5+N?C1uZeGp,B)GQ+Ou4xQl{GNLICYV;MmWywLm7r=3eU6O6:h?p82M32msSm*e.?.?R(Btjwk8ULx@D?c$yi9%)jg;QJPSq?B2o=MN4K<:5{IbH)@#pBRf/1Gn&05e!=YZfI%PA+*3n.;D*YW*kNh@iLA81gh$vbKSzzuzY+5/jLH&P6<z;,zVfvMisFMyr+>|Pn7?UT0,n.b?G)GP.ZV>%=I=cSuLAAl:,sOaDny.+4E9?Xk,>@M?+IGn=NT113jqF:QJ?h|Z3Z{pXg3VACUu2p_I%43!WFQ9Nqj=&tXo0nm5m$AS(@R8Lt$:UE6h&j{Q+qw/,p|rCk7(96)RSXrEbm*>M.<1dDCTCnTQ,)k9x8qFn|Cx7xsF&0NFm+t?z}mV?aP3.eQ|/v8p#{8BC_hrliGg!pcp9U:KfM=@x|7;C#&Ix=yV.*x)zZ0JU>&pU3E8v|29##*UwndDvU22nTRrK+Z2,k/,5@T5dH.miU*gd9lZo5e@>rNuiwE{!e%.bRZS*M7UB}y|Tcwoz*ZPHeWV58UU%Af|uaCns?!)aQTghQ4dj)cd.D*Y6+:7W}&ahH(1gJ>G:?f*{;PbWRDqNT@j{MWuQ,?8?Vd4?Uh7x#bm9*M6!|33o68w/J(}R4?jTaS" .. "U*&8H13Ga+r{tR5#3c@</SHZgM(b}KZWSD*CkyBVZ>@&Ar}LlpShoqd;}CeQ7b(A&16/|/p*>/6F2ewz)_W;gSS#xC%e4%*@i#Yq_HPGY5B26F)P+t.ZhmxLmmGEfT_Tm@FNiK*2f!:.:z;*$#a_c>.Rwnt?=;G8nIFp9==Po?*>8wxVElZ82JWcap%NTy#IwgrA,W9#qJALSM8S)G=7=X{v3j|a%$a!PyOhTjNB*flyHWQQbek%}yq%._9x0bL1=W!rnm*EVIsZ$Gl3r@3bUxmEPA;=fRySyrc;3U}pp69fg:*=22d0(n(FNcA_Rd!n{L_/6CGZ/Nf/9|K7T0,lPR)?urH2{qQP4SWu@VyXZfO(5K9c=Wr8K2s!IZ)+dZ?a<?Gz4wd<KacTD}UT;W1+ZB,u<mG#oL!a2BBSmvdK|0?;??dl__BZC$eTr.0BY:a/XO76|faWIYmA)LAcCFI)1BrPNum<:DH<nEadz$<5d0AMU_H_kcx&O9KL2Ood@=/GW;pj>uURdZz+baQ,og3jLuoTQ_&sd36R.yz}=&Qk@3=!k*:Dq0eBtdWT)gzBwn<;WmRM*ixWA5*.LOg+P&p9zcerI{k|9V9Zv+|,w0oJQ:&CYBu1W{6??OyUO2:3$+s,wjW{s1j?jK2QWxD,j?E&|P<r+)1}lVbjZkC}6ts>@DgLdU6rwk%bj)yOv@_SUY/3#V/T@(tS>(LS0r9OB;!%j4/*q7Rnj,MXKzrpWvJ1%X;E&=!6ZlGKsK)PUP$o$b>I&;y>Y;5iU7UVO6RUvs*Jq(E&SXE8(JUnbK1>U0OV?dZ<*=i=V?%:Audjve@B3Zk}b@rVfv*$/tB")))
    av8[1] = {["dJ4"] = {}, ["pQR"] = RpC(111, RpC(111, 16722542)), ["I7Z"] = RpC(122, RpC(162, 15211570)), ["VA3"] = true, ["Zit"] = RpC(112, 1456499), ["owO"] = (function()
  local rdJ = {}
  rdJ[1] = RpC(150, RpC(58, 13163643))
  rdJ[2] = RpC(236, RpC(236, 11652722))
  rdJ[3] = RpC(248, RpC(248, 10141705))
  rdJ[4] = RpC(185, RpC(185, 8671205))
  rdJ[5] = RpC(7, RpC(7, 7160187))
  rdJ[6] = RpC(35, 5689698)
  rdJ[7] = RpC(57, RpC(229, 4178471))
  rdJ[8] = RpC(20, RpC(20, 2708140))
  rdJ[9] = RpC(130, RpC(130, RpC(224, 1197230)))
  return rdJ
end)(), ["rdR"] = false, ["Dd9"] = false, ["kxj"] = {}, ["eXK"] = RpC(30, RpC(226, 5373800)), ["ZVN"] = RpC(217, RpC(213, 3863854)), ["qiF"] = true}
    av8[2] = {["pQR"] = RpC(185, RpC(185, RpC(191, 16722487))), ["owO"] = (function()
  local d6z = {}
  return d6z
end)(), ["eXK"] = RpC(104, 5372910), ["xdK"] = false, ["ZVN"] = RpC(155, RpC(155, RpC(46, 3862964))), ["z35"] = RpC(111, RpC(111, RpC(192, 205))), ["Zit"] = RpC(163, RpC(123, 1456602)), ["I7Z"] = RpC(67, 15211773)}
    av8[3] = {["Vli"] = {117}, ["Zit"] = RpC(9, 1456392), ["ZVN"] = RpC(145, RpC(21, 3862990)), ["eXK"] = RpC(69, RpC(4, 5372777)), ["I7Z"] = RpC(231, RpC(254, 15211682)), ["w0v"] = RpC(79, 65), ["owO"] = (function()
  local X5b = {}
  return X5b
end)(), ["pQR"] = RpC(156, RpC(156, 16722594))}
    av8[4] = {["pQR"] = RpC(148, RpC(70, 16722478)), ["owO"] = (function()
  local vU9 = {}
  return vU9
end)(), ["eXK"] = RpC(195, RpC(195, RpC(191, 5372445))), ["jgA"] = false, ["I7Z"] = RpC(226, 15211754), ["Zit"] = RpC(1, RpC(1, RpC(205, 1456589))), ["eqg"] = RpC(15, RpC(82, 22628)), ["aQK"] = {221, 182}, ["ZVN"] = RpC(37, RpC(37, 3862877)), ["mTn"] = {160}}
    av8[5] = {["ngB"] = RpC(142, RpC(23, 35271)), ["ZVN"] = RpC(89, RpC(97, 3862903)), ["Mti"] = {105, 216, 133}, ["eXK"] = RpC(244, RpC(244, 5372471)), ["Zit"] = RpC(45, RpC(45, RpC(235, 1456620))), ["I7Z"] = RpC(147, RpC(147, RpC(148, 15211593))), ["pQR"] = RpC(182, RpC(182, RpC(102, 16722544))), ["owO"] = (function()
  local bzw = {}
  bzw[1] = RpC(44, 13163775)
  return bzw
end)()}
    av8[6] = {["Kc6"] = {131, 224, 178}, ["eXK"] = RpC(149, RpC(211, 5372400)), ["ZVN"] = RpC(224, RpC(224, 3864027)), ["i7v"] = {29, 56}, ["pQR"] = RpC(251, 16722635), ["I7Z"] = RpC(146, 15211568), ["Qk5"] = true, ["ImR"] = {232, 40, 95}, ["Zit"] = RpC(35, 1456421), ["owO"] = (function()
  local MlD = {}
  return MlD
end)(), ["ZA9"] = RpC(160, RpC(26, 36207))}
    av8[7] = {["J2t"] = {90, 219, 102}, ["gxO"] = true, ["I7Z"] = RpC(72, RpC(72, 15211639)), ["hCc"] = RpC(62, RpC(55, 77)), ["eXK"] = RpC(15, RpC(15, RpC(97, 5371128))), ["Zit"] = RpC(119, RpC(96, 1456402)), ["ZVN"] = RpC(159, RpC(167, 3862903)), ["owO"] = (function()
  local eC0 = {}
  eC0[1] = RpC(10, RpC(10, 13163741))
  return eC0
end)(), ["pQR"] = RpC(29, 16722519)}
    av8[8] = {["Y9R"] = RpC(65, RpC(77, 183)), ["L5b"] = true, ["owO"] = (function()
  local JuR = {}
  JuR[1] = RpC(237, RpC(10, 13163579))
  JuR[2] = RpC(43, 11652688)
  JuR[3] = RpC(112, RpC(112, RpC(135, 10141825)))
  JuR[4] = RpC(44, RpC(26, 8671194))
  JuR[5] = RpC(87, 7160102)
  return JuR
end)(), ["pQR"] = RpC(113, RpC(113, 16722678)), ["eXK"] = RpC(177, RpC(208, 5371001)), ["Zit"] = RpC(171, RpC(171, 1456388)), ["I7Z"] = RpC(16, RpC(16, 15211686)), ["ZVN"] = RpC(48, 3863043)}
    av8[9] = {["iWK"] = RpC(242, 245), ["ZVN"] = RpC(96, RpC(95, 3862830)), ["eXK"] = RpC(233, 5370354), ["I7Z"] = RpC(63, RpC(63, RpC(159, 15211580))), ["Zit"] = RpC(74, 1456449), ["owO"] = (function()
  local WQJ = {}
  return WQJ
end)(), ["pQR"] = RpC(158, RpC(158, RpC(64, 16722512))), ["ctK"] = true, ["fPG"] = true, ["Awq"] = RpC(189, 212), ["WUX"] = true, ["Mhb"] = RpC(46, RpC(46, 55))}
    av8[10] = {["VS4"] = {203}, ["H99"] = RpC(121, 151), ["pQR"] = RpC(65, RpC(65, RpC(64, 16722538))), ["Zit"] = RpC(20, RpC(20, RpC(207, 1456581))), ["l5y"] = false, ["eXK"] = RpC(161, RpC(104, 5370349)), ["owO"] = (function()
  local kYX = {}
  return kYX
end)(), ["wR5"] = RpC(121, RpC(121, RpC(35, 1))), ["ZVN"] = RpC(44, RpC(207, 3863024)), ["I7Z"] = RpC(9, 15211641)}
    av8[11] = {["owO"] = (function()
  local nyk = {}
  return nyk
end)(), ["oMY"] = {60, 33, 189}, ["LRA"] = {}, ["Zit"] = RpC(18, RpC(157, 1456518)), ["ZVN"] = RpC(137, RpC(137, 3862915)), ["pQR"] = RpC(106, RpC(106, 16722500)), ["fKo"] = {85, 102}, ["I7Z"] = RpC(182, RpC(159, 15211756)), ["eXK"] = RpC(58, RpC(159, 5370338))}
    av8[12] = {["pQR"] = RpC(30, RpC(30, RpC(100, 16722682))), ["I7Z"] = RpC(62, RpC(62, RpC(53, 15211708))), ["eXK"] = RpC(10, RpC(39, 5369919)), ["qpJ"] = RpC(249, RpC(249, 12)), ["owO"] = (function()
  local MdO = {}
  return MdO
end)(), ["ZVN"] = RpC(33, RpC(33, RpC(79, 3862876))), ["uqZ"] = true, ["gwP"] = {83, 153, 75}, ["Zit"] = RpC(119, RpC(67, 1456444))}
    av8[13] = {["s2D"] = RpC(195, RpC(195, RpC(109, 30529))), ["eXK"] = RpC(77, RpC(176, 5370048)), ["ZVN"] = RpC(29, RpC(126, 3862861)), ["pQR"] = RpC(28, RpC(28, 16722616)), ["I7Z"] = RpC(253, 15211683), ["lYY"] = RpC(87, RpC(87, RpC(231, 196))), ["owO"] = (function()
  local WpF = {}
  return WpF
end)(), ["Zit"] = RpC(222, RpC(222, RpC(101, 1456490))), ["aiC"] = RpC(1, RpC(232, 18466)), ["IB9"] = RpC(118, RpC(118, RpC(65, 86)))}
    av8[14] = {["Zit"] = RpC(130, RpC(130, RpC(1, 1456399))), ["ZVN"] = RpC(201, RpC(201, 3862863)), ["rDW"] = {159, 114}, ["owO"] = (function()
  local Yrh = {}
  Yrh[1] = RpC(161, RpC(250, 13163649))
  return Yrh
end)(), ["May"] = {112, 124, 246}, ["lty"] = false, ["IXY"] = false, ["I7Z"] = RpC(233, RpC(233, 15211611)), ["D8I"] = {132, 234, 2}, ["pQR"] = RpC(171, 16722553), ["eXK"] = RpC(53, 5369958), ["h3Z"] = true}
    av8[15] = {["DoB"] = {52, 193}, ["ZVN"] = RpC(92, RpC(182, 3863659)), ["utr"] = true, ["Zit"] = RpC(30, RpC(4, 1456407)), ["eXK"] = RpC(39, 5369845), ["pQR"] = RpC(224, 16722444), ["I7Z"] = RpC(249, RpC(60, 15211757)), ["owO"] = (function()
  local NsU = {}
  return NsU
end)(), ["L04"] = {229, 182, 134}}
    av8[16] = {["AL6"] = RpC(44, RpC(118, 34823)), ["ZVN"] = RpC(90, RpC(90, 3862861)), ["I7Z"] = RpC(214, RpC(214, RpC(222, 15211555))), ["Zit"] = RpC(76, RpC(243, 1456563)), ["owO"] = (function()
  local adl = {}
  adl[1] = RpC(115, RpC(86, 13163745))
  return adl
end)(), ["eXK"] = RpC(150, RpC(222, 5368363)), ["RpL"] = {244, 230, 154}, ["Ei3"] = RpC(161, RpC(136, 48032)), ["pQR"] = RpC(43, RpC(236, 16722625)), ["BQa"] = {207}}
    av8[17] = {["xCm"] = RpC(253, RpC(253, RpC(94, 14804))), ["eXK"] = RpC(20, RpC(26, 5368302)), ["ZVN"] = RpC(236, RpC(236, RpC(152, 3863391))), ["EEX"] = {27, 242}, ["NW6"] = RpC(227, RpC(204, 126)), ["I7Z"] = RpC(41, RpC(215, 15211708)), ["jCH"] = RpC(142, RpC(97, 53846)), ["Zit"] = RpC(2, RpC(2, 1456403)), ["pQR"] = RpC(173, RpC(73, 16722628)), ["owO"] = (function()
  local ObQ = {}
  return ObQ
end)(), ["bku"] = RpC(188, RpC(188, 42590))}
    av8[18] = {["Zit"] = RpC(97, RpC(97, RpC(168, 1456570))), ["eXK"] = RpC(17, RpC(17, 5367551)), ["I7Z"] = RpC(73, 15211614), ["gA8"] = RpC(201, RpC(201, RpC(202, 48918))), ["J95"] = true, ["jRu"] = RpC(219, RpC(105, 194)), ["ZVN"] = RpC(78, RpC(78, 3862861)), ["owO"] = (function()
  local XMQ = {}
  XMQ[1] = RpC(194, RpC(194, RpC(240, 13163574)))
  return XMQ
end)(), ["qPZ"] = RpC(77, RpC(77, RpC(24, 35402))), ["hxQ"] = {24, 201, 24}, ["pQR"] = RpC(70, 16722492), ["rTS"] = {240, 127}}
    av8[19] = {["mDd"] = {}, ["Cju"] = RpC(230, RpC(230, 42)), ["Zit"] = RpC(155, RpC(214, 1456476)), ["gko"] = {}, ["gN1"] = {155, 23, 232}, ["eXK"] = RpC(149, RpC(149, 5367420)), ["owO"] = (function()
  local u9u = {}
  return u9u
end)(), ["ZVN"] = RpC(45, RpC(242, 3862807)), ["pQR"] = RpC(3, RpC(3, RpC(31, 16722571))), ["I7Z"] = RpC(68, RpC(173, 15211533))}
    av8[20] = {["xLB"] = RpC(10, RpC(119, 43470)), ["Zit"] = RpC(225, RpC(225, RpC(29, 1456397))), ["Zwv"] = RpC(175, RpC(175, RpC(147, 47827))), ["ZVN"] = RpC(240, RpC(240, RpC(32, 3862916))), ["I7Z"] = RpC(205, RpC(205, RpC(237, 15211532))), ["D51"] = false, ["pQR"] = RpC(84, 16722682), ["eXK"] = RpC(138, RpC(239, 5367057)), ["TD9"] = false, ["owO"] = (function()
  local pUJ = {}
  return pUJ
end)()}
    setmetatable(av8, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local rIs = "\000Tq7\000\000\000\000\000R\011#\000S\000\000\000\029\000K\000\000/\021\000\000\000\000_Y\00093\000 \000\000\000r\016\000\000c\000`op\019J?\000OX\000\000\\\000\000\012\0000\nm=\017\000\000\000djux\000\000|\024\000\000\015a\000\020,\000\000\000\000\128\001F\000\000\000\000\000\000V!\000k^'\r@\000\000\000hw\000\000.\000\031P4\004\000\022\000\000\000[\000eN\0031t>$\000E\000D\000s\000\000\000Z\t\000\000\000\000\000\000\000\000I\000\000\006%;\000\000\014\000\000\000L\000\000<}\000\000\007\000B\000i\000\000\000CAl+2\000\0008\000:(M~b\127{-W\000\000\000\000\000)\000\005\000&\000\000\0005\000\000\000\018\000\000\000]\000\000vU\002Q*\000\"g\000\129f\008\000\000\027\023\000\000\000\000H\000Gn\025\000y\0266\028\030\000\000z\000\000\000"
    return {Fom, LNB, Pwo, nLp, av8, LeQ, c7M, dSB, Adm, Arx, tUf, rIs, f16, 165, 7063, 7228, 7028, 95, 32, 8, 461070, 358508, 303672, 712414, 3, 0, 2, 20}
  end
  local function wNH(Fom, LNB, Pwo, nLp, av8, LeQ, c7M, dSB, Adm, Arx, tUf, rIs, f16, ZUA, Gmo, yPl, Dth, h10, gig, mP6, DyM, HQ5, lpc, dyz, Jpf, J9v, oVh, nHi)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local sP7 = function(s, alpha, _ZntOd, _jMgwyjc)
  local _BkIur = {}
  local _cymcscTwl = 0
  for _, cp in utf8["codes"](alpha) do
    _cymcscTwl = (_cymcscTwl + 1)
    _BkIur[cp] = (_cymcscTwl - 1)
  end
  local _aDQHW = {}
  local _StmUNQkEW = 0
  for _, cp in utf8["codes"](s) do
    _StmUNQkEW = (_StmUNQkEW + 1)
    _aDQHW[_StmUNQkEW] = cp
  end
  local _pmiLfEwK = buffer["create"](_StmUNQkEW)
  local _mArUHnXe = 0
  local _VVwUAe = 1
  while (_VVwUAe <= _StmUNQkEW) do
    local _Nfkqkilv = ((_StmUNQkEW - _VVwUAe) + 1)
    if (_Nfkqkilv > 5) then
      _Nfkqkilv = 5
    end
    if (_Nfkqkilv < 2) then
      break
    end
    local _IGMWcynNk = 0
    for _MbkxTMrYU = 0, (_Nfkqkilv - 1) do
      _IGMWcynNk = ((_IGMWcynNk * 85) + _BkIur[_aDQHW[(_VVwUAe + _MbkxTMrYU)]])
    end
    for _MbkxTMrYU = _Nfkqkilv, 4 do
      _IGMWcynNk = ((_IGMWcynNk * 85) + 84)
    end
    local _MJnIswvwh = (_Nfkqkilv - 1)
    if (_MJnIswvwh >= 1) then
      _mArUHnXe = (_mArUHnXe + 1)
      local _MOwDKV = (math["floor"]((_IGMWcynNk / (bit32["bxor"](16790049, 12833)))) % 256)
      buffer["writeu8"](_pmiLfEwK, (_mArUHnXe - 1), bit32["bxor"](_MOwDKV, (((_ZntOd + (((_mArUHnXe - 1)) * _jMgwyjc))) % 256)))
    end
    if (_MJnIswvwh >= 2) then
      _mArUHnXe = (_mArUHnXe + 1)
      local _MOwDKV = (math["floor"]((_IGMWcynNk / 65536)) % 256)
      buffer["writeu8"](_pmiLfEwK, (_mArUHnXe - 1), bit32["bxor"](_MOwDKV, (((_ZntOd + (((_mArUHnXe - 1)) * _jMgwyjc))) % 256)))
    end
    if (_MJnIswvwh >= 3) then
      _mArUHnXe = (_mArUHnXe + 1)
      local _MOwDKV = (math["floor"]((_IGMWcynNk / 256)) % 256)
      buffer["writeu8"](_pmiLfEwK, (_mArUHnXe - 1), bit32["bxor"](_MOwDKV, (((_ZntOd + (((_mArUHnXe - 1)) * _jMgwyjc))) % 256)))
    end
    if (_MJnIswvwh >= 4) then
      _mArUHnXe = (_mArUHnXe + 1)
      local _MOwDKV = (_IGMWcynNk % 256)
      buffer["writeu8"](_pmiLfEwK, (_mArUHnXe - 1), bit32["bxor"](_MOwDKV, (((_ZntOd + (((_mArUHnXe - 1)) * _jMgwyjc))) % 256)))
    end
    _VVwUAe = (_VVwUAe + 5)
  end
  return buffer["readstring"](_pmiLfEwK, 0, _mArUHnXe)
end
    local gjC = function(_lKjDyTW, _DVKHBoz)
  local _QsDqoNj = {["_lKjDyTW"] = _lKjDyTW, ["_DVKHBoz"] = _DVKHBoz, ["_WoXoplvwu"] = 0, ["_ftuRAgVeg"] = 0, ["_BzzopJ"] = 4294967295}
  return _QsDqoNj
end
    local YnV = function(_eqTHklrA)
  local _MOwDKV
  if (_eqTHklrA["_WoXoplvwu"] < _eqTHklrA["_DVKHBoz"]) then
    _MOwDKV = buffer["readu8"](_eqTHklrA["_lKjDyTW"], _eqTHklrA["_WoXoplvwu"])
  else
    _MOwDKV = 0
  end
  _eqTHklrA["_WoXoplvwu"] = (_eqTHklrA["_WoXoplvwu"] + 1)
  return _MOwDKV
end
    local Cgj = function(_eqTHklrA)
  if (_eqTHklrA["_BzzopJ"] < (bit32["bxor"](16799686, 22470))) then
    _eqTHklrA["_BzzopJ"] = bit32["lshift"](_eqTHklrA["_BzzopJ"], 8)
    _eqTHklrA["_ftuRAgVeg"] = bit32["bor"](bit32["lshift"](_eqTHklrA["_ftuRAgVeg"], 8), YnV(_eqTHklrA))
  end
end
    local bJP = function(_eqTHklrA, probs, _cymcscTwl)
  local _WoXoplvwu = probs[_cymcscTwl]
  local _rhiBAf = (bit32["rshift"](_eqTHklrA["_BzzopJ"], 11) * _WoXoplvwu)
  local _ISoeNL
  if (_eqTHklrA["_ftuRAgVeg"] < _rhiBAf) then
    _eqTHklrA["_BzzopJ"] = _rhiBAf
    probs[_cymcscTwl] = (_WoXoplvwu + bit32["rshift"]((2048 - _WoXoplvwu), 5))
    _ISoeNL = 0
  else
    _eqTHklrA["_BzzopJ"] = (_eqTHklrA["_BzzopJ"] - _rhiBAf)
    _eqTHklrA["_ftuRAgVeg"] = (_eqTHklrA["_ftuRAgVeg"] - _rhiBAf)
    probs[_cymcscTwl] = (_WoXoplvwu - bit32["rshift"](_WoXoplvwu, 5))
    _ISoeNL = 1
  end
  Cgj(_eqTHklrA)
  return _ISoeNL
end
    local Phg = function(_eqTHklrA, nbits)
  local _ykSfxY = 0
  for _ = 1, nbits do
    _eqTHklrA["_BzzopJ"] = bit32["rshift"](_eqTHklrA["_BzzopJ"], 1)
    local _hMQeQ
    if (_eqTHklrA["_ftuRAgVeg"] >= _eqTHklrA["_BzzopJ"]) then
      _eqTHklrA["_ftuRAgVeg"] = (_eqTHklrA["_ftuRAgVeg"] - _eqTHklrA["_BzzopJ"])
      _hMQeQ = 1
    else
      _hMQeQ = 0
    end
    _ykSfxY = ((_ykSfxY * 2) + _hMQeQ)
    Cgj(_eqTHklrA)
  end
  return _ykSfxY
end
    local Ch0 = function(_eqTHklrA, probs, _UvjaXQ, nbits)
  local _goEvGg = 1
  for _ = 1, nbits do
    _goEvGg = ((_goEvGg * 2) + bJP(_eqTHklrA, probs, (_UvjaXQ + _goEvGg)))
  end
  return (_goEvGg - bit32["lshift"](1, nbits))
end
    local GsV = function(_eqTHklrA, probs, _UvjaXQ, nbits)
  local _goEvGg = 1
  local _ykSfxY = 0
  for _cymcscTwl = 0, (nbits - 1) do
    local _MOwDKV = bJP(_eqTHklrA, probs, (_UvjaXQ + _goEvGg))
    _goEvGg = ((_goEvGg * 2) + _MOwDKV)
    _ykSfxY = (_ykSfxY + bit32["lshift"](_MOwDKV, _cymcscTwl))
  end
  return _ykSfxY
end
    local Jor = function(_bCcaZkxW, _OBjlnhzs, _bTjxGQhoU, _iiqDG, _Xxwbxp)
  local qGI = (bit32["bxor"](45626, 46650))
  local qFt = (bit32["bxor"](9196, 8428))
  local _tYrru = buffer["fromstring"](_bCcaZkxW)
  local _rxMMvjsUW = (#_bCcaZkxW)
  local _eqTHklrA = gjC(_tYrru, _rxMMvjsUW)
  YnV(_eqTHklrA)
  for _ = 1, 4 do
    _eqTHklrA["_ftuRAgVeg"] = bit32["bor"](bit32["lshift"](_eqTHklrA["_ftuRAgVeg"], 8), YnV(_eqTHklrA))
  end
  local _EOoStZdU = bit32["lshift"](1, _Xxwbxp)
  local _qbIHGDEf = (_EOoStZdU - 1)
  local _aGjBk = (bit32["lshift"](1, _iiqDG) - 1)
  local _UtUFe, _vbRnJ = {}, {}
  for s = 0, 11 do
    _UtUFe[s] = {}
    _vbRnJ[s] = {}
    for _WoXoplvwu = 0, (_EOoStZdU - 1) do
      _UtUFe[s][_WoXoplvwu] = qGI
      _vbRnJ[s][_WoXoplvwu] = qGI
    end
  end
  local _CGcjbQ, _vTMQPj, _GKukx, _TywvX = {}, {}, {}, {}
  for s = 0, 11 do
    _CGcjbQ[s] = qGI
    _vTMQPj[s] = qGI
    _GKukx[s] = qGI
    _TywvX[s] = qGI
  end
  local _GLlbVWF = {}
  for _cymcscTwl = 0, 3 do
    _GLlbVWF[_cymcscTwl] = {}
    for _MbkxTMrYU = 0, 64 do
      _GLlbVWF[_cymcscTwl][_MbkxTMrYU] = qGI
    end
  end
  local _yDNLAreA = {}
  for _cymcscTwl = 0, 114 do
    _yDNLAreA[_cymcscTwl] = qGI
  end
  local _TNXdyaesV = {}
  for _cymcscTwl = 0, 16 do
    _TNXdyaesV[_cymcscTwl] = qGI
  end
  local function newLenDec()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _rBfDalX = {["choice"] = {qGI, qGI}, ["low"] = {}, ["mid"] = {}, ["high"] = {}}
    for _WoXoplvwu = 0, (_EOoStZdU - 1) do
      _rBfDalX["low"][_WoXoplvwu] = {}
      _rBfDalX["mid"][_WoXoplvwu] = {}
      for _cymcscTwl = 0, 8 do
        _rBfDalX["low"][_WoXoplvwu][_cymcscTwl] = qGI
        _rBfDalX["mid"][_WoXoplvwu][_cymcscTwl] = qGI
      end
    end
    for _cymcscTwl = 0, 256 do
      _rBfDalX["high"][_cymcscTwl] = qGI
    end
    return _rBfDalX
  end
  local function decodeLen(_rBfDalX, _ZMuLyYH)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    if (bJP(_eqTHklrA, _rBfDalX["choice"], 1) == 0) then
      return Ch0(_eqTHklrA, _rBfDalX["low"][_ZMuLyYH], 0, 3)
    end
    if (bJP(_eqTHklrA, _rBfDalX["choice"], 2) == 0) then
      return (8 + Ch0(_eqTHklrA, _rBfDalX["mid"][_ZMuLyYH], 0, 3))
    end
    return (16 + Ch0(_eqTHklrA, _rBfDalX["high"], 0, 8))
  end
  local _oBCyRvzZF = newLenDec()
  local _UxowKRm = newLenDec()
  local _VjYypDCoF = {}
  local _HIBQP = bit32["lshift"](qFt, (_bTjxGQhoU + _iiqDG))
  for _cymcscTwl = 0, _HIBQP do
    _VjYypDCoF[_cymcscTwl] = qGI
  end
  local _dlIECE = 0
  local _qMFFiGW, _rVyWRWgs, _afQtJTq, _ClVej = 0, 0, 0, 0
  local _pmiLfEwK = buffer["create"]((((_OBjlnhzs > 0) and _OBjlnhzs) or 1))
  local _bwspKU = 0
  while (_bwspKU < _OBjlnhzs) do
    local _ZMuLyYH = (_bwspKU % _EOoStZdU)
    if (bJP(_eqTHklrA, _UtUFe[_dlIECE], _ZMuLyYH) == 0) then
      local _cXYIuD = 0
      if (_bwspKU > 0) then
        _cXYIuD = buffer["readu8"](_pmiLfEwK, (_bwspKU - 1))
      end
      local _EjVht = (bit32["lshift"](bit32["band"](_bwspKU, _aGjBk), _bTjxGQhoU) + bit32["rshift"](_cXYIuD, (8 - _bTjxGQhoU)))
      local _UvjaXQ = (_EjVht * qFt)
      local _goEvGg = 1
      if (_dlIECE < 7) then
        while (_goEvGg < 256) do
          _goEvGg = ((_goEvGg * 2) + bJP(_eqTHklrA, _VjYypDCoF, (_UvjaXQ + _goEvGg)))
        end
      else
        local _NriEJgFP = buffer["readu8"](_pmiLfEwK, ((_bwspKU - _qMFFiGW) - 1))
        while (_goEvGg < 256) do
          _NriEJgFP = bit32["band"]((_NriEJgFP * 2), 511)
          local _yGkYMJtjA = bit32["band"](bit32["rshift"](_NriEJgFP, 8), 1)
          local _MOwDKV = bJP(_eqTHklrA, _VjYypDCoF, ((_UvjaXQ + bit32["lshift"]((1 + _yGkYMJtjA), 8)) + _goEvGg))
          _goEvGg = ((_goEvGg * 2) + _MOwDKV)
          if (_yGkYMJtjA ~= _MOwDKV) then
            while (_goEvGg < 256) do
              _goEvGg = ((_goEvGg * 2) + bJP(_eqTHklrA, _VjYypDCoF, (_UvjaXQ + _goEvGg)))
            end
            break
          end
        end
      end
      buffer["writeu8"](_pmiLfEwK, _bwspKU, (_goEvGg % 256))
      _bwspKU = (_bwspKU + 1)
      if (_dlIECE < 4) then
        _dlIECE = 0
      elseif (_dlIECE < 10) then
        _dlIECE = (_dlIECE - 3)
      else
        _dlIECE = (_dlIECE - 6)
      end
    else
      local _SxygbTA
      if (bJP(_eqTHklrA, _CGcjbQ, _dlIECE) == 1) then
        if (bJP(_eqTHklrA, _vTMQPj, _dlIECE) == 0) then
          if (bJP(_eqTHklrA, _vbRnJ[_dlIECE], _ZMuLyYH) == 0) then
            _dlIECE = ((((_dlIECE < 7)) and 9) or 11)
            buffer["writeu8"](_pmiLfEwK, _bwspKU, buffer["readu8"](_pmiLfEwK, ((_bwspKU - _qMFFiGW) - 1)))
            _bwspKU = (_bwspKU + 1)
            _SxygbTA = (-1)
          end
        else
          local _Wwapysh
          if (bJP(_eqTHklrA, _GKukx, _dlIECE) == 0) then
            _Wwapysh = _rVyWRWgs
          else
            if (bJP(_eqTHklrA, _TywvX, _dlIECE) == 0) then
              _Wwapysh = _afQtJTq
            else
              _Wwapysh = _ClVej
              _ClVej = _afQtJTq
            end
            _afQtJTq = _rVyWRWgs
          end
          _rVyWRWgs = _qMFFiGW
          _qMFFiGW = _Wwapysh
        end
        if (_SxygbTA ~= (-1)) then
          _SxygbTA = (decodeLen(_UxowKRm, _ZMuLyYH) + 2)
          _dlIECE = ((((_dlIECE < 7)) and 8) or 11)
        end
      else
        _ClVej, _afQtJTq, _rVyWRWgs = _afQtJTq, _rVyWRWgs, _qMFFiGW
        _SxygbTA = (decodeLen(_oBCyRvzZF, _ZMuLyYH) + 2)
        _dlIECE = ((((_dlIECE < 7)) and 7) or 10)
        local _SjYIWqYc = (_SxygbTA - 2)
        if (_SjYIWqYc > 3) then
          _SjYIWqYc = 3
        end
        local _gEEcAYSy = Ch0(_eqTHklrA, _GLlbVWF[_SjYIWqYc], 0, 6)
        if (_gEEcAYSy < 4) then
          _qMFFiGW = _gEEcAYSy
        else
          local _QFfOz = (bit32["rshift"](_gEEcAYSy, 1) - 1)
          _qMFFiGW = bit32["lshift"](bit32["bor"](2, bit32["band"](_gEEcAYSy, 1)), _QFfOz)
          if (_gEEcAYSy < 14) then
            _qMFFiGW = (_qMFFiGW + GsV(_eqTHklrA, _yDNLAreA, (_qMFFiGW - _gEEcAYSy), _QFfOz))
          else
            _qMFFiGW = (_qMFFiGW + bit32["lshift"](Phg(_eqTHklrA, (_QFfOz - 4)), 4))
            _qMFFiGW = (_qMFFiGW + GsV(_eqTHklrA, _TNXdyaesV, 0, 4))
          end
        end
      end
      if (_SxygbTA ~= (-1)) then
        for _ = 1, _SxygbTA do
          if (_bwspKU >= _OBjlnhzs) then
            break
          end
          buffer["writeu8"](_pmiLfEwK, _bwspKU, buffer["readu8"](_pmiLfEwK, ((_bwspKU - _qMFFiGW) - 1)))
          _bwspKU = (_bwspKU + 1)
        end
      end
    end
  end
  return _pmiLfEwK
end
    local TU3 = function(_xBTvr, _XvoXhz, maskKey, maskStep, _OBjlnhzs, _bTjxGQhoU, _iiqDG, _Xxwbxp)
  return Jor(sP7(_xBTvr, _XvoXhz, maskKey, maskStep), _OBjlnhzs, _bTjxGQhoU, _iiqDG, _Xxwbxp)
end
    local pyn_unp
    local pyn_done
    local function pyn_rb(i)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((string["byte"](Arx, (i + 1)) - Fom[3](i))) % 256)
    end
    local function pyn_pm(pos)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((((pos * 131) + (tUf * 17)) + 73)) % 256)
    end
    local function pyn_dec()
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      if pyn_done then
        return pyn_unp
      end
      pyn_done = true
      local pyn_buf = buffer["create"](Gmo)
      local pyn_dl = (ZUA - 3)
      local pyn_m = 7
      for pyn_i = 0, (pyn_dl - 1) do
        pyn_m = ((((((pyn_m * 131) + string["byte"](Arx, (pyn_i + 1))) + (pyn_i * 7)) + (Fom[3](pyn_i) * 31))) % 1000003)
      end
      local pyn_t = ((string["byte"](Arx, (pyn_dl + 1)) + (string["byte"](Arx, (pyn_dl + 2)) * 256)) + (string["byte"](Arx, (pyn_dl + 3)) * 65536))
      if (pyn_t ~= pyn_m) then
        return nil
      end
      local pyn_n = (pyn_rb(12) + (pyn_rb(13) * 256))
      if ((pyn_n < 1) or ((25 + (pyn_n * 14)) > ZUA)) then
        return nil
      end
      local pyn_hp = (14 + (pyn_n * 14))
      if ((pyn_hp + 8) ~= pyn_dl) then
        return nil
      end
      local pyn_h = 0
      for pyn_i = 1, pyn_n do
        local pyn_e = (14 + (((pyn_i - 1)) * 14))
        local pyn_f = {}
        local pyn_o = pyn_e
        for pyn_k = 1, 4 do
          local pyn_id = pyn_rb(((8 + pyn_k) - 1))
          local pyn_w = ((((pyn_id == 1)) and 2) or 4)
          local pyn_v = (pyn_rb(pyn_o) + (pyn_rb((pyn_o + 1)) * 256))
          if (pyn_w == 4) then
            pyn_v = ((pyn_v + (pyn_rb((pyn_o + 2)) * 65536)) + (pyn_rb((pyn_o + 3)) * 16777216))
          end
          pyn_f[pyn_id] = pyn_v
          pyn_o = (pyn_o + pyn_w)
        end
        local pyn_st = (pyn_f[0] - 1)
        local pyn_ln = pyn_f[1]
        local pyn_of = pyn_f[2]
        local pyn_wt = pyn_f[3]
        if (((((pyn_st < 0) or (pyn_ln < 1)) or (pyn_of < ZUA)) or ((pyn_of + pyn_ln) > yPl)) or ((pyn_st + pyn_ln) > Gmo)) then
          return nil
        end
        local pyn_d = 7
        for pyn_j = 0, (pyn_ln - 1) do
          local pyn_x = (pyn_st + pyn_j)
          local pyn_v = (((string["byte"](Arx, ((pyn_of + pyn_j) + 1)) - Fom[4](pyn_i, pyn_h, pyn_x, pyn_ln))) % 256)
          pyn_v = (((f16[(pyn_v + 1)] - Fom[8](pyn_x, dSB, Adm, lpc, dyz))) % 256)
          pyn_v = RpC(pyn_v, Fom[7](pyn_x, LeQ, c7M, DyM, HQ5))
          pyn_v = RpC(pyn_v, Fom[13](pyn_x, h10))
          buffer["writeu8"](pyn_buf, pyn_x, pyn_v)
          pyn_d = (((((pyn_d * 131) + pyn_v) + Fom[5](pyn_j))) % 1000003)
        end
        if ((pyn_wt ~= 0) and (pyn_d ~= pyn_wt)) then
          return nil
        end
        pyn_h = pyn_d
      end
      local pyn_raw = Jor(buffer["tostring"](pyn_buf), Dth, Jpf, J9v, oVh)
      if (not pyn_raw) then
        return nil
      end
      local pyn_mb = buffer["create"](Dth)
      for pyn_i = 0, (Dth - 1) do
        buffer["writeu8"](pyn_mb, pyn_i, (((buffer["readu8"](pyn_raw, pyn_i) + pyn_pm(pyn_i))) % 256))
      end
      pyn_raw = nil
      pyn_unp = pyn_mb
      return pyn_unp
    end
    local function kih(proto)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local pyn_u = pyn_dec()
      if (not pyn_u) then
        return nil
      end
      local pyn_off = Fom[1](proto["eXK"], 1)
      local pyn_bl = Fom[1](proto["ZVN"], 2)
      if (((pyn_off < 0) or (pyn_bl < 8)) or ((pyn_off + pyn_bl) > Dth)) then
        return nil
      end
      local pyn_pb = buffer["create"](pyn_bl)
      for pyn_i = 0, (pyn_bl - 1) do
        buffer["writeu8"](pyn_pb, pyn_i, (((buffer["readu8"](pyn_u, (pyn_off + pyn_i)) - pyn_pm((pyn_off + pyn_i)))) % 256))
      end
      return pyn_pb
    end
    for xSh = 1, nHi do
      local yY7 = av8[xSh]
      if (type(yY7) ~= "table") then
        do
          return function()

end
        end
      end
      if (type(yY7["owO"]) ~= "table") then
        do
          return function()

end
        end
      end
      local yY7_off = Fom[1](yY7["eXK"], 1)
      local yY7_bl = Fom[1](yY7["ZVN"], 2)
      if (((type(yY7_off) ~= "number") or (yY7_off < 0)) or (yY7_bl < 8)) then
        do
          return function()

end
        end
      end
      if ((yY7_off + yY7_bl) > Dth) then
        do
          return function()

end
        end
      end
    end
    for xSh = 1, nHi do
      setmetatable(av8[xSh], {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    end
    local Ybb = {}
    local VHX = {}
    for xSh = 0, 255 do
      VHX[(xSh + 1)] = xSh
    end
    for xSh = 255, 1, (-1) do
      local fdc = Fom[15](xSh)
      VHX[(xSh + 1)], VHX[(fdc + 1)] = VHX[(fdc + 1)], VHX[(xSh + 1)]
    end
    for xSh = 0, 255 do
      Ybb[(xSh + 1)] = string["byte"](rIs, (VHX[(xSh + 1)] + 1))
    end
    local REY
    REY = function(a64, Ga7, ...)
  local Mi1 = {...}
  local hps = select("#", ...)
  local OFu = kih(a64)
  if (not OFu) then
    return 
  end
  local NgM = (buffer["readu8"](OFu, 0) + (buffer["readu8"](OFu, 1) * 256))
  local jCR = buffer["readu8"](OFu, 2)
  local iwu = (buffer["readu8"](OFu, 4) + (buffer["readu8"](OFu, 5) * 256))
  local FFH = (buffer["readu8"](OFu, 6) + (buffer["readu8"](OFu, 7) * 256))
  local Esm = {}
  local KZY = buffer["readu8"](OFu, 3)
  for xSh = 1, NgM do
    Esm[((KZY + xSh) - 1)] = Mi1[xSh]
  end
  local Gt1 = a64["owO"]
  local Iwt = 1
  local k6P = (KZY + NgM)
  local UTM
  local lO5 = Fom[1](a64["Zit"], 3)
  local pQR = Fom[1](a64["pQR"], 4)
  local I7Z = Fom[1](a64["I7Z"], 5)
  local Fq9 = function(Fgy)
  local _h = (((((((pQR * ((Fgy + 1))) + (I7Z * 7919)) + (lO5 * 2654435)) + (Fgy * 40503)) + 17)) % 16777216)
  _h = ((((_h * 2654435) + 97)) % 16777216)
  _h = (((_h + math["floor"]((_h / 8192)))) % 16777216)
  return (_h % 65536)
end
  local wzo, M9P = Fom[2](lO5)
  local pLu = 1
  for yqO = 1, 8 do
    pLu = (((pLu * ((2 - (wzo * pLu))))) % 256)
  end
  local ZXn = Fom[1](a64["ZVN"], 2)
  local HNI = function(cyy)
  if (cyy <= 70) then
    if (cyy <= 25) then
      if (cyy <= 11) then
        if (cyy <= 5) then
          if (cyy <= 1) then
            if (cyy == 1) then
              Esm[(k6P + 1)] = Esm[k6P]
            else
              return 
            end
          else
            if (cyy <= 2) then
              if (cyy == 2) then
                Esm[51] = (Esm[39] or 0)
              else
                return 
              end
            else
              if (cyy <= 3) then
                if (cyy == 3) then
                  local cYB = 18351
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local DdU = Pwo[(Pka + 1)]
                  local Daj
                  if (DdU and (DdU[1] == 0)) then
                    Daj = LNB[DdU[2]][DdU[3]]
                  else
                    Daj = nLp((Pka + 1), lO5)
                  end
                  Esm[eJv] = Daj
                else
                  return 
                end
              else
                if (cyy <= 4) then
                  if (cyy == 4) then
                    Esm[(k6P + 1)] = Esm[k6P]
                  else
                    return 
                  end
                else
                  if (cyy == 5) then
                    local SXi = 51036
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = {}
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (cyy <= 9) then
            if (cyy <= 7) then
              if (cyy <= 6) then
                if (cyy == 6) then
                  local GQM = 39790
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  Ga7[(Pka + 1)][1] = Esm[eJv]
                else
                  return 
                end
              else
                if (cyy == 7) then
                  local _junk = (((Iwt % 7)) + 4)
                else
                  return 
                end
              end
            else
              if (cyy <= 8) then
                if (cyy == 8) then
                  local vht = 14261
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Tg6 = Pwo[(cIy + 1)]
                  local Uat
                  if (Tg6 and (Tg6[1] == 0)) then
                    Uat = LNB[Tg6[2]][Tg6[3]]
                  else
                    Uat = nLp((cIy + 1), lO5)
                  end
                  Esm[(eJv + 1)] = Esm[Pka]
                  Esm[eJv] = Esm[Pka][Uat]
                else
                  return 
                end
              else
                if (cyy == 9) then
                  local _junk = Esm[56]
                  Esm[23] = _junk
                else
                  return 
                end
              end
            end
          else
            if (cyy <= 10) then
              if (cyy == 10) then
                local x2j = 57392
                local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                if (((Esm[Pka] < Esm[cIy])) ~= ((eJv ~= 0))) then
                  Iwt = ((Iwt + 1) + 2)
                end
              else
                return 
              end
            else
              if (cyy == 11) then
                local _junk = Esm[23]
                Esm[32] = _junk
              else
                return 
              end
            end
          end
        end
      else
        if (cyy <= 18) then
          if (cyy <= 13) then
            if (cyy <= 12) then
              if (cyy == 12) then
                Esm[(k6P + 1)] = Esm[k6P]
              else
                return 
              end
            else
              if (cyy == 13) then
                local APz = 21337
                local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local KeN = Pwo[(Pka + 1)]
                local mp2
                if (KeN and (KeN[1] == 0)) then
                  mp2 = LNB[KeN[2]][KeN[3]]
                else
                  mp2 = nLp((Pka + 1), lO5)
                end
                iUi[mp2] = Esm[eJv]
              else
                return 
              end
            end
          else
            if (cyy <= 16) then
              if (cyy <= 15) then
                if (cyy <= 14) then
                  if (cyy == 14) then
                    local NHj = 14423
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = (-Esm[Pka])
                  else
                    return 
                  end
                else
                  if (cyy == 15) then
                    Esm[(k6P + 1)] = Esm[k6P]
                  else
                    return 
                  end
                end
              else
                if (cyy == 16) then
                  local DtM = 38875
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  Esm[eJv] = {Esm[Pka]}
                else
                  return 
                end
              end
            else
              if (cyy <= 17) then
                if (cyy == 17) then
                  Esm[63] = (Esm[26] or 0)
                else
                  return 
                end
              else
                if (cyy == 18) then
                  local NeM = 18477
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cyn = Pwo[(Pka + 1)]
                  local Cbq
                  if (cyn and (cyn[1] == 0)) then
                    Cbq = LNB[cyn[2]][cyn[3]]
                  else
                    Cbq = nLp((Pka + 1), lO5)
                  end
                  Esm[eJv][Cbq] = Esm[cIy]
                else
                  return 
                end
              end
            end
          end
        else
          if (cyy <= 21) then
            if (cyy <= 20) then
              if (cyy <= 19) then
                if (cyy == 19) then
                  local kBM = 50771
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  if (((Esm[Pka] <= Esm[cIy])) ~= ((eJv ~= 0))) then
                    Iwt = ((Iwt + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (cyy == 20) then
                  local noI = 62736
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  Esm[eJv] = (#(Esm[Pka]))
                else
                  return 
                end
              end
            else
              if (cyy == 21) then
                local phe = 12605
                local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local bUa = Esm[Pka]
                Esm[eJv] = (bUa * Esm[cIy])
              else
                return 
              end
            end
          else
            if (cyy <= 23) then
              if (cyy <= 22) then
                if (cyy == 22) then
                  local hrD = 61703
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = ((((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536)) - 32768)
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local _hxl = Esm[eJv]
                  local _Hch = Esm[(eJv + 1)]
                  local _pYk = Esm[(eJv + 2)]
                  local _ho8 = {_hxl(_Hch, _pYk)}
                  if (_ho8[1] ~= nil) then
                    Esm[(eJv + 2)] = _ho8[1]
                    for _fOY = 1, cIy do
                      Esm[((eJv + 2) + _fOY)] = _ho8[_fOY]
                    end
                    Iwt = (Iwt + Pka)
                  end
                else
                  return 
                end
              else
                if (cyy == 23) then
                  local aCR = 37533
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local U7E = Esm[Pka]
                  Esm[eJv] = (U7E + Esm[cIy])
                else
                  return 
                end
              end
            else
              if (cyy <= 24) then
                if (cyy == 24) then
                  local _junk = Esm[40]
                  Esm[56] = _junk
                else
                  return 
                end
              else
                if (cyy == 25) then
                  local v1m = 4014
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local C8q = Pwo[(cIy + 1)]
                  local swN
                  if (C8q and (C8q[1] == 0)) then
                    swN = LNB[C8q[2]][C8q[3]]
                  else
                    swN = nLp((cIy + 1), lO5)
                  end
                  Esm[eJv] = Esm[Pka][swN]
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (cyy <= 50) then
        if (cyy <= 40) then
          if (cyy <= 31) then
            if (cyy <= 26) then
              if (cyy == 26) then
                local xaC = 33679
                local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local Pka = ((((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536)) - 32768)
                Iwt = (Iwt + 2)
                Esm[eJv] = (Esm[eJv] - Esm[(eJv + 2)])
                Iwt = (Iwt + Pka)
              else
                return 
              end
            else
              if (cyy <= 28) then
                if (cyy == 28) then
                  local Meq = 62403
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local _pYk = Esm[eJv]
                  local _Cln = (((_pYk ~= nil) and (_pYk ~= false)))
                  if (_Cln ~= ((Pka ~= 0))) then
                    Iwt = ((Iwt + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (cyy <= 30) then
                  if (cyy <= 29) then
                    if (cyy == 29) then
                      local XOl = 54507
                      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local _pYk = Esm[Pka]
                      local _Cln = (((_pYk ~= nil) and (_pYk ~= false)))
                      if (_Cln == ((cIy ~= 0))) then
                        Esm[eJv] = _pYk
                      else
                        Iwt = ((Iwt + 1) + 2)
                      end
                    else
                      return 
                    end
                  else
                    if (cyy == 30) then
                      local J2I = 61520
                      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      Esm[eJv] = (Esm[cIy] + Esm[Pka])
                    else
                      return 
                    end
                  end
                else
                  if (cyy == 31) then
                    local _junk = Esm[27]
                    Esm[59] = _junk
                  else
                    return 
                  end
                end
              end
            end
          else
            if (cyy <= 35) then
              if (cyy <= 33) then
                if (cyy <= 32) then
                  if (cyy == 32) then
                    local GIq = 57157
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv][Esm[Pka]] = Esm[cIy]
                  else
                    return 
                  end
                else
                  if (cyy == 33) then
                    local U2h = 39384
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local s8H = Pwo[(Pka + 1)]
                    local L5V
                    if (s8H and (s8H[1] == 0)) then
                      L5V = LNB[s8H[2]][s8H[3]]
                    else
                      L5V = nLp((Pka + 1), lO5)
                    end
                    iUi[L5V] = Esm[eJv]
                  else
                    return 
                  end
                end
              else
                if (cyy <= 34) then
                  if (cyy == 34) then
                    local SIx = 9090
                  else
                    return 
                  end
                else
                  if (cyy == 35) then
                    local qzV = 40098
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = (Esm[Pka] ^ Esm[cIy])
                  else
                    return 
                  end
                end
              end
            else
              if (cyy <= 36) then
                if (cyy == 36) then
                  local Jtg = 59595
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local _qjD = Fom[1](Gt1[(Pka + 1)], ((16 + Pka) + 1))
                  local _fq8 = av8[_qjD]
                  local _nb = kih(_fq8)
                  local _QIi = 0
                  if _nb then
                    _QIi = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                  end
                  local _IYr = {}
                  for _fOY = 1, _QIi do
                    local _yyH = (((pLu * ((((buffer["readu8"](OFu, (Iwt + 7)) - M9P)) % 256)))) % 256)
                    Iwt = (Iwt + 1)
                    if (((_yyH == RpC(214, RpC(214, RpC(214, 98)))) or (_yyH == RpC(126, RpC(126, 71))))) then
                      local _UlE = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local _SNp = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      _IYr[_fOY] = Esm[_UlE]
                    else
                      local _UlE = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local _SNp = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      _IYr[_fOY] = Ga7[(_UlE + 1)]
                    end
                  end
                  local _Bo7 = _fq8
                  Esm[eJv] = function(...)
  return REY(_Bo7, _IYr, ...)
end
                else
                  return 
                end
              else
                if (cyy <= 37) then
                  if (cyy == 37) then
                    local PcL = 53172
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    if (Pka == 0) then
                      local _Bqg = (hps - NgM)
                      if (_Bqg < 0) then
                        _Bqg = 0
                      end
                      for _fOY = 1, _Bqg do
                        Esm[((eJv + _fOY) - 1)] = Mi1[(NgM + _fOY)]
                      end
                      k6P = (eJv + _Bqg)
                    else
                      local _q7m = (Pka - 1)
                      for _fOY = 1, _q7m do
                        Esm[((eJv + _fOY) - 1)] = Mi1[(NgM + _fOY)]
                      end
                    end
                  else
                    return 
                  end
                else
                  if (cyy <= 39) then
                    if (cyy <= 38) then
                      if (cyy == 38) then
                        local _junk = Esm[45]
                        Esm[37] = _junk
                      else
                        return 
                      end
                    else
                      if (cyy == 39) then
                        local IXc = 52136
                        local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        Esm[eJv] = Esm[Pka][Esm[cIy]]
                      else
                        return 
                      end
                    end
                  else
                    if (cyy == 40) then
                      Esm[(k6P + 1)] = Esm[k6P]
                    else
                      return 
                    end
                  end
                end
              end
            end
          end
        else
          if (cyy <= 46) then
            if (cyy <= 44) then
              if (cyy <= 41) then
                if (cyy == 41) then
                  local SyX = 5771
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local ndm = Esm[cIy]
                  Esm[eJv] = (ndm + Esm[Pka])
                else
                  return 
                end
              else
                if (cyy <= 43) then
                  if (cyy <= 42) then
                    if (cyy == 42) then
                      Esm[63] = nil
                    else
                      return 
                    end
                  else
                    if (cyy == 43) then
                      Esm[49] = nil
                    else
                      return 
                    end
                  end
                else
                  if (cyy == 44) then
                    local IOQ = 58561
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local _Hch = Esm[Pka]
                    for _fOY = (Pka + 1), cIy do
                      _Hch = (_Hch .. Esm[_fOY])
                    end
                    Esm[eJv] = _Hch
                  else
                    return 
                  end
                end
              end
            else
              if (cyy <= 45) then
                if (cyy == 45) then
                  Esm[(k6P + 1)] = Esm[k6P]
                else
                  return 
                end
              else
                if (cyy == 46) then
                  local hGh = 15674
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local _hxl = Esm[eJv]
                  local _Eoy
                  if (Pka == 0) then
                    _Eoy = ((k6P - eJv) - 1)
                  else
                    _Eoy = (Pka - 1)
                  end
                  local _ho8 = table["pack"](_hxl(yLV(Esm, (eJv + 1), (eJv + _Eoy))))
                  local _h0C = _ho8["n"]
                  if (cIy == 0) then
                    for _fOY = 1, _h0C do
                      Esm[((eJv + _fOY) - 1)] = _ho8[_fOY]
                    end
                    k6P = (eJv + _h0C)
                  else
                    local _q7m = (cIy - 1)
                    for _fOY = 1, _q7m do
                      Esm[((eJv + _fOY) - 1)] = _ho8[_fOY]
                    end
                  end
                else
                  return 
                end
              end
            end
          else
            if (cyy <= 47) then
              if (cyy == 47) then
                local IeD = 52308
                local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local BRh = Pwo[(Pka + 1)]
                local VSP
                if (BRh and (BRh[1] == 0)) then
                  VSP = LNB[BRh[2]][BRh[3]]
                else
                  VSP = nLp((Pka + 1), lO5)
                end
                Esm[eJv][VSP] = Esm[cIy]
              else
                return 
              end
            else
              if (cyy <= 49) then
                if (cyy <= 48) then
                  if (cyy == 48) then
                    local yop = 25593
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = Esm[Pka]
                  else
                    return 
                  end
                else
                  if (cyy == 49) then
                    local xGD = 28484
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = (not Esm[Pka])
                  else
                    return 
                  end
                end
              else
                if (cyy == 50) then
                  local Kfh = 33025
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local p8w = Pwo[(Pka + 1)]
                  local iL0
                  if (p8w and (p8w[1] == 0)) then
                    iL0 = LNB[p8w[2]][p8w[3]]
                  else
                    iL0 = nLp((Pka + 1), lO5)
                  end
                  Esm[eJv] = iUi[iL0]
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (cyy <= 62) then
          if (cyy <= 53) then
            if (cyy <= 51) then
              if (cyy == 51) then
                local r3U = 53380
              else
                return 
              end
            else
              if (cyy <= 52) then
                if (cyy == 52) then
                  Esm[12] = (Esm[50] or 0)
                else
                  return 
                end
              else
                if (cyy == 53) then
                  local NBG = 12520
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local _hxl = Esm[eJv]
                  local _Eoy
                  if (Pka == 0) then
                    _Eoy = ((k6P - eJv) - 1)
                  else
                    _Eoy = (Pka - 1)
                  end
                  local _ho8 = table["pack"](_hxl(yLV(Esm, (eJv + 1), (eJv + _Eoy))))
                  local _h0C = _ho8["n"]
                  if (cIy == 0) then
                    for _fOY = 1, _h0C do
                      Esm[((eJv + _fOY) - 1)] = _ho8[_fOY]
                    end
                    k6P = (eJv + _h0C)
                  else
                    local _q7m = (cIy - 1)
                    for _fOY = 1, _q7m do
                      Esm[((eJv + _fOY) - 1)] = _ho8[_fOY]
                    end
                  end
                else
                  return 
                end
              end
            end
          else
            if (cyy <= 56) then
              if (cyy <= 55) then
                if (cyy <= 54) then
                  if (cyy == 54) then
                    Esm[(k6P + 1)] = Esm[k6P]
                  else
                    return 
                  end
                else
                  if (cyy == 55) then
                    local JDt = 41089
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = Esm[Pka][1]
                  else
                    return 
                  end
                end
              else
                if (cyy == 56) then
                  local PjX = 54445
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  Esm[eJv] = Ga7[(Pka + 1)][1]
                else
                  return 
                end
              end
            else
              if (cyy <= 59) then
                if (cyy <= 58) then
                  if (cyy == 58) then
                    Esm[21] = nil
                  else
                    return 
                  end
                else
                  if (cyy == 59) then
                    local EFv = 4478
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    if (((Esm[Pka] < Esm[cIy])) ~= ((eJv ~= 0))) then
                      Iwt = ((Iwt + 1) + 2)
                    end
                  else
                    return 
                  end
                end
              else
                if (cyy <= 61) then
                  if (cyy <= 60) then
                    if (cyy == 60) then
                      local EOU = 30066
                      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local RiC = Esm[Pka]
                      Esm[eJv] = RiC
                    else
                      return 
                    end
                  else
                    if (cyy == 61) then
                      local YEr = 64561
                      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local _Cln = Esm[eJv]
                      local _ARY = (((cIy - 1)) * 50)
                      local _z2s = ((((Pka == 0)) and (((k6P - eJv) - 1))) or Pka)
                      for _fOY = 1, _z2s do
                        _Cln[(_ARY + _fOY)] = Esm[(eJv + _fOY)]
                      end
                    else
                      return 
                    end
                  end
                else
                  if (cyy == 62) then
                    local _junk = (((Iwt % 7)) + 3)
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (cyy <= 64) then
            if (cyy <= 63) then
              if (cyy == 63) then
                Esm[26] = (Esm[18] or 0)
              else
                return 
              end
            else
              if (cyy == 64) then
                Esm[26] = (((Esm[39] or 0)) + 1)
              else
                return 
              end
            end
          else
            if (cyy <= 66) then
              if (cyy <= 65) then
                if (cyy == 65) then
                  local _junk = Esm[50]
                  Esm[50] = _junk
                else
                  return 
                end
              else
                if (cyy == 66) then
                  local h56 = 12796
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  if (((Esm[Pka] == Esm[cIy])) ~= ((eJv ~= 0))) then
                    Iwt = ((Iwt + 1) + 2)
                  end
                else
                  return 
                end
              end
            else
              if (cyy <= 68) then
                if (cyy <= 67) then
                  if (cyy == 67) then
                    local T3B = 680
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = Ga7[(Pka + 1)][1]
                  else
                    return 
                  end
                else
                  if (cyy == 68) then
                    Esm[9] = nil
                  else
                    return 
                  end
                end
              else
                if (cyy <= 69) then
                  if (cyy == 69) then
                    local Qmb = 59565
                    local Pka = ((((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536)) - 32768)
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = (Esm[eJv] + Esm[(eJv + 2)])
                    local _dnl = Esm[(eJv + 2)]
                    local _fOY = Esm[eJv]
                    local _y80 = Esm[(eJv + 1)]
                    if ((((_dnl >= 0) and (_fOY <= _y80))) or (((_dnl < 0) and (_fOY >= _y80)))) then
                      Esm[(eJv + 3)] = _fOY
                      Iwt = (Iwt + Pka)
                    end
                  else
                    return 
                  end
                else
                  if (cyy == 70) then
                    local fpJ = 60571
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = Esm[Pka][Esm[cIy]]
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      end
    end
  else
    if (cyy <= 110) then
      if (cyy <= 86) then
        if (cyy <= 78) then
          if (cyy <= 73) then
            if (cyy <= 72) then
              if (cyy <= 71) then
                if (cyy == 71) then
                  local _junk = Esm[49]
                  Esm[0] = _junk
                else
                  return 
                end
              else
                if (cyy == 72) then
                  local seT = 20568
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local jN9 = Esm[Pka]
                  Esm[eJv] = math["floor"]((jN9 / Esm[cIy]))
                else
                  return 
                end
              end
            else
              if (cyy == 73) then
                local TXv = 56381
                local eJv = ((((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536)) - 32768)
                Iwt = (Iwt + 2)
                Iwt = (Iwt + eJv)
              else
                return 
              end
            end
          else
            if (cyy <= 74) then
              if (cyy == 74) then
                local aVA = 43101
                local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                Esm[eJv] = Esm[Pka][1]
              else
                return 
              end
            else
              if (cyy <= 76) then
                if (cyy <= 75) then
                  if (cyy == 75) then
                    local KBd = 65363
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    if (((Esm[Pka] == Esm[cIy])) ~= ((eJv ~= 0))) then
                      Iwt = ((Iwt + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (cyy == 76) then
                    local q2r = 5650
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local _qjD = Fom[1](Gt1[(Pka + 1)], ((16 + Pka) + 1))
                    local _fq8 = av8[_qjD]
                    local _nb = kih(_fq8)
                    local _QIi = 0
                    if _nb then
                      _QIi = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                    end
                    local _IYr = {}
                    for _fOY = 1, _QIi do
                      local _yyH = (((pLu * ((((buffer["readu8"](OFu, (Iwt + 7)) - M9P)) % 256)))) % 256)
                      Iwt = (Iwt + 1)
                      if (((_yyH == RpC(231, RpC(231, RpC(215, 99)))) or (_yyH == RpC(88, 31)))) then
                        local _UlE = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        local _SNp = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        _IYr[_fOY] = Esm[_UlE]
                      else
                        local _UlE = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        local _SNp = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        _IYr[_fOY] = Ga7[(_UlE + 1)]
                      end
                    end
                    local _Bo7 = _fq8
                    Esm[eJv] = function(...)
  return REY(_Bo7, _IYr, ...)
end
                  else
                    return 
                  end
                end
              else
                if (cyy <= 77) then
                  if (cyy == 77) then
                    Esm[55] = nil
                  else
                    return 
                  end
                else
                  if (cyy == 78) then
                    Esm[(k6P + 1)] = Esm[k6P]
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (cyy <= 83) then
            if (cyy <= 80) then
              if (cyy <= 79) then
                if (cyy == 79) then
                  Esm[(k6P + 1)] = Esm[k6P]
                else
                  return 
                end
              else
                if (cyy == 80) then
                  local sES = 60402
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local _pYk = Esm[eJv]
                  local _Cln = (((_pYk ~= nil) and (_pYk ~= false)))
                  if (_Cln ~= ((Pka ~= 0))) then
                    Iwt = ((Iwt + 1) + 2)
                  end
                else
                  return 
                end
              end
            else
              if (cyy <= 82) then
                if (cyy <= 81) then
                  if (cyy == 81) then
                    local _junk = (((Iwt % 7)) + 7)
                  else
                    return 
                  end
                else
                  if (cyy == 82) then
                    local l8p = 58093
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local tDU = Pwo[(Pka + 1)]
                    local t2s
                    if (tDU and (tDU[1] == 0)) then
                      t2s = LNB[tDU[2]][tDU[3]]
                    else
                      t2s = nLp((Pka + 1), lO5)
                    end
                    Esm[eJv] = iUi[t2s]
                  else
                    return 
                  end
                end
              else
                if (cyy == 83) then
                  Esm[9] = (Esm[44] or 0)
                else
                  return 
                end
              end
            end
          else
            if (cyy <= 85) then
              if (cyy <= 84) then
                if (cyy == 84) then
                  Esm[21] = (((Esm[29] or 0)) + 4)
                else
                  return 
                end
              else
                if (cyy == 85) then
                  Esm[50] = nil
                else
                  return 
                end
              end
            else
              if (cyy == 86) then
                local iaa = 53869
                local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                Iwt = (Iwt + 2)
                Esm[eJv] = (Esm[Pka] / Esm[cIy])
              else
                return 
              end
            end
          end
        end
      else
        if (cyy <= 101) then
          if (cyy <= 91) then
            if (cyy <= 88) then
              if (cyy <= 87) then
                if (cyy == 87) then
                  Esm[8] = nil
                else
                  return 
                end
              else
                if (cyy == 88) then
                  local h2Y = 22834
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local _hxl = Esm[eJv]
                  local _Eoy
                  if (Pka == 0) then
                    _Eoy = ((k6P - eJv) - 1)
                  else
                    _Eoy = (Pka - 1)
                  end
                  local _ho8 = table["pack"](_hxl(yLV(Esm, (eJv + 1), (eJv + _Eoy))))
                  local _h0C = _ho8["n"]
                  if (cIy == 0) then
                    for _fOY = 1, _h0C do
                      Esm[((eJv + _fOY) - 1)] = _ho8[_fOY]
                    end
                    k6P = (eJv + _h0C)
                  else
                    local _q7m = (cIy - 1)
                    for _fOY = 1, _q7m do
                      Esm[((eJv + _fOY) - 1)] = _ho8[_fOY]
                    end
                  end
                else
                  return 
                end
              end
            else
              if (cyy <= 89) then
                if (cyy == 89) then
                  local bE2 = 63052
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local sry = Esm[Pka]
                  Esm[eJv] = (sry - Esm[cIy])
                else
                  return 
                end
              else
                if (cyy <= 90) then
                  if (cyy == 90) then
                    Esm[57] = (((Esm[56] or 0)) + 5)
                  else
                    return 
                  end
                else
                  if (cyy == 91) then
                    Esm[9] = (Esm[55] or 0)
                  else
                    return 
                  end
                end
              end
            end
          else
            if (cyy <= 94) then
              if (cyy <= 92) then
                if (cyy == 92) then
                  local nry = 63347
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Qi0 = Esm[Pka]
                  Esm[eJv] = (Qi0 - Esm[cIy])
                else
                  return 
                end
              else
                if (cyy <= 93) then
                  if (cyy == 93) then
                    local vzj = 38292
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local O5Y = Esm[Pka]
                    Esm[eJv] = (O5Y % Esm[cIy])
                  else
                    return 
                  end
                else
                  if (cyy == 94) then
                    local mss = 19295
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    for _fOY = eJv, (eJv + Pka) do
                      Esm[_fOY] = nil
                    end
                  else
                    return 
                  end
                end
              end
            else
              if (cyy <= 98) then
                if (cyy <= 95) then
                  if (cyy == 95) then
                    local _junk = Esm[19]
                    Esm[2] = _junk
                  else
                    return 
                  end
                else
                  if (cyy <= 96) then
                    if (cyy == 96) then
                      local rkj = 21336
                      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      Esm[eJv][1] = Esm[Pka]
                    else
                      return 
                    end
                  else
                    if (cyy <= 97) then
                      if (cyy == 97) then
                        Esm[(k6P + 1)] = Esm[k6P]
                      else
                        return 
                      end
                    else
                      if (cyy == 98) then
                        local csv = 25423
                        local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                        Iwt = (Iwt + 2)
                        Esm[eJv] = math["floor"]((Esm[Pka] / Esm[cIy]))
                      else
                        return 
                      end
                    end
                  end
                end
              else
                if (cyy <= 99) then
                  if (cyy == 99) then
                    Esm[18] = nil
                  else
                    return 
                  end
                else
                  if (cyy <= 100) then
                    if (cyy == 100) then
                      local _junk = Esm[51]
                      Esm[44] = _junk
                    else
                      return 
                    end
                  else
                    if (cyy == 101) then
                      local Pdb = 4507
                      local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local t8b = Esm[Pka]
                      Esm[eJv] = (t8b / Esm[cIy])
                    else
                      return 
                    end
                  end
                end
              end
            end
          end
        else
          if (cyy <= 105) then
            if (cyy <= 103) then
              if (cyy <= 102) then
                if (cyy == 102) then
                  Esm[22] = (Esm[24] or 0)
                else
                  return 
                end
              else
                if (cyy == 103) then
                  local D6C = 28275
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  Esm[eJv][1] = Esm[Pka]
                else
                  return 
                end
              end
            else
              if (cyy <= 104) then
                if (cyy == 104) then
                  local _junk = Esm[53]
                  Esm[58] = _junk
                else
                  return 
                end
              else
                if (cyy == 105) then
                  local RIk = 64186
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Xnu = Pwo[(cIy + 1)]
                  local iWn
                  if (Xnu and (Xnu[1] == 0)) then
                    iWn = LNB[Xnu[2]][Xnu[3]]
                  else
                    iWn = nLp((cIy + 1), lO5)
                  end
                  Esm[eJv] = Esm[Pka][iWn]
                else
                  return 
                end
              end
            end
          else
            if (cyy <= 108) then
              if (cyy <= 106) then
                if (cyy == 106) then
                  Esm[5] = (((Esm[12] or 0)) + 6)
                else
                  return 
                end
              else
                if (cyy == 108) then
                  local ofR = 17824
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  Ga7[(Pka + 1)][1] = Esm[eJv]
                else
                  return 
                end
              end
            else
              if (cyy <= 109) then
                if (cyy == 109) then
                  local BQO = 3256
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Mgj = Pwo[(Pka + 1)]
                  local alu
                  if (Mgj and (Mgj[1] == 0)) then
                    alu = LNB[Mgj[2]][Mgj[3]]
                  else
                    alu = nLp((Pka + 1), lO5)
                  end
                  Esm[eJv] = alu
                else
                  return 
                end
              else
                if (cyy == 110) then
                  Esm[5] = (((Esm[58] or 0)) + 0)
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (cyy <= 119) then
        if (cyy <= 116) then
          if (cyy <= 114) then
            if (cyy <= 111) then
              if (cyy == 111) then
                local Xpa = 39485
                local eJv = ((((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536)) - 32768)
                Iwt = (Iwt + 2)
                Iwt = (Iwt + eJv)
              else
                return 
              end
            else
              if (cyy <= 113) then
                if (cyy <= 112) then
                  if (cyy == 112) then
                    Esm[(k6P + 1)] = Esm[k6P]
                  else
                    return 
                  end
                else
                  if (cyy == 113) then
                    local DUG = 2187
                    local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                    Iwt = (Iwt + 2)
                    Esm[eJv] = ((Pka ~= 0))
                    if (cIy ~= 0) then
                      Iwt = ((Iwt + 1) + 6)
                    end
                  else
                    return 
                  end
                end
              else
                if (cyy == 114) then
                  Esm[6] = (Esm[20] or 0)
                else
                  return 
                end
              end
            end
          else
            if (cyy <= 115) then
              if (cyy == 115) then
                local _junk = (((Iwt % 7)) + 7)
              else
                return 
              end
            else
              if (cyy == 116) then
                Esm[3] = (((Esm[44] or 0)) + 0)
              else
                return 
              end
            end
          end
        else
          if (cyy <= 118) then
            if (cyy <= 117) then
              if (cyy == 117) then
                Esm[29] = nil
              else
                return 
              end
            else
              if (cyy == 118) then
                Esm[(k6P + 1)] = Esm[k6P]
              else
                return 
              end
            end
          else
            if (cyy == 119) then
              local _junk = Esm[21]
              Esm[29] = _junk
            else
              return 
            end
          end
        end
      else
        if (cyy <= 123) then
          if (cyy <= 120) then
            if (cyy == 120) then
              local coP = 23765
              local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
              Iwt = (Iwt + 2)
              local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
              Iwt = (Iwt + 2)
              local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
              Iwt = (Iwt + 2)
              local nR6 = Esm[Pka]
              Esm[eJv] = (nR6 - Esm[cIy])
            else
              return 
            end
          else
            if (cyy <= 121) then
              if (cyy == 121) then
                Esm[54] = nil
              else
                return 
              end
            else
              if (cyy <= 122) then
                if (cyy == 122) then
                  local iVL = 39781
                  local eJv = ((((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536)) - 32768)
                  Iwt = (Iwt + 2)
                  Iwt = (Iwt + eJv)
                else
                  return 
                end
              else
                if (cyy == 123) then
                  local YDp = 57010
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  Esm[eJv][Esm[Pka]] = Esm[cIy]
                else
                  return 
                end
              end
            end
          end
        else
          if (cyy <= 127) then
            if (cyy <= 124) then
              if (cyy == 124) then
                local _junk = (((Iwt % 7)) + 5)
              else
                return 
              end
            else
              if (cyy <= 125) then
                if (cyy == 125) then
                  local _junk = Esm[48]
                  Esm[31] = _junk
                else
                  return 
                end
              else
                if (cyy <= 126) then
                  if (cyy == 126) then
                    local _junk = (((Iwt % 7)) + 1)
                  else
                    return 
                  end
                else
                  if (cyy == 127) then
                    local _junk = Esm[13]
                    Esm[24] = _junk
                  else
                    return 
                  end
                end
              end
            end
          else
            if (cyy <= 133) then
              if (cyy <= 128) then
                if (cyy == 128) then
                  local TrE = 4870
                  local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                  Iwt = (Iwt + 2)
                  local F5b = Pwo[(Pka + 1)]
                  local OhL
                  if (F5b and (F5b[1] == 0)) then
                    OhL = LNB[F5b[2]][F5b[3]]
                  else
                    OhL = nLp((Pka + 1), lO5)
                  end
                  Esm[eJv] = OhL
                else
                  return 
                end
              else
                if (cyy <= 130) then
                  if (cyy <= 129) then
                    if (cyy == 129) then
                      local jYg = 64528
                      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
                      Iwt = (Iwt + 2)
                      Esm[eJv] = (Esm[Pka] * Esm[cIy])
                    else
                      return 
                    end
                  else
                    if (cyy == 130) then
                      local jc8 = 56233
                      local _ = (1 + 1)
                    else
                      return 
                    end
                  end
                else
                  if (cyy == 133) then
                    local SfN = 61029
                    local _ = 0
                  else
                    return 
                  end
                end
              end
            else
              if (cyy <= 135) then
                if (cyy == 135) then
                  local flt = 28658
                  local _ = (1 + 1)
                else
                  return 
                end
              else
                if (cyy == 138) then
                  local AHb = 47343
                  local _ = (1 + 1)
                else
                  return 
                end
              end
            end
          end
        end
      end
    end
  end
end
  while true do
    if (Iwt > (ZXn - 8)) then
      return 
    end
    local l8k = buffer["readu8"](OFu, (Iwt + 7))
    Iwt = (Iwt + 1)
    local BaB = (((pLu * ((((l8k - M9P)) % 256)))) % 256)
    if (Ybb[(BaB + 1)] == 27) then
      local MGJ = 30470
      local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
      Iwt = (Iwt + 2)
      local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
      Iwt = (Iwt + 2)
      if (Pka == 0) then
        return yLV(Esm, eJv, (k6P - 1))
      elseif (Pka == 1) then
        return 
      else
        return yLV(Esm, eJv, ((eJv + Pka) - 2))
      end
    else
      if (Ybb[(BaB + 1)] == 57) then
        local sD1 = 38824
        local cIy = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
        Iwt = (Iwt + 2)
        local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
        Iwt = (Iwt + 2)
        local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
        Iwt = (Iwt + 2)
        local _hxl = Esm[eJv]
        local _Eoy
        if (Pka == 0) then
          _Eoy = ((k6P - eJv) - 1)
        else
          _Eoy = (Pka - 1)
        end
        return _hxl(yLV(Esm, (eJv + 1), (eJv + _Eoy)))
      else
        if (Ybb[(BaB + 1)] == 107) then
          local DTa = 24618
          local Pka = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
          Iwt = (Iwt + 2)
          local eJv = (((((buffer["readu8"](OFu, (Iwt + 7)) + (buffer["readu8"](OFu, (Iwt + 8)) * 256)) - Fq9((Iwt - 1)))) % 65536))
          Iwt = (Iwt + 2)
          if (Pka == 0) then
            return yLV(Esm, eJv, (k6P - 1))
          elseif (Pka == 1) then
            return 
          else
            return yLV(Esm, eJv, ((eJv + Pka) - 2))
          end
        else
          local cyy = (Ybb[(BaB + 1)] or 0)
          if (cyy ~= 0) then
            HNI(cyy)
          else
            return 
          end
        end
      end
    end
  end
end
    return REY
  end
  local WxD_d = WxD()
  local REY = wNH(WxD_d[1], WxD_d[2], WxD_d[3], WxD_d[4], WxD_d[5], WxD_d[6], WxD_d[7], WxD_d[8], WxD_d[9], WxD_d[10], WxD_d[11], WxD_d[12], WxD_d[13], WxD_d[14], WxD_d[15], WxD_d[16], WxD_d[17], WxD_d[18], WxD_d[19], WxD_d[20], WxD_d[21], WxD_d[22], WxD_d[23], WxD_d[24], WxD_d[25], WxD_d[26], WxD_d[27], WxD_d[28])
  local ESy = {[false] = REY, [true] = {WxD_d[5][1], {}}}
  return ESy[false](ESy[true][1], ESy[true][2])
end
  local function uJQ(gQL, aat)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local FJX = {}
    local t0d = {0, 0, 0, 0, 0, 0, 0, 0}
    local sxh = 0
    local vDQ = 1
    local lQp, F4h, Bqn, jRU, ZJE, cPF, oIF, NtN
    while true do
      lQp = aat[vDQ]
      vDQ = (vDQ + 1)
      if (lQp == 17) then
        F4h = (aat[vDQ] + (aat[(vDQ + 1)] * 256))
        vDQ = (vDQ + 2)
        sxh = (sxh + 1)
        FJX[sxh] = F4h
      elseif (lQp == 18) then
        FJX[sxh] = nil
        sxh = (sxh - 1)
      elseif (lQp == 19) then
        Bqn = FJX[sxh]
        sxh = (sxh + 1)
        FJX[sxh] = Bqn
      elseif (lQp == 20) then
        Bqn = FJX[sxh]
        FJX[sxh] = FJX[(sxh - 1)]
        FJX[(sxh - 1)] = Bqn
      elseif (lQp == 21) then
        sxh = (sxh - 1)
        FJX[sxh] = (FJX[sxh] + FJX[(sxh + 1)])
      elseif (lQp == 22) then
        sxh = (sxh - 1)
        FJX[sxh] = (FJX[sxh] - FJX[(sxh + 1)])
      elseif (lQp == 23) then
        sxh = (sxh - 1)
        FJX[sxh] = (FJX[sxh] * FJX[(sxh + 1)])
      elseif (lQp == 24) then
        sxh = (sxh - 1)
        FJX[sxh] = (FJX[sxh] % FJX[(sxh + 1)])
      elseif (lQp == 25) then
        sxh = (sxh - 1)
        Bqn = FJX[sxh]
        ZJE = FJX[(sxh + 1)]
        FJX[sxh] = ((bit32 and bit32["bxor"](Bqn, ZJE)) or (((Bqn + ZJE)) % 2))
      elseif (lQp == 26) then
        sxh = (sxh - 1)
        Bqn = FJX[sxh]
        ZJE = FJX[(sxh + 1)]
        FJX[sxh] = ((bit32 and bit32["band"](Bqn, ZJE)) or 0)
      elseif (lQp == 27) then
        sxh = (sxh - 1)
        Bqn = FJX[sxh]
        ZJE = FJX[(sxh + 1)]
        FJX[sxh] = ((bit32 and bit32["bor"](Bqn, ZJE)) or 0)
      elseif (lQp == 28) then
        sxh = (sxh - 1)
        Bqn = FJX[sxh]
        ZJE = FJX[(sxh + 1)]
        FJX[sxh] = (math["floor"]((Bqn * ((2 ^ ZJE)))) % 4294967296)
      elseif (lQp == 29) then
        sxh = (sxh - 1)
        Bqn = FJX[sxh]
        ZJE = FJX[(sxh + 1)]
        FJX[sxh] = math["floor"]((Bqn / ((2 ^ ZJE))))
      elseif (lQp == 30) then
        sxh = (sxh + 1)
        FJX[sxh] = t0d[(aat[vDQ] + 1)]
        vDQ = (vDQ + 1)
      elseif (lQp == 31) then
        t0d[(aat[vDQ] + 1)] = FJX[sxh]
        FJX[sxh] = nil
        sxh = (sxh - 1)
        vDQ = (vDQ + 1)
      elseif (lQp == 32) then
        cPF = aat[vDQ]
        oIF = aat[(vDQ + 1)]
        vDQ = (vDQ + 2)
        if (oIF == 0) then
          sxh = (sxh + 1)
          FJX[sxh] = gQL[(cPF + 1)]()
        elseif (oIF == 1) then
          FJX[sxh] = gQL[(cPF + 1)](FJX[sxh])
        else
          FJX[(sxh - 1)] = gQL[(cPF + 1)](FJX[(sxh - 1)], FJX[sxh])
          FJX[sxh] = nil
          sxh = (sxh - 1)
        end
      elseif (lQp == 33) then
        NtN = ((aat[vDQ] + (aat[(vDQ + 1)] * 256)) - 32768)
        vDQ = ((vDQ + 2) + NtN)
      elseif (lQp == 34) then
        NtN = ((aat[vDQ] + (aat[(vDQ + 1)] * 256)) - 32768)
        vDQ = (vDQ + 2)
        if (FJX[sxh] == 0) then
          vDQ = (vDQ + NtN)
        end
        FJX[sxh] = nil
        sxh = (sxh - 1)
      elseif (lQp == 35) then
        NtN = ((aat[vDQ] + (aat[(vDQ + 1)] * 256)) - 32768)
        vDQ = (vDQ + 2)
        if (FJX[sxh] ~= 0) then
          vDQ = (vDQ + NtN)
        end
        FJX[sxh] = nil
        sxh = (sxh - 1)
      elseif (lQp == 37) then
        return FJX[sxh]
      else
        sxh = 0
      end
    end
  end
  coroutine["wrap"](function()
  local function qJb()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    return 
  end
  local eef = "\255\177\222\253\023\004f\189\030`\206k\214p'/\142qO\005&AWk\158\004"
  local aat = {}
  for jRU = 1, (#eef) do
    local ZJE = string["byte"](eef, jRU)
    aat[jRU] = (((ZJE - ((((((((jRU - 1)) * 234) + 36334) + ((((jRU - 1)) * ((jRU - 1))) * 7))) % 256)))) % 256)
  end
  local gQL = {function(Bqn)
  if (Bqn == nil) then
    qJb()
    return 
  end
  local s4x = Bqn(QaZDq7)
  if (s4x == nil) then
    qJb()
    return 
  end
  GxT[1] = s4x
  LMh = true
end}
  gQL[2] = djl
  uJQ(gQL, aat)
  gQL = nil
  aat = nil
  eef = nil
end)()
  djl = nil
  local function k3y()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local HYo = (GxT and GxT[1])
    if GxT then
      GxT[1] = nil
    end
    if (type(HYo) ~= "table") then
      HYo = {function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end, function()
  return 0
end}
    end
    local PDc = "B2O1?=M!7H<PIh;j@Y6LtFaAi}.r9y&{m:kUCG8zJ)NRdWSVwu5>Qv+eqbnZKDc0$*(4_3Es#lg,pX|%o/xfT"
    local N6U = {}
    for hts = 1, (#PDc) do
      N6U[string["byte"](PDc, hts)] = (hts - 1)
    end
    local pEU = function(BOE)
  local L1k = (#BOE)
  local OnE = buffer["create"]((math["floor"](((L1k * 4) / 5)) + 8))
  local Mdz = 0
  local hts = 1
  while (hts <= L1k) do
    local ecB = ((L1k - hts) + 1)
    if (ecB > 5) then
      ecB = 5
    end
    if (ecB < 2) then
      break
    end
    local z0D = 0
    for jVK = 0, (ecB - 1) do
      z0D = ((z0D * 85) + N6U[string["byte"](BOE, (hts + jVK))])
    end
    for jVK = ecB, 4 do
      z0D = ((z0D * 85) + 84)
    end
    local pRy = (ecB - 1)
    if (pRy >= 1) then
      buffer["writeu8"](OnE, Mdz, (math["floor"]((z0D / 16777216)) % 256))
      Mdz = (Mdz + 1)
    end
    if (pRy >= 2) then
      buffer["writeu8"](OnE, Mdz, (math["floor"]((z0D / 65536)) % 256))
      Mdz = (Mdz + 1)
    end
    if (pRy >= 3) then
      buffer["writeu8"](OnE, Mdz, (math["floor"]((z0D / 256)) % 256))
      Mdz = (Mdz + 1)
    end
    if (pRy >= 4) then
      buffer["writeu8"](OnE, Mdz, (z0D % 256))
      Mdz = (Mdz + 1)
    end
    hts = (hts + 5)
  end
  return buffer["readstring"](OnE, 0, Mdz)
end
    local VE80 = {}
    VE80[1] = qlv(29, qlv(29, qlv(232, 93)))
    local peD = qlv(181, qlv(123, 40510))
    VE80[2] = qlv(155, qlv(155, qlv(68, 252)))
    local wi4 = qlv(194, qlv(194, 1195))
    VE80[3] = qlv(200, qlv(17, 180))
    VE80[4] = qlv(21, qlv(21, qlv(36, 118)))
    VE80[5] = qlv(122, 129)
    local g4C = qlv(240, 30077)
    VE80[6] = qlv(158, qlv(158, 141))
    VE80[7] = qlv(84, 167)
    VE80[8] = qlv(26, qlv(26, 240))
    local jQY = qlv(97, 22778)
    VE80[9] = qlv(194, qlv(194, 132))
    local JTY = qlv(66, qlv(57, 8413))
    VE80[10] = qlv(248, qlv(248, qlv(45, 153)))
    local CkX = qlv(148, qlv(148, 13180))
    VE80[11] = qlv(82, qlv(82, qlv(252, 99)))
    VE80[12] = qlv(30, qlv(30, qlv(66, 17)))
    local Txs = qlv(220, qlv(220, qlv(119, 27937)))
    VE80[13] = qlv(151, qlv(151, 229))
    VE80[14] = qlv(213, qlv(186, 195))
    local GoP0 = (#VE80)
    setmetatable(VE80, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local kn10 = {}
    kn10[1] = qlv(8, qlv(8, 93))
    kn10[2] = qlv(214, 212)
    kn10[3] = qlv(81, 230)
    kn10[4] = qlv(36, qlv(36, 221))
    kn10[5] = qlv(168, qlv(168, qlv(101, 147)))
    kn10[6] = qlv(118, 168)
    kn10[7] = qlv(174, qlv(174, qlv(131, 239)))
    local YOb = qlv(19, qlv(199, 34951))
    kn10[8] = qlv(92, qlv(217, 2))
    kn10[9] = qlv(255, 73)
    kn10[10] = qlv(207, qlv(136, 192))
    local ilb0 = (#kn10)
    setmetatable(kn10, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local VE81 = {}
    VE81[1] = qlv(205, qlv(205, qlv(234, 244)))
    local eNn = qlv(105, qlv(105, qlv(143, 41912)))
    VE81[2] = qlv(45, qlv(45, 130))
    VE81[3] = qlv(80, qlv(80, 76))
    local PuC = qlv(25, 39460)
    VE81[4] = qlv(96, qlv(96, 84))
    VE81[5] = qlv(214, 190)
    VE81[6] = qlv(98, 45)
    local GoP1 = (#VE81)
    setmetatable(VE81, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local kn11 = {}
    kn11[1] = qlv(246, qlv(79, 72))
    local A78 = qlv(82, qlv(82, qlv(118, 31082)))
    kn11[2] = qlv(254, 74)
    kn11[3] = qlv(14, 185)
    kn11[4] = qlv(159, qlv(159, 132))
    kn11[5] = qlv(92, qlv(92, qlv(4, 197)))
    local L1I = qlv(232, qlv(232, 53584))
    kn11[6] = qlv(119, qlv(119, qlv(187, 73)))
    local njX = qlv(119, qlv(119, 1583))
    kn11[7] = qlv(95, qlv(174, 171))
    local dx1 = qlv(212, 50954)
    kn11[8] = qlv(35, 127)
    local OWh = qlv(185, qlv(185, 37547))
    kn11[9] = qlv(166, qlv(166, qlv(168, 237)))
    local ilb1 = (#kn11)
    setmetatable(kn11, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local VE82 = {}
    VE82[1] = qlv(175, qlv(175, 192))
    VE82[2] = qlv(235, qlv(235, qlv(126, 152)))
    VE82[3] = qlv(105, qlv(105, 179))
    VE82[4] = qlv(113, qlv(113, 168))
    local yL9 = qlv(38, qlv(38, qlv(160, 35312)))
    VE82[5] = qlv(227, qlv(98, 25))
    VE82[6] = qlv(95, 132)
    local GoP2 = (#VE82)
    setmetatable(VE82, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local kn12 = {}
    kn12[1] = qlv(106, 240)
    kn12[2] = qlv(179, 42)
    local Tje = qlv(223, qlv(223, qlv(150, 14526)))
    kn12[3] = qlv(133, qlv(14, 107))
    kn12[4] = qlv(248, qlv(248, 27))
    local wYV = qlv(179, qlv(179, qlv(128, 29121)))
    kn12[5] = qlv(179, 255)
    local Vk5 = qlv(227, qlv(149, 3811))
    kn12[6] = qlv(229, 104)
    local yxc = qlv(118, qlv(243, 39563))
    kn12[7] = qlv(188, 96)
    local KEN = qlv(113, qlv(201, 22320))
    kn12[8] = qlv(47, qlv(152, 241))
    kn12[9] = qlv(161, qlv(150, 51))
    local ilb2 = (#kn12)
    setmetatable(kn12, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local s9A = {}
    s9A[1] = {}
    s9A[1][1] = "~\019\238\020r\135I\181\0029(\002\017\131_\193\234\n\237RW\006k/\168\012\182\141\006m"
    s9A[1][12] = 1
    s9A[2] = {}
    s9A[2][6] = "\183\218\000\174d\135\182\127d4T1"
    s9A[2][10] = 0
    s9A[2][11] = "\183\249 \149D%\214\129d\243T\019"
    s9A[3] = {}
    s9A[3][4] = "G\209\253,\018\1599\191\142E\217K\185\218"
    s9A[3][6] = "GN\253+\018\030\184\200\015\190Yg9\242\246\226I\134\233\152?a5h\\\"T\006t\012\\\182"
    local FzQ = {}
    FzQ[1] = pEU("yD>|;ZaxQ")
    FzQ[2] = pEU("h<;5k@!m/)brmR")
    FzQ[3] = "\227"
    FzQ[4] = "E"
    FzQ[5] = pEU("@N_e&vQmB")
    FzQ[6] = "5"
    FzQ[7] = pEU("@Nm<@qdvq")
    FzQ[8] = pEU("2hiGt>14")
    FzQ[9] = pEU("q=WmX6gq")
    FzQ[10] = pEU("#iGpr}K")
    FzQ[11] = pEU("o<51B")
    FzQ[12] = pEU("U2/2:&W")
    FzQ[13] = pEU("njedr")
    FzQ[14] = pEU(":!j0P.b")
    FzQ[15] = pEU("lKNS8")
    FzQ[16] = pEU("X*nN0t,")
    FzQ[17] = pEU("c=YE2")
    FzQ[18] = pEU("+nNBRvb")
    FzQ[19] = pEU("oPQAnl|")
    FzQ[20] = pEU("D<}v;K7")
    FzQ[21] = pEU("VpubXS|")
    FzQ[22] = pEU("WGJB$oy")
    FzQ[23] = pEU("7LII0W/")
    FzQ[24] = pEU("9YoI%(Y")
    FzQ[25] = pEU("6ds:mvb")
    FzQ[26] = pEU("XV9ypEfc")
    FzQ[27] = pEU("b8ZZ5/KQ")
    FzQ[28] = pEU("mMY_gGYp=")
    FzQ[29] = pEU("ZoAKU+E|}")
    FzQ[30] = pEU(":1G2S82g{")
    FzQ[31] = "8\172\021"
    FzQ[32] = pEU("wu4w5vO")
    FzQ[33] = "\"o"
    FzQ[34] = pEU("Va=0g$jT")
    FzQ[35] = pEU("m!hx?.9$")
    FzQ[36] = pEU("eSC>5SUq")
    FzQ[37] = pEU("B>*wh;mDB")
    FzQ[38] = pEU("U>s*V")
    FzQ[39] = "}"
    FzQ[40] = pEU("!SDw*,?*r")
    FzQ[41] = pEU("LN&bw")
    FzQ[42] = "\184"
    FzQ[43] = "\188\164\137"
    FzQ[44] = pEU("D.=z?mP")
    FzQ[45] = "\155\131\226"
    FzQ[46] = pEU("z)G|?<i")
    FzQ[47] = pEU("sYfFJW%yS")
    FzQ[48] = "\021"
    FzQ[49] = pEU("3FG=wATA>")
    FzQ[50] = "\t"
    FzQ[51] = pEU("qRfaO:$a:")
    FzQ[52] = pEU(";.s@t#BP5")
    FzQ[53] = pEU("GS8(d+!Th")
    FzQ[54] = pEU("D(?jo")
    FzQ[55] = pEU("e=6dq")
    FzQ[56] = "\203\150"
    FzQ[57] = pEU(";bUgj3;Fe0")
    FzQ[58] = pEU("jiEo4U!WG")
    FzQ[59] = pEU("$LhGQyFYf")
    local Onl = function(cF1, sAK)
  local Foc = ((((((cF1 * 2654435) + (sAK * 40503)) + (506578 * 7919)) + 17)) % 16777216)
  Foc = ((((Foc * 2654435) + 97)) % 16777216)
  Foc = (((Foc + math["floor"]((Foc / 8192)))) % 16777216)
  return Foc
end
    for rBL = 1, 3 do
      setmetatable(s9A[rBL], {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    end
    setmetatable(s9A, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local D58 = {}
    do
      local bqT = pEU("i+?X/nsrwBPk_:MSFKih/7QH6:yV$A_@we{tGc9C+x62z!W4XSN:2fvpX:VbyJVAD$rz.#@wR0E>UU+XMtOMO8EZ@2l&3}I}Q}LLKPtVLIZDmUVS.OyxM7,Gkee853;;NSFcxW3qFXle7E:nKWA41E2mq%B{!JhX(F_*@Yl6>2vy$(IP=t!yJ<kHL,%{TV.p1Jrc={nJtc_tnuh9?S2!;5KU|x8elq#}lAOI1ObSQKE<<Y>%dTy/6%)Z@1m=i<:(uSqILhPVL+rIUi;A#w>)U7,:pp$o_9j0rRcKGIQjA_lo5<KDKO{gG*GFq6Is0J<Xi.o/.nsrw2Pk_:!Sw|iI7ILBW:qgli_@bn{tJ%80+xr!8!WngdROPxxpXj)ey4*AD$B&Hj@wRKE>UvK|1f4Cfu$W4Ul&:2!}|ls@K;l/QIZDm}VSc.Ex=T3Uk+{>z3_5bwULDw=qpVIb<Hu>FRb@S(|sdRg&*JY8*is_xYl6w?QG|Kv?/:6Iz_@16gr4d#.p1JrD0?kChTHO1wsBgd2!Aq+UTd=tE8*AcAOI74Zht<N<HTN,d/pS2;w;Zvmm;oM(pxshL64}svbD.iMtTO9R2DG<,QJ+z9EmWScKG!tjA_l+5<KZ")
      local RbI = 1
      local function akO()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        local PUt = (((string["byte"](bqT, RbI) - HYo[12](RbI, 91, 44))) % 256)
        RbI = (RbI + 1)
        return PUt
      end
      local function VXN()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        while (RbI <= (#bqT)) do
          local PUt = akO()
          if (PUt == 0) then
            local mY5, d7p, k0L, mDu = akO(), akO(), akO(), akO()
            D58[((#D58) + 1)] = {0, (mY5 + (d7p * 256)), (k0L + (mDu * 256))}
          else
            local k0L = (akO() + (akO() * 256))
            local mDu = {1}
            for E3X = 1, k0L do
              local mY5, d7p = akO(), akO()
              local OLi, G7b = akO(), akO()
              local fCJ, jnJ = akO(), akO()
              local n09, F6T = akO(), akO()
              local KHz, hLP = akO(), akO()
              mDu[(E3X + 1)] = {(mY5 + (d7p * 256)), (((OLi + (G7b * 256))) + (((fCJ + (jnJ * 256))) * 65536)), (n09 + (F6T * 256)), (KHz + (hLP * 256))}
            end
            D58[((#D58) + 1)] = mDu
          end
        end
      end
      local QA7 = pcall(VXN)
      if (not QA7) then
        D58 = {}
      end
    end
    setmetatable(D58, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local function DNF(jIu, VKj, JE6)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local cWp = buffer["create"]((#jIu))
      for rBL = 1, (#jIu) do
        local u3m = (rBL - 1)
        local bpL = string["byte"](jIu, rBL)
        local eo9
        if (VKj == 1) then
          eo9 = qlv(((((((math["floor"](((bpL) / 16)) + (((((bpL) * 16)) % 256)))) - ((((kn10[((u3m % ilb0) + 1)] + (((((u3m * 103017) + 596086) + HYo[11](JE6))) % 256)))) % 256))) % 256)), qlv(VE80[((u3m % GoP0) + 1)], (((((u3m * 307953) + 804784) + HYo[10](JE6))) % 256)))
        elseif (VKj == 2) then
          eo9 = qlv(((((((math["floor"](((bpL) / 32)) + (((((bpL) * 8)) % 256)))) - ((((kn11[((u3m % ilb1) + 1)] + (((((u3m * 474329) + 527643) + HYo[11](JE6))) % 256)))) % 256))) % 256)), qlv(VE81[((u3m % GoP1) + 1)], (((((u3m * 255425) + 716446) + HYo[10](JE6))) % 256)))
        elseif (VKj == 3) then
          eo9 = qlv(((((((math["floor"](((bpL) / 128)) + (((((bpL) * 2)) % 256)))) - ((((kn12[((u3m % ilb2) + 1)] + (((((u3m * 260564) + 403413) + HYo[11](JE6))) % 256)))) % 256))) % 256)), qlv(VE82[((u3m % GoP2) + 1)], (((((u3m * 360695) + 527943) + HYo[10](JE6))) % 256)))
        end
        buffer["writeu8"](cWp, u3m, eo9)
      end
      return buffer["readstring"](cWp, 0, (#jIu))
    end
    local xCl
    xCl = function(sAK, cF1)
  local wjj = D58[sAK]
  if (not wjj) then
    return nil
  end
  if (wjj[1] == 0) then
    return s9A[wjj[2]][wjj[3]]
  end
  local Foc = Onl(cF1, sAK)
  local Aie = {}
  for r94 = 2, (#wjj) do
    local hHG = wjj[r94]
    if (hHG[1] == cF1) then
      for DRa = 0, (hHG[3] - 1) do
        local ukb = ((hHG[2] + DRa) + 1)
        Aie[((#Aie) + 1)] = DNF(FzQ[ukb], ((((hHG[4] + DRa)) % 3) + 1), Foc)
      end
    end
  end
  return table["concat"](Aie)
end
    local vFF = {}
    vFF[1] = qlv(17, qlv(207, 221))
    local elY = qlv(21, qlv(21, 61848))
    vFF[2] = qlv(93, qlv(93, 47))
    vFF[3] = qlv(136, qlv(136, qlv(74, 104)))
    local rUP = qlv(188, qlv(188, qlv(109, 33519)))
    vFF[4] = qlv(100, 50)
    vFF[5] = qlv(125, qlv(125, qlv(50, 202)))
    vFF[6] = qlv(30, qlv(30, 37))
    local cwV = qlv(183, 48696)
    vFF[7] = qlv(192, qlv(34, 234))
    vFF[8] = qlv(186, qlv(186, 22))
    vFF[9] = qlv(138, qlv(138, qlv(59, 194)))
    vFF[10] = qlv(189, qlv(226, 235))
    vFF[11] = qlv(66, qlv(66, qlv(178, 151)))
    local ocf = qlv(14, 9324)
    vFF[12] = qlv(67, qlv(67, 34))
    local eUw = (#vFF)
    setmetatable(vFF, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local VB9 = {}
    VB9[1] = qlv(187, qlv(143, 230))
    local OMu = qlv(243, qlv(149, 23976))
    VB9[2] = qlv(225, qlv(67, 116))
    VB9[3] = qlv(128, qlv(194, 254))
    VB9[4] = qlv(222, qlv(222, 233))
    local XcU = qlv(176, qlv(176, qlv(237, 10935)))
    VB9[5] = qlv(93, qlv(230, 232))
    local ovG = qlv(11, 57460)
    VB9[6] = qlv(186, qlv(116, 159))
    VB9[7] = qlv(233, qlv(233, 134))
    local Z3Q = qlv(6, 37853)
    VB9[8] = qlv(39, 151)
    VB9[9] = qlv(39, 210)
    local xxF = qlv(228, qlv(228, qlv(146, 7143)))
    VB9[10] = qlv(39, 216)
    VB9[11] = qlv(110, qlv(110, 107))
    local aOS = qlv(201, qlv(123, 3871))
    VB9[12] = qlv(244, qlv(244, 167))
    local eqB = qlv(37, qlv(37, qlv(110, 40017)))
    VB9[13] = qlv(179, 73)
    VB9[14] = qlv(44, qlv(44, 157))
    local aBs = (#VB9)
    setmetatable(VB9, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local UXB = {}
    UXB[1] = 0
    UXB[2] = 8
    UXB[3] = 16
    UXB[4] = 24
    UXB[5] = 32
    UXB[6] = 40
    UXB[7] = 48
    UXB[8] = 56
    UXB[9] = 64
    UXB[10] = 72
    UXB[11] = 80
    UXB[12] = 88
    UXB[13] = 96
    UXB[14] = 104
    UXB[15] = 112
    UXB[16] = 120
    UXB[17] = 128
    UXB[18] = 136
    UXB[19] = 144
    UXB[20] = 152
    UXB[21] = 160
    UXB[22] = 168
    UXB[23] = 176
    UXB[24] = 184
    UXB[25] = 192
    UXB[26] = 200
    UXB[27] = 208
    UXB[28] = 216
    UXB[29] = 224
    UXB[30] = 232
    UXB[31] = 240
    UXB[32] = 248
    UXB[33] = 1
    UXB[34] = 9
    UXB[35] = 17
    UXB[36] = 25
    UXB[37] = 33
    UXB[38] = 41
    UXB[39] = 49
    UXB[40] = 57
    UXB[41] = 65
    UXB[42] = 73
    UXB[43] = 81
    UXB[44] = 89
    UXB[45] = 97
    UXB[46] = 105
    UXB[47] = 113
    UXB[48] = 121
    UXB[49] = 129
    UXB[50] = 137
    UXB[51] = 145
    UXB[52] = 153
    UXB[53] = 161
    UXB[54] = 169
    UXB[55] = 177
    UXB[56] = 185
    UXB[57] = 193
    UXB[58] = 201
    UXB[59] = 209
    UXB[60] = 217
    UXB[61] = 225
    UXB[62] = 233
    UXB[63] = 241
    UXB[64] = 249
    UXB[65] = 2
    UXB[66] = 10
    UXB[67] = 18
    UXB[68] = 26
    UXB[69] = 34
    UXB[70] = 42
    UXB[71] = 50
    UXB[72] = 58
    UXB[73] = 66
    UXB[74] = 74
    UXB[75] = 82
    UXB[76] = 90
    UXB[77] = 98
    UXB[78] = 106
    UXB[79] = 114
    UXB[80] = 122
    UXB[81] = 130
    UXB[82] = 138
    UXB[83] = 146
    UXB[84] = 154
    UXB[85] = 162
    UXB[86] = 170
    UXB[87] = 178
    UXB[88] = 186
    UXB[89] = 194
    UXB[90] = 202
    UXB[91] = 210
    UXB[92] = 218
    UXB[93] = 226
    UXB[94] = 234
    UXB[95] = 242
    UXB[96] = 250
    UXB[97] = 3
    UXB[98] = 11
    UXB[99] = 19
    UXB[100] = 27
    UXB[101] = 35
    UXB[102] = 43
    UXB[103] = 51
    UXB[104] = 59
    UXB[105] = 67
    UXB[106] = 75
    UXB[107] = 83
    UXB[108] = 91
    UXB[109] = 99
    UXB[110] = 107
    UXB[111] = 115
    UXB[112] = 123
    UXB[113] = 131
    UXB[114] = 139
    UXB[115] = 147
    UXB[116] = 155
    UXB[117] = 163
    UXB[118] = 171
    UXB[119] = 179
    UXB[120] = 187
    UXB[121] = 195
    UXB[122] = 203
    UXB[123] = 211
    UXB[124] = 219
    UXB[125] = 227
    UXB[126] = 235
    UXB[127] = 243
    UXB[128] = 251
    UXB[129] = 4
    UXB[130] = 12
    UXB[131] = 20
    UXB[132] = 28
    UXB[133] = 36
    UXB[134] = 44
    UXB[135] = 52
    UXB[136] = 60
    UXB[137] = 68
    UXB[138] = 76
    UXB[139] = 84
    UXB[140] = 92
    UXB[141] = 100
    UXB[142] = 108
    UXB[143] = 116
    UXB[144] = 124
    UXB[145] = 132
    UXB[146] = 140
    UXB[147] = 148
    UXB[148] = 156
    UXB[149] = 164
    UXB[150] = 172
    UXB[151] = 180
    UXB[152] = 188
    UXB[153] = 196
    UXB[154] = 204
    UXB[155] = 212
    UXB[156] = 220
    UXB[157] = 228
    UXB[158] = 236
    UXB[159] = 244
    UXB[160] = 252
    UXB[161] = 5
    UXB[162] = 13
    UXB[163] = 21
    UXB[164] = 29
    UXB[165] = 37
    UXB[166] = 45
    UXB[167] = 53
    UXB[168] = 61
    UXB[169] = 69
    UXB[170] = 77
    UXB[171] = 85
    UXB[172] = 93
    UXB[173] = 101
    UXB[174] = 109
    UXB[175] = 117
    UXB[176] = 125
    UXB[177] = 133
    UXB[178] = 141
    UXB[179] = 149
    UXB[180] = 157
    UXB[181] = 165
    UXB[182] = 173
    UXB[183] = 181
    UXB[184] = 189
    UXB[185] = 197
    UXB[186] = 205
    UXB[187] = 213
    UXB[188] = 221
    UXB[189] = 229
    UXB[190] = 237
    UXB[191] = 245
    UXB[192] = 253
    UXB[193] = 6
    UXB[194] = 14
    UXB[195] = 22
    UXB[196] = 30
    UXB[197] = 38
    UXB[198] = 46
    UXB[199] = 54
    UXB[200] = 62
    UXB[201] = 70
    UXB[202] = 78
    UXB[203] = 86
    UXB[204] = 94
    UXB[205] = 102
    UXB[206] = 110
    UXB[207] = 118
    UXB[208] = 126
    UXB[209] = 134
    UXB[210] = 142
    UXB[211] = 150
    UXB[212] = 158
    UXB[213] = 166
    UXB[214] = 174
    UXB[215] = 182
    UXB[216] = 190
    UXB[217] = 198
    UXB[218] = 206
    UXB[219] = 214
    UXB[220] = 222
    UXB[221] = 230
    UXB[222] = 238
    UXB[223] = 246
    UXB[224] = 254
    UXB[225] = 7
    UXB[226] = 15
    UXB[227] = 23
    UXB[228] = 31
    UXB[229] = 39
    UXB[230] = 47
    UXB[231] = 55
    UXB[232] = 63
    UXB[233] = 71
    UXB[234] = 79
    UXB[235] = 87
    UXB[236] = 95
    UXB[237] = 103
    UXB[238] = 111
    UXB[239] = 119
    UXB[240] = 127
    UXB[241] = 135
    UXB[242] = 143
    UXB[243] = 151
    UXB[244] = 159
    UXB[245] = 167
    UXB[246] = 175
    UXB[247] = 183
    UXB[248] = 191
    UXB[249] = 199
    UXB[250] = 207
    UXB[251] = 215
    UXB[252] = 223
    UXB[253] = 231
    UXB[254] = 239
    UXB[255] = 247
    UXB[256] = 255
    local iMa = {}
    local ivM = 812644
    local oGA = pEU("b{fw}0joAIbta7Eml=5OH+{F%qx|NI1Y:4+u!o8R}S!qb2k}3lJeZmVq*,V,_XXTXB}X>O#yh@CDYGSb}iw|Qda/;JJL!vdkt,p*}k+ir7DPVO8zP)}_J8tPMo?fB8fM8y&/e&0gU,|(JMD}mHn9(r@@W*(7N0e7!U7Shhqrii!(grB0}9*Jp|f%0RR=J89dXiaFC@a9#r7XfK2o=*WbOof0b}dzovl=)VXE1AmO9=hZq5*t&BmAQ.Ard(Ve_2<K9hske.JPUch8H&#_yrL;gEKT2pYNO{R/k22X#_Rnr>3(}s.r6i2@8AXZFSy,46f>;qQ*8S/}*;6}:6)gi?T{SqE>#mZWt)PbCc#7T3&}b8lrl%jQwlAz0snHlhbT1C.RUXFX9dpDPrTCflD&GE|#?WtAl,5;J,Vgk@3,|i+6n{@Nw(i?3D:)>:s!5!3+S9d{O|7e|5l3J=Hq0/G3Z8}YoDZM95Tt9?=Ld}S>jI/+BRm({q<=FZT})#/#Pd/UOwmBVrer0ips;&3<1u/NI+u@HdOgZUxbHCnDqpM0;d!m<wl,!).+h>PPdwSUbm+6U*4LM*I3+Zx<>FJuw}428(9MH.ex!B5l?Fpl4n3W:,G1Dj|+?T*!j4p=fXkyG@d9lEo${Ls?1Zl@/89.>LYAMFqs1xMK.YQ=pVCnv6hd}R0mSwmZ(+Z,>NjZU$X.|qMwoK@IZv=&b>?=&lztde,B?6Ob:h5:LiE@q5sVX@Njg(VZ+VUgOIp@Gm/!aNyq%>.bb/!krYlFm8*Bh@G!IF:,v!bNWIY%.IMIp?UKW=,leG|SC{.NaRZRoBYHLz.GvD5tguV_b(SU)}7;DRlr?KFyUi<E3@+FhJZdj4{gZ3_!95D4JDZsBkBiU=yw?UIUvkE{JO(HkX/=0M{DdC.HnsLfDK:RtT+d_gJ(l@;YDCPvfU3pU{8d_:HN2;SWe(gr?MuBkneBExeR!_|}D8JNT>usymAZ_F7Q9A8r_d0YmBd?7r${=S>9sAY&><moPBIv+@Mr=etwvbEldP98NUX6LhRA*!ng=kuSNnV:8RUJ%r7jL#gj#tZt,}<w65U?+P%8@j0(&vLY@<aw.XNuwUjlg2&0w1E=fDeUP_;E+oBcG,hK;&M}VmelDi|3d9l4Lts4l:}dnijKG||3#T+g$g3FlYKiCs5dxc=Cc&IXs;k<_B(P9,,G/Q)!*6(nH+mysVu!Q0;RWd9H:o%dq%NUoa(Va*uLJ_UItD*(_hKkcHUFBX<W$")
    iMa[1] = {["fMH"] = (function()
  local PzA = {}
  PzA[1] = qlv(3, qlv(3, qlv(9, 9194652)))
  PzA[2] = qlv(180, qlv(194, 7683654))
  PzA[3] = qlv(145, 6172506)
  PzA[4] = qlv(196, qlv(196, 4702119))
  PzA[5] = qlv(153, qlv(153, 3191096))
  PzA[6] = qlv(146, qlv(243, 1720695))
  return PzA
end)(), ["i6K"] = qlv(92, 111), ["OCh"] = {}, ["pXP"] = {}, ["fAh"] = qlv(31, qlv(31, 11242306)), ["yVo"] = qlv(112, qlv(112, qlv(131, 16670958))), ["Mmt"] = qlv(39, 1404785), ["TMW"] = true, ["m0D"] = qlv(107, qlv(107, qlv(69, 15160011))), ["sQC"] = qlv(34, 12753564), ["MiH"] = qlv(237, qlv(205, 59000))}
    iMa[2] = {["sQC"] = qlv(211, qlv(211, qlv(68, 12753440))), ["tlT"] = qlv(174, qlv(174, 10829)), ["Ise"] = qlv(112, qlv(112, qlv(12, 251))), ["fAh"] = qlv(219, 11242325), ["m0D"] = qlv(97, qlv(97, 15159951)), ["QBC"] = qlv(207, qlv(207, qlv(11, 62367))), ["yVo"] = qlv(170, qlv(170, qlv(50, 16670833))), ["fMH"] = (function()
  local Om3 = {}
  return Om3
end)(), ["Mmt"] = qlv(218, qlv(218, qlv(205, 1404676))), ["znN"] = {244, 231}, ["GpY"] = true, ["eD6"] = {94}}
    iMa[3] = {["sQC"] = qlv(196, 12753468), ["m0D"] = qlv(72, 15160004), ["Ukh"] = qlv(24, qlv(24, 70)), ["R57"] = true, ["fAh"] = qlv(87, qlv(34, 11242372)), ["vND"] = {7}, ["rL9"] = qlv(176, qlv(187, 39973)), ["Mmt"] = qlv(28, qlv(28, 1404422)), ["fMH"] = (function()
  local Jef = {}
  return Jef
end)(), ["yVo"] = qlv(91, qlv(133, 16670846)), ["yX5"] = {183, 143}}
    iMa[4] = {["hhu"] = qlv(100, 5020), ["tIh"] = qlv(96, 206), ["owt"] = qlv(102, qlv(102, qlv(48, 62782))), ["fMH"] = (function()
  local V2P = {}
  return V2P
end)(), ["Vlw"] = {252, 92}, ["fAh"] = qlv(118, 11242292), ["qQM"] = {235, 104}, ["sQC"] = qlv(188, qlv(188, 12753630)), ["yVo"] = qlv(132, qlv(236, 16670776)), ["ati"] = qlv(50, 213), ["Mmt"] = qlv(76, qlv(76, 1404660)), ["m0D"] = qlv(99, qlv(228, 15159818))}
    iMa[5] = {["m0D"] = qlv(55, qlv(55, 15159946)), ["bkp"] = {10, 75, 214}, ["mQ0"] = true, ["Vz9"] = qlv(101, qlv(101, 20165)), ["sQC"] = qlv(32, qlv(239, 12753483)), ["fAh"] = qlv(98, qlv(181, 11242328)), ["Mmt"] = qlv(188, 1404334), ["frY"] = {31, 217, 171}, ["fMH"] = (function()
  local POI = {}
  return POI
end)(), ["m2B"] = true, ["yVo"] = qlv(90, qlv(90, qlv(55, 16670811)))}
    iMa[6] = {["JzF"] = qlv(105, qlv(88, 189)), ["fAh"] = qlv(219, qlv(219, qlv(154, 11242306))), ["m0D"] = qlv(189, 15159862), ["fMH"] = (function()
  local i5O = {}
  return i5O
end)(), ["VQr"] = {236, 93}, ["sQC"] = qlv(13, 12753511), ["yVo"] = qlv(237, qlv(237, 16670921)), ["zhJ"] = {}, ["Mmt"] = qlv(150, 1404194), ["auT"] = true, ["hU2"] = true}
    iMa[7] = {["fAh"] = qlv(126, 11242331), ["Z2d"] = false, ["rTp"] = qlv(95, 45215), ["yVo"] = qlv(105, qlv(105, qlv(140, 16670971))), ["m0D"] = qlv(49, qlv(49, 15159944)), ["sQC"] = qlv(234, 12753594), ["fMH"] = (function()
  local lCP = {}
  return lCP
end)(), ["Mmt"] = qlv(24, qlv(91, 1403912))}
    setmetatable(iMa, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local TdO = "\000\000\000O\000t(2\000\000\000\000\000\"\006\000[\000\r\000\000@C\000\000\015Sq\t\000dh\000\000\000\000\000s`\023\022\012\000\027c\000\000\000\000\000\029F;1\000 \000uv\0008K\019\000\000\000\000\000:\000a\000\031,\000\014\000\000\005\000\000\020\000R]5\000)\000\000\021\000\018\000\000Q\000\017\000G\000\000\003\000x\008\000\000*\000D\000\000\000f\000-\002\000\000\000=\000\000\016\000jkV\000\000\000\030\000\000\000g\000\004\007\000\000\000\000$\000\0006\000\000\025nU\000\000ib\000\000\000Y\000\000p\000\000.\000\000\000\\\000\000\000L\000\024A\000\000\000T7\000\000\000\0004\000\000<\000\026N\011?\000\000\000\000\000w\000y\000\000&\001Z\000\000\000\000\000\nJI\028'/l3E+\000\000\0000\000e\000\000oM_^\000\000\000X!mBP%H9\000\000r\000\000\000>#W"
    return {HYo, s9A, D58, xCl, iMa, vFF, eUw, VB9, aBs, oGA, ivM, TdO, UXB, 53, 949, 1002, 930, 221, 32, 8, 436177, 200222, 352452, 349511, 3, 0, 2, 7}
  end
  if LMh then
    local k3y_d = k3y()
    local Wh3 = tQ8(k3y_d[1], k3y_d[2], k3y_d[3], k3y_d[4], k3y_d[5], k3y_d[6], k3y_d[7], k3y_d[8], k3y_d[9], k3y_d[10], k3y_d[11], k3y_d[12], k3y_d[13], k3y_d[14], k3y_d[15], k3y_d[16], k3y_d[17], k3y_d[18], k3y_d[19], k3y_d[20], k3y_d[21], k3y_d[22], k3y_d[23], k3y_d[24], k3y_d[25], k3y_d[26], k3y_d[27], k3y_d[28])
    local zz5 = coroutine["wrap"](function()
  return Wh3(k3y_d[5][1], {})
end)
    return zz5()
  end
end)()