---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
local function __DEXUTILITYED50()
  ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
  local _type, _typeof, _pcall, _warn = type, typeof, pcall, warn
  local function fail()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    _warn("[DEXUTILITYCP54] Environment Check Failed")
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
local function DEXUTILITYWD65()
  ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
  local _type, _typeof, _pcall = type, typeof, pcall
  local function _check(_fn)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _ok, _result = _pcall(_fn)
    return (_ok and (_result == true))
  end
  local _mark = "8DtM8x18sblGbt1zs7XqnzrzY4uApJfFds5UoeTFre7w3nFGKWg4HR39iEzOSQUD"
  if ((#_mark) ~= 64) then
    return false
  end
  local _markHash = 0
  for _i = 1, (#_mark) do
    _markHash = (((((_markHash * 131) + string["byte"](_mark, _i)) + _i)) % 2147483647)
  end
  if (_markHash ~= 977369198) then
    return false
  end
  local _seedSet = {{208, 146, 72, 154, 233, 143, 233, 120, 116, 223, 154, 231, 141, 124, 120, 49, 58, 159, 194, 169}, {153, 20, 227, 201, 249, 116, 101, 119, 97, 228, 143, 183, 141, 49, 89, 85, 180, 78, 157}, {7, 52, 187, 23, 151, 193, 117, 140, 42, 235, 152, 139, 11, 43, 80, 25, 222, 175, 148}}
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
  if (_seedHash ~= 993791083) then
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
  if (_scheduleHash ~= 745784595) then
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
  return (__DEXUTILITYED50() and __DEXUTILITYWD65())
end)
  if ((not ok) or (res ~= true)) then
    warn("[DEXUTILITYCP54] Environment Check Failed")
    return 
  end
  warn("[DEXUTILITYCP54] Environment Tested")
end
return (function()
  local Wvgpe = function(u, v)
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
  local i62QG4 = function(x, y, z)
  local h = ((((((x * 1103515) + (y * 12345)) + (z * 7919)) + 17)) % 16777216)
  h = ((((h * 2654435) + 97)) % 16777216)
  h = (((h + math["floor"]((h / 8192)))) % 16777216)
  h = ((((h * 40503) + 12345)) % 16777216)
  return h
end
  local mu3c = {237, 178, 22, 25, 193, 65, 164, 138, 213, 96, 98, 103, 236, 179, 87, 132}
  local fmHTv = function(s)
  local v = 0
  for i = (#s), 1, (-1) do
    local h = ((((5704390 * i) + 3522983)) % 16777216)
    h = ((((h * 2654435) + 97)) % 16777216)
    h = (((h + math["floor"]((h / 8192)))) % 16777216)
    local k = (((mu3c[((h % 16) + 1)] + (math["floor"]((h / 65536)) % 256))) % 256)
    v = ((v * 256) + (((string["byte"](s, i) - k)) % 256))
  end
  return v
end
  local TE1cw = function(k1, k2, k3, k4)
  local e1 = k1
  local a1, b1 = (k1 % 16777216), (math["floor"]((k1 / 16777216)) % 16777216)
  local a2 = (k2 % 16777216)
  local a3, b3 = (k3 % 16777216), (math["floor"]((k3 / 16777216)) % 16777216)
  local a4 = (k4 % 16777216)
  local BcA, gDNvzh, qAnwO = 0, a3, b3
  local Ml8vt = {}
  local E2dN = 256
  local KGQ, s7G = a1, b1
  local efRwUR, qnfvW, efCKCN = 0, 881344, 13976426
  local ag9l = {}
  return {function(v, fid)
  return Wvgpe(v, i62QG4(a3, b3, (fid + 1)))
end, function(id)
  local s = i62QG4(a1, (id + 1), b1)
  return ((2 * ((s % 128))) + 1), (math["floor"]((s / 256)) % 256)
end, function(i)
  while (BcA <= i) do
    gDNvzh, qAnwO = qAnwO, (((((gDNvzh * 1103515) + (qAnwO * 12345)) + 7919)) % 16777216)
    Ml8vt[BcA] = (qAnwO % 256)
    BcA = (BcA + 1)
  end
  return Ml8vt[i]
end, function(i, ch, x, ln)
  local sk = i62QG4((((a3 + 1)) % 16777216), i, (((ch + b3)) % 16777216))
  return i62QG4((sk + 1), (x + 1), ln)
end, function(j)
  return (((((j * 7) + (a3 * 31)) + (b3 * 17))) % 1000003)
end, function(n, sm)
  return ((((((a3 * 29) + (b3 * 43)) + (n * 131)) + sm)) % 65536)
end, function(x, t, n, pm, pi)
  return Wvgpe(t[((((x + e1)) % n) + 1)], ((((x * pm) + pi)) % 256))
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
  while (efRwUR <= i) do
    qnfvW, efCKCN = efCKCN, (((((qnfvW * 1103515) + (efCKCN * 12345)) + 7919)) % 16777216)
    ag9l[efRwUR] = (efCKCN % 256)
    efRwUR = (efRwUR + 1)
  end
  return ag9l[i]
end, function(i)
  E2dN = (E2dN - 1)
  KGQ, s7G = s7G, (((((KGQ * 1103515) + (s7G * 12345)) + 7919)) % 16777216)
  return (s7G % ((E2dN + 1)))
end}
end
  local nHulAl = function(T)
  if (type(T) ~= "table") then
    return nil
  end
  local tok, s1, s2, s3, s4 = T[1], T[2], T[3], T[4], T[5]
  if (((((type(tok) ~= "number") or (type(s1) ~= "number")) or (type(s2) ~= "number")) or (type(s3) ~= "number")) or (type(s4) ~= "number")) then
    return nil
  end
  local tl = (tok % 16777216)
  local th = (math["floor"]((tok / 16777216)) % 16777216)
  return TE1cw((Wvgpe(s1, tl) + (Wvgpe(fmHTv("\\j\nN\161\246"), th) * 16777216)), (Wvgpe(s2, tl) + (Wvgpe(fmHTv("\139P\145N\161\246"), th) * 16777216)), (Wvgpe(s3, tl) + (Wvgpe(fmHTv("\140\140\001N\161\246"), th) * 16777216)), (Wvgpe(s4, tl) + (Wvgpe(fmHTv("\216\222\182N\161\246"), th) * 16777216)))
end
  local ecq
  do
    local function _Ll3(a, b)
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
    ecq = _Ll3
  end
  local jR9 = (unpack or table["unpack"])
  local iug = (((getfenv and getfenv())) or _G)
  local b1G
  local jbc
  local hQL
  local dNh
  local XaW
  local hB1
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
    b1G = _ba
    jbc = _bo
    hB1 = _bx
    hQL = function(a)
  return (4294967295 - ((a % 4294967296)))
end
    dNh = function(a, c)
  return (((a * ((2 ^ c)))) % 4294967296)
end
    XaW = function(a, c)
  return math["floor"]((a / ((2 ^ c))))
end
  end
  local AEY = setmetatable({197}, {["__metatable"] = "locked"})
  local nGe = AEY[1]
  AEY = nil
  nGe = nil
  local function hZt(dC6, MA3, Vxx, Bxi, rR1, Myt, dii, Xot, vn1, ccQ, vTo, sOa, igF, zPp, F3o, W7i, khL, gIG, PRN, Bla, B8g, VTH, Fc0, HIR, ITn, Xj1, H5a, Y4r)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local HW4 = function(s, alpha, _VyFUqFFJU, _oATPWPsPG)
  local _omLkZqyxC = {}
  local _qcMMfsZ = 0
  for _, cp in utf8["codes"](alpha) do
    _qcMMfsZ = (_qcMMfsZ + 1)
    _omLkZqyxC[cp] = (_qcMMfsZ - 1)
  end
  local _OWwCuC = {}
  local _DXlPvcKB = 0
  for _, cp in utf8["codes"](s) do
    _DXlPvcKB = (_DXlPvcKB + 1)
    _OWwCuC[_DXlPvcKB] = cp
  end
  local _KuEmxaHx = buffer["create"](_DXlPvcKB)
  local _lLbNNT = 0
  local _nqYpSz = 1
  while (_nqYpSz <= _DXlPvcKB) do
    local _PKqdPqNsw = ((_DXlPvcKB - _nqYpSz) + 1)
    if (_PKqdPqNsw > 5) then
      _PKqdPqNsw = 5
    end
    if (_PKqdPqNsw < 2) then
      break
    end
    local _mQIgVtPDZ = 0
    for _kDiQcwX = 0, (_PKqdPqNsw - 1) do
      _mQIgVtPDZ = ((_mQIgVtPDZ * 85) + _omLkZqyxC[_OWwCuC[(_nqYpSz + _kDiQcwX)]])
    end
    for _kDiQcwX = _PKqdPqNsw, 4 do
      _mQIgVtPDZ = ((_mQIgVtPDZ * 85) + 84)
    end
    local _FPwzW = (_PKqdPqNsw - 1)
    if (_FPwzW >= 1) then
      _lLbNNT = (_lLbNNT + 1)
      local _funpKc = (math["floor"]((_mQIgVtPDZ / (bit32["bxor"](16797392, 20176)))) % 256)
      buffer["writeu8"](_KuEmxaHx, (_lLbNNT - 1), bit32["bxor"](_funpKc, (((_VyFUqFFJU + (((_lLbNNT - 1)) * _oATPWPsPG))) % 256)))
    end
    if (_FPwzW >= 2) then
      _lLbNNT = (_lLbNNT + 1)
      local _funpKc = (math["floor"]((_mQIgVtPDZ / 65536)) % 256)
      buffer["writeu8"](_KuEmxaHx, (_lLbNNT - 1), bit32["bxor"](_funpKc, (((_VyFUqFFJU + (((_lLbNNT - 1)) * _oATPWPsPG))) % 256)))
    end
    if (_FPwzW >= 3) then
      _lLbNNT = (_lLbNNT + 1)
      local _funpKc = (math["floor"]((_mQIgVtPDZ / 256)) % 256)
      buffer["writeu8"](_KuEmxaHx, (_lLbNNT - 1), bit32["bxor"](_funpKc, (((_VyFUqFFJU + (((_lLbNNT - 1)) * _oATPWPsPG))) % 256)))
    end
    if (_FPwzW >= 4) then
      _lLbNNT = (_lLbNNT + 1)
      local _funpKc = (_mQIgVtPDZ % 256)
      buffer["writeu8"](_KuEmxaHx, (_lLbNNT - 1), bit32["bxor"](_funpKc, (((_VyFUqFFJU + (((_lLbNNT - 1)) * _oATPWPsPG))) % 256)))
    end
    _nqYpSz = (_nqYpSz + 5)
  end
  return buffer["readstring"](_KuEmxaHx, 0, _lLbNNT)
end
    local H8Y = function(_eYVNwAS, _rIMyyJi)
  local _ZfmfbT = {["_eYVNwAS"] = _eYVNwAS, ["_rIMyyJi"] = _rIMyyJi, ["_YRJSx"] = 0, ["_YghPK"] = 0, ["_CotkAQ"] = 4294967295}
  return _ZfmfbT
end
    local V5F = function(_dkyuMqK)
  local _funpKc
  if (_dkyuMqK["_YRJSx"] < _dkyuMqK["_rIMyyJi"]) then
    _funpKc = buffer["readu8"](_dkyuMqK["_eYVNwAS"], _dkyuMqK["_YRJSx"])
  else
    _funpKc = 0
  end
  _dkyuMqK["_YRJSx"] = (_dkyuMqK["_YRJSx"] + 1)
  return _funpKc
end
    local non = function(_dkyuMqK)
  if (_dkyuMqK["_CotkAQ"] < (bit32["bxor"](16790685, 13469))) then
    _dkyuMqK["_CotkAQ"] = bit32["lshift"](_dkyuMqK["_CotkAQ"], 8)
    _dkyuMqK["_YghPK"] = bit32["bor"](bit32["lshift"](_dkyuMqK["_YghPK"], 8), V5F(_dkyuMqK))
  end
end
    local bDC = function(_dkyuMqK, probs, _qcMMfsZ)
  local _YRJSx = probs[_qcMMfsZ]
  local _HASStmY = (bit32["rshift"](_dkyuMqK["_CotkAQ"], 11) * _YRJSx)
  local _aoglYN
  if (_dkyuMqK["_YghPK"] < _HASStmY) then
    _dkyuMqK["_CotkAQ"] = _HASStmY
    probs[_qcMMfsZ] = (_YRJSx + bit32["rshift"]((2048 - _YRJSx), 5))
    _aoglYN = 0
  else
    _dkyuMqK["_CotkAQ"] = (_dkyuMqK["_CotkAQ"] - _HASStmY)
    _dkyuMqK["_YghPK"] = (_dkyuMqK["_YghPK"] - _HASStmY)
    probs[_qcMMfsZ] = (_YRJSx - bit32["rshift"](_YRJSx, 5))
    _aoglYN = 1
  end
  non(_dkyuMqK)
  return _aoglYN
end
    local NJe = function(_dkyuMqK, nbits)
  local _wwCOvUQ = 0
  for _ = 1, nbits do
    _dkyuMqK["_CotkAQ"] = bit32["rshift"](_dkyuMqK["_CotkAQ"], 1)
    local _WXDcFig
    if (_dkyuMqK["_YghPK"] >= _dkyuMqK["_CotkAQ"]) then
      _dkyuMqK["_YghPK"] = (_dkyuMqK["_YghPK"] - _dkyuMqK["_CotkAQ"])
      _WXDcFig = 1
    else
      _WXDcFig = 0
    end
    _wwCOvUQ = ((_wwCOvUQ * 2) + _WXDcFig)
    non(_dkyuMqK)
  end
  return _wwCOvUQ
end
    local LNE = function(_dkyuMqK, probs, _RiPSHCIQt, nbits)
  local _UwdeuEc = 1
  for _ = 1, nbits do
    _UwdeuEc = ((_UwdeuEc * 2) + bDC(_dkyuMqK, probs, (_RiPSHCIQt + _UwdeuEc)))
  end
  return (_UwdeuEc - bit32["lshift"](1, nbits))
end
    local LRd = function(_dkyuMqK, probs, _RiPSHCIQt, nbits)
  local _UwdeuEc = 1
  local _wwCOvUQ = 0
  for _qcMMfsZ = 0, (nbits - 1) do
    local _funpKc = bDC(_dkyuMqK, probs, (_RiPSHCIQt + _UwdeuEc))
    _UwdeuEc = ((_UwdeuEc * 2) + _funpKc)
    _wwCOvUQ = (_wwCOvUQ + bit32["lshift"](_funpKc, _qcMMfsZ))
  end
  return _wwCOvUQ
end
    local C4r = function(_tgUXn, _noDukq, _biLhFU, _bdenbVZC, _EDwsdS)
  local Oxm = (bit32["bxor"](65091, 64067))
  local aTL = (bit32["bxor"](16439, 17207))
  local _fkRvwB = buffer["fromstring"](_tgUXn)
  local _zPZGzb = (#_tgUXn)
  local _dkyuMqK = H8Y(_fkRvwB, _zPZGzb)
  V5F(_dkyuMqK)
  for _ = 1, 4 do
    _dkyuMqK["_YghPK"] = bit32["bor"](bit32["lshift"](_dkyuMqK["_YghPK"], 8), V5F(_dkyuMqK))
  end
  local _cBSTIxR = bit32["lshift"](1, _EDwsdS)
  local _oLNUorTf = (_cBSTIxR - 1)
  local _hnfFXuj = (bit32["lshift"](1, _bdenbVZC) - 1)
  local _Vgstflfef, _iXjqM = {}, {}
  for s = 0, 11 do
    _Vgstflfef[s] = {}
    _iXjqM[s] = {}
    for _YRJSx = 0, (_cBSTIxR - 1) do
      _Vgstflfef[s][_YRJSx] = Oxm
      _iXjqM[s][_YRJSx] = Oxm
    end
  end
  local _wxHekEcK, _VWHktZ, _mqkAqHSG, _ciorTBBk = {}, {}, {}, {}
  for s = 0, 11 do
    _wxHekEcK[s] = Oxm
    _VWHktZ[s] = Oxm
    _mqkAqHSG[s] = Oxm
    _ciorTBBk[s] = Oxm
  end
  local _WVbTYIAR = {}
  for _qcMMfsZ = 0, 3 do
    _WVbTYIAR[_qcMMfsZ] = {}
    for _kDiQcwX = 0, 64 do
      _WVbTYIAR[_qcMMfsZ][_kDiQcwX] = Oxm
    end
  end
  local _yYSKUvUW = {}
  for _qcMMfsZ = 0, 114 do
    _yYSKUvUW[_qcMMfsZ] = Oxm
  end
  local _JabpSk = {}
  for _qcMMfsZ = 0, 16 do
    _JabpSk[_qcMMfsZ] = Oxm
  end
  local function newLenDec()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _kJjhVJl = {["choice"] = {Oxm, Oxm}, ["low"] = {}, ["mid"] = {}, ["high"] = {}}
    for _YRJSx = 0, (_cBSTIxR - 1) do
      _kJjhVJl["low"][_YRJSx] = {}
      _kJjhVJl["mid"][_YRJSx] = {}
      for _qcMMfsZ = 0, 8 do
        _kJjhVJl["low"][_YRJSx][_qcMMfsZ] = Oxm
        _kJjhVJl["mid"][_YRJSx][_qcMMfsZ] = Oxm
      end
    end
    for _qcMMfsZ = 0, 256 do
      _kJjhVJl["high"][_qcMMfsZ] = Oxm
    end
    return _kJjhVJl
  end
  local function decodeLen(_kJjhVJl, _eJPjGOLV)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    if (bDC(_dkyuMqK, _kJjhVJl["choice"], 1) == 0) then
      return LNE(_dkyuMqK, _kJjhVJl["low"][_eJPjGOLV], 0, 3)
    end
    if (bDC(_dkyuMqK, _kJjhVJl["choice"], 2) == 0) then
      return (8 + LNE(_dkyuMqK, _kJjhVJl["mid"][_eJPjGOLV], 0, 3))
    end
    return (16 + LNE(_dkyuMqK, _kJjhVJl["high"], 0, 8))
  end
  local _SJqTIa = newLenDec()
  local _BCPpGssQz = newLenDec()
  local _NfzOZPvg = {}
  local _JDDQY = bit32["lshift"](aTL, (_biLhFU + _bdenbVZC))
  for _qcMMfsZ = 0, _JDDQY do
    _NfzOZPvg[_qcMMfsZ] = Oxm
  end
  local _xoPZKv = 0
  local _WMzJae, _dtwiwWFsQ, _gvxRzZd, _XoAFzTfKU = 0, 0, 0, 0
  local _KuEmxaHx = buffer["create"]((((_noDukq > 0) and _noDukq) or 1))
  local _vipOqL = 0
  while (_vipOqL < _noDukq) do
    local _eJPjGOLV = (_vipOqL % _cBSTIxR)
    if (bDC(_dkyuMqK, _Vgstflfef[_xoPZKv], _eJPjGOLV) == 0) then
      local _ZFkhbny = 0
      if (_vipOqL > 0) then
        _ZFkhbny = buffer["readu8"](_KuEmxaHx, (_vipOqL - 1))
      end
      local _pnQUjGDP = (bit32["lshift"](bit32["band"](_vipOqL, _hnfFXuj), _biLhFU) + bit32["rshift"](_ZFkhbny, (8 - _biLhFU)))
      local _RiPSHCIQt = (_pnQUjGDP * aTL)
      local _UwdeuEc = 1
      if (_xoPZKv < 7) then
        while (_UwdeuEc < 256) do
          _UwdeuEc = ((_UwdeuEc * 2) + bDC(_dkyuMqK, _NfzOZPvg, (_RiPSHCIQt + _UwdeuEc)))
        end
      else
        local _zswQpqdcs = buffer["readu8"](_KuEmxaHx, ((_vipOqL - _WMzJae) - 1))
        while (_UwdeuEc < 256) do
          _zswQpqdcs = bit32["band"]((_zswQpqdcs * 2), 511)
          local _MxHyAZrK = bit32["band"](bit32["rshift"](_zswQpqdcs, 8), 1)
          local _funpKc = bDC(_dkyuMqK, _NfzOZPvg, ((_RiPSHCIQt + bit32["lshift"]((1 + _MxHyAZrK), 8)) + _UwdeuEc))
          _UwdeuEc = ((_UwdeuEc * 2) + _funpKc)
          if (_MxHyAZrK ~= _funpKc) then
            while (_UwdeuEc < 256) do
              _UwdeuEc = ((_UwdeuEc * 2) + bDC(_dkyuMqK, _NfzOZPvg, (_RiPSHCIQt + _UwdeuEc)))
            end
            break
          end
        end
      end
      buffer["writeu8"](_KuEmxaHx, _vipOqL, (_UwdeuEc % 256))
      _vipOqL = (_vipOqL + 1)
      if (_xoPZKv < 4) then
        _xoPZKv = 0
      elseif (_xoPZKv < 10) then
        _xoPZKv = (_xoPZKv - 3)
      else
        _xoPZKv = (_xoPZKv - 6)
      end
    else
      local _QQgpv
      if (bDC(_dkyuMqK, _wxHekEcK, _xoPZKv) == 1) then
        if (bDC(_dkyuMqK, _VWHktZ, _xoPZKv) == 0) then
          if (bDC(_dkyuMqK, _iXjqM[_xoPZKv], _eJPjGOLV) == 0) then
            _xoPZKv = ((((_xoPZKv < 7)) and 9) or 11)
            buffer["writeu8"](_KuEmxaHx, _vipOqL, buffer["readu8"](_KuEmxaHx, ((_vipOqL - _WMzJae) - 1)))
            _vipOqL = (_vipOqL + 1)
            _QQgpv = (-1)
          end
        else
          local _nsOUfDUxs
          if (bDC(_dkyuMqK, _mqkAqHSG, _xoPZKv) == 0) then
            _nsOUfDUxs = _dtwiwWFsQ
          else
            if (bDC(_dkyuMqK, _ciorTBBk, _xoPZKv) == 0) then
              _nsOUfDUxs = _gvxRzZd
            else
              _nsOUfDUxs = _XoAFzTfKU
              _XoAFzTfKU = _gvxRzZd
            end
            _gvxRzZd = _dtwiwWFsQ
          end
          _dtwiwWFsQ = _WMzJae
          _WMzJae = _nsOUfDUxs
        end
        if (_QQgpv ~= (-1)) then
          _QQgpv = (decodeLen(_BCPpGssQz, _eJPjGOLV) + 2)
          _xoPZKv = ((((_xoPZKv < 7)) and 8) or 11)
        end
      else
        _XoAFzTfKU, _gvxRzZd, _dtwiwWFsQ = _gvxRzZd, _dtwiwWFsQ, _WMzJae
        _QQgpv = (decodeLen(_SJqTIa, _eJPjGOLV) + 2)
        _xoPZKv = ((((_xoPZKv < 7)) and 7) or 10)
        local _iaUQq = (_QQgpv - 2)
        if (_iaUQq > 3) then
          _iaUQq = 3
        end
        local _RPVevSEOV = LNE(_dkyuMqK, _WVbTYIAR[_iaUQq], 0, 6)
        if (_RPVevSEOV < 4) then
          _WMzJae = _RPVevSEOV
        else
          local _kLSEo = (bit32["rshift"](_RPVevSEOV, 1) - 1)
          _WMzJae = bit32["lshift"](bit32["bor"](2, bit32["band"](_RPVevSEOV, 1)), _kLSEo)
          if (_RPVevSEOV < 14) then
            _WMzJae = (_WMzJae + LRd(_dkyuMqK, _yYSKUvUW, (_WMzJae - _RPVevSEOV), _kLSEo))
          else
            _WMzJae = (_WMzJae + bit32["lshift"](NJe(_dkyuMqK, (_kLSEo - 4)), 4))
            _WMzJae = (_WMzJae + LRd(_dkyuMqK, _JabpSk, 0, 4))
          end
        end
      end
      if (_QQgpv ~= (-1)) then
        for _ = 1, _QQgpv do
          if (_vipOqL >= _noDukq) then
            break
          end
          buffer["writeu8"](_KuEmxaHx, _vipOqL, buffer["readu8"](_KuEmxaHx, ((_vipOqL - _WMzJae) - 1)))
          _vipOqL = (_vipOqL + 1)
        end
      end
    end
  end
  return _KuEmxaHx
end
    local I5b = function(_gJjbwjpd, _gbwXqB, maskKey, maskStep, _noDukq, _biLhFU, _bdenbVZC, _EDwsdS)
  return C4r(HW4(_gJjbwjpd, _gbwXqB, maskKey, maskStep), _noDukq, _biLhFU, _bdenbVZC, _EDwsdS)
end
    local q9E_unp
    local q9E_done
    local function q9E_rb(i)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((string["byte"](ccQ, (i + 1)) - dC6[3](i))) % 256)
    end
    local function q9E_pm(pos)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((((pos * 131) + (vTo * 17)) + 73)) % 256)
    end
    local function q9E_dec()
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      if q9E_done then
        return q9E_unp
      end
      q9E_done = true
      local q9E_buf = buffer["create"](F3o)
      local q9E_dl = (zPp - 3)
      local q9E_m = 7
      for q9E_i = 0, (q9E_dl - 1) do
        q9E_m = ((((((q9E_m * 131) + string["byte"](ccQ, (q9E_i + 1))) + (q9E_i * 7)) + (dC6[3](q9E_i) * 31))) % 1000003)
      end
      local q9E_t = ((string["byte"](ccQ, (q9E_dl + 1)) + (string["byte"](ccQ, (q9E_dl + 2)) * 256)) + (string["byte"](ccQ, (q9E_dl + 3)) * 65536))
      if (q9E_t ~= q9E_m) then
        return nil
      end
      local q9E_n = (q9E_rb(12) + (q9E_rb(13) * 256))
      if ((q9E_n < 1) or ((25 + (q9E_n * 14)) > zPp)) then
        return nil
      end
      local q9E_hp = (14 + (q9E_n * 14))
      if ((q9E_hp + 8) ~= q9E_dl) then
        return nil
      end
      local q9E_h = 0
      for q9E_i = 1, q9E_n do
        local q9E_e = (14 + (((q9E_i - 1)) * 14))
        local q9E_f = {}
        local q9E_o = q9E_e
        for q9E_k = 1, 4 do
          local q9E_id = q9E_rb(((8 + q9E_k) - 1))
          local q9E_w = ((((q9E_id == 1)) and 2) or 4)
          local q9E_v = (q9E_rb(q9E_o) + (q9E_rb((q9E_o + 1)) * 256))
          if (q9E_w == 4) then
            q9E_v = ((q9E_v + (q9E_rb((q9E_o + 2)) * 65536)) + (q9E_rb((q9E_o + 3)) * 16777216))
          end
          q9E_f[q9E_id] = q9E_v
          q9E_o = (q9E_o + q9E_w)
        end
        local q9E_st = (q9E_f[0] - 1)
        local q9E_ln = q9E_f[1]
        local q9E_of = q9E_f[2]
        local q9E_wt = q9E_f[3]
        if (((((q9E_st < 0) or (q9E_ln < 1)) or (q9E_of < zPp)) or ((q9E_of + q9E_ln) > W7i)) or ((q9E_st + q9E_ln) > F3o)) then
          return nil
        end
        local q9E_d = 7
        for q9E_j = 0, (q9E_ln - 1) do
          local q9E_x = (q9E_st + q9E_j)
          local q9E_v = (((string["byte"](ccQ, ((q9E_of + q9E_j) + 1)) - dC6[4](q9E_i, q9E_h, q9E_x, q9E_ln))) % 256)
          q9E_v = (((((math["floor"]((q9E_v / PRN)) + ((((q9E_v * Bla)) % 256)))) - dC6[8](q9E_x, Xot, vn1, Fc0, HIR))) % 256)
          q9E_v = ecq(q9E_v, dC6[7](q9E_x, Myt, dii, B8g, VTH))
          q9E_v = ecq(q9E_v, dC6[13](q9E_x, gIG))
          buffer["writeu8"](q9E_buf, q9E_x, q9E_v)
          q9E_d = (((((q9E_d * 131) + q9E_v) + dC6[5](q9E_j))) % 1000003)
        end
        if ((q9E_wt ~= 0) and (q9E_d ~= q9E_wt)) then
          return nil
        end
        q9E_h = q9E_d
      end
      local q9E_raw = C4r(buffer["tostring"](q9E_buf), khL, ITn, Xj1, H5a)
      if (not q9E_raw) then
        return nil
      end
      local q9E_mb = buffer["create"](khL)
      for q9E_i = 0, (khL - 1) do
        buffer["writeu8"](q9E_mb, q9E_i, (((buffer["readu8"](q9E_raw, q9E_i) + q9E_pm(q9E_i))) % 256))
      end
      q9E_raw = nil
      q9E_unp = q9E_mb
      return q9E_unp
    end
    local function B6e(proto)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local q9E_u = q9E_dec()
      if (not q9E_u) then
        return nil
      end
      local q9E_off = dC6[1](proto["dsa"], 1)
      local q9E_bl = dC6[1](proto["jeQ"], 2)
      if (((q9E_off < 0) or (q9E_bl < 8)) or ((q9E_off + q9E_bl) > khL)) then
        return nil
      end
      local q9E_pb = buffer["create"](q9E_bl)
      for q9E_i = 0, (q9E_bl - 1) do
        buffer["writeu8"](q9E_pb, q9E_i, (((buffer["readu8"](q9E_u, (q9E_off + q9E_i)) - q9E_pm((q9E_off + q9E_i)))) % 256))
      end
      return q9E_pb
    end
    for tEK = 1, Y4r do
      local wn6 = rR1[tEK]
      if (type(wn6) ~= "table") then
        do
          return function()

end
        end
      end
      if (type(wn6["xWe"]) ~= "table") then
        do
          return function()

end
        end
      end
      local wn6_off = dC6[1](wn6["dsa"], 1)
      local wn6_bl = dC6[1](wn6["jeQ"], 2)
      if (((type(wn6_off) ~= "number") or (wn6_off < 0)) or (wn6_bl < 8)) then
        do
          return function()

end
        end
      end
      if ((wn6_off + wn6_bl) > khL) then
        do
          return function()

end
        end
      end
    end
    for tEK = 1, Y4r do
      setmetatable(rR1[tEK], {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    end
    local D9N = {}
    local gpV = {}
    for tEK = 0, 255 do
      gpV[(tEK + 1)] = tEK
    end
    for tEK = 255, 1, (-1) do
      local mTp = dC6[15](tEK)
      gpV[(tEK + 1)], gpV[(mTp + 1)] = gpV[(mTp + 1)], gpV[(tEK + 1)]
    end
    for tEK = 0, 255 do
      D9N[(tEK + 1)] = string["byte"](sOa, (gpV[(tEK + 1)] + 1))
    end
    local pOb
    pOb = function(BWu, k9M, ...)
  local fBu = {...}
  local E5l = select("#", ...)
  local ShN = B6e(BWu)
  if (not ShN) then
    return 
  end
  local lqu = (buffer["readu8"](ShN, 0) + (buffer["readu8"](ShN, 1) * 256))
  local Ci8 = buffer["readu8"](ShN, 2)
  local nnn = (buffer["readu8"](ShN, 4) + (buffer["readu8"](ShN, 5) * 256))
  local P4N = (buffer["readu8"](ShN, 6) + (buffer["readu8"](ShN, 7) * 256))
  local z2I = {}
  local eA5 = buffer["readu8"](ShN, 3)
  for tEK = 1, lqu do
    z2I[((eA5 + tEK) - 1)] = fBu[tEK]
  end
  local TKI = BWu["xWe"]
  local hBV = 1
  local QUg = (eA5 + lqu)
  local YUe
  local Kgq = dC6[1](BWu["gml"], 3)
  local qD7 = dC6[1](BWu["qD7"], 4)
  local ys2 = dC6[1](BWu["ys2"], 5)
  local wqY = function(Pyb)
  local _h = (((((((qD7 * ((Pyb + 1))) + (ys2 * 7919)) + (Kgq * 2654435)) + (Pyb * 40503)) + 17)) % 16777216)
  _h = ((((_h * 2654435) + 97)) % 16777216)
  _h = (((_h + math["floor"]((_h / 8192)))) % 16777216)
  return (_h % 65536)
end
  local FIv, TAR = dC6[2](Kgq)
  local JWE = 1
  for oUn = 1, 8 do
    JWE = (((JWE * ((2 - (FIv * JWE))))) % 256)
  end
  local kyD = dC6[1](BWu["jeQ"], 2)
  local EYE = function(Vzo)
  if (Vzo <= 99) then
    if (Vzo <= 54) then
      if (Vzo <= 20) then
        if (Vzo <= 7) then
          if (Vzo <= 3) then
            if (Vzo <= 1) then
              if (Vzo == 1) then
                local nFI = 44978
                local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local T5R = Vxx[(P2J + 1)]
                local PwL
                if (T5R and (T5R[1] == 0)) then
                  PwL = MA3[T5R[2]][T5R[3]]
                else
                  PwL = Bxi((P2J + 1), Kgq)
                end
                local _wKd = iug[PwL]
                local _s95 = table["pack"](_wKd())
                z2I[Y8i] = _s95[1]
              else
                return 
              end
            else
              if (Vzo <= 2) then
                if (Vzo == 2) then
                  local xdN = 28586
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = hB1((z2I[P2J] % 4294967296), (z2I[ipi] % 4294967296))
                else
                  return 
                end
              else
                if (Vzo == 3) then
                  local cUD = 34560
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local paj = Vxx[(P2J + 1)]
                  local ax2
                  if (paj and (paj[1] == 0)) then
                    ax2 = MA3[paj[2]][paj[3]]
                  else
                    ax2 = Bxi((P2J + 1), Kgq)
                  end
                  z2I[Y8i] = ax2
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 4) then
              if (Vzo == 4) then
                local _junk = (((hBV % 7)) + 9)
              else
                return 
              end
            else
              if (Vzo <= 5) then
                if (Vzo == 5) then
                  z2I[7] = nil
                else
                  return 
                end
              else
                if (Vzo <= 6) then
                  if (Vzo == 6) then
                    local u0M = 30192
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = hQL(z2I[P2J])
                  else
                    return 
                  end
                else
                  if (Vzo == 7) then
                    local zIV = 15886
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = jbc((z2I[P2J] % 4294967296), (z2I[ipi] % 4294967296))
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (Vzo <= 13) then
            if (Vzo <= 11) then
              if (Vzo <= 9) then
                if (Vzo <= 8) then
                  if (Vzo == 8) then
                    local srH = 30399
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    k9M[(P2J + 1)][1] = z2I[Y8i]
                  else
                    return 
                  end
                else
                  if (Vzo == 9) then
                    local Wpa = 17998
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = (z2I[P2J] ^ z2I[ipi])
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 10) then
                  if (Vzo == 10) then
                    local JqH = 37283
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Zzh = Vxx[(P2J + 1)]
                    local rv6
                    if (Zzh and (Zzh[1] == 0)) then
                      rv6 = MA3[Zzh[2]][Zzh[3]]
                    else
                      rv6 = Bxi((P2J + 1), Kgq)
                    end
                    iug[rv6] = z2I[Y8i]
                  else
                    return 
                  end
                else
                  if (Vzo == 11) then
                    local OxG = 16906
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local _sX0 = dC6[1](TKI[(P2J + 1)], ((16 + P2J) + 1))
                    local _LGQ = rR1[_sX0]
                    local _nb = B6e(_LGQ)
                    local _j6G = 0
                    if _nb then
                      _j6G = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                    end
                    local _d7r = {}
                    for _rH5 = 1, _j6G do
                      local _aeZ = (((JWE * ((((buffer["readu8"](ShN, (hBV + 7)) - TAR)) % 256)))) % 256)
                      hBV = (hBV + 1)
                      if (((_aeZ == ecq(28, ecq(120, 14))) or (_aeZ == ecq(115, ecq(115, ecq(246, 205)))))) then
                        local _HFA = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local _ker = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        _d7r[_rH5] = z2I[_HFA]
                      else
                        local _HFA = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local _ker = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        _d7r[_rH5] = k9M[(_HFA + 1)]
                      end
                    end
                    local _qbl = _LGQ
                    z2I[Y8i] = function(...)
  return pOb(_qbl, _d7r, ...)
end
                  else
                    return 
                  end
                end
              end
            else
              if (Vzo <= 12) then
                if (Vzo == 12) then
                  local CyA = 25940
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = (z2I[P2J] % z2I[ipi])
                else
                  return 
                end
              else
                if (Vzo == 13) then
                  local IUm = 33830
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local _V4D = z2I[P2J]
                  local _Mxe = (((_V4D ~= nil) and (_V4D ~= false)))
                  if (_Mxe == ((ipi ~= 0))) then
                    z2I[Y8i] = _V4D
                  else
                    hBV = ((hBV + 1) + 2)
                  end
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 15) then
              if (Vzo <= 14) then
                if (Vzo == 14) then
                  local _junk = (((hBV % 7)) + 5)
                else
                  return 
                end
              else
                if (Vzo == 15) then
                  local _junk = z2I[37]
                  z2I[41] = _junk
                else
                  return 
                end
              end
            else
              if (Vzo <= 18) then
                if (Vzo <= 17) then
                  if (Vzo <= 16) then
                    if (Vzo == 16) then
                      local oXw = 57215
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local _wKd = z2I[Y8i]
                      local _XZb
                      if (P2J == 0) then
                        _XZb = ((QUg - Y8i) - 1)
                      else
                        _XZb = (P2J - 1)
                      end
                      local _s95 = table["pack"](_wKd(jR9(z2I, (Y8i + 1), (Y8i + _XZb))))
                      local _uBC = _s95["n"]
                      if (ipi == 0) then
                        for _rH5 = 1, _uBC do
                          z2I[((Y8i + _rH5) - 1)] = _s95[_rH5]
                        end
                        QUg = (Y8i + _uBC)
                      else
                        local _Igg = (ipi - 1)
                        for _rH5 = 1, _Igg do
                          z2I[((Y8i + _rH5) - 1)] = _s95[_rH5]
                        end
                      end
                    else
                      return 
                    end
                  else
                    if (Vzo == 17) then
                      local _junk = z2I[44]
                      z2I[34] = _junk
                    else
                      return 
                    end
                  end
                else
                  if (Vzo == 18) then
                    local SAS = 63775
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = math["floor"]((z2I[P2J] / z2I[ipi]))
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 19) then
                  if (Vzo == 19) then
                    local _junk = z2I[10]
                    z2I[46] = _junk
                  else
                    return 
                  end
                else
                  if (Vzo == 20) then
                    z2I[57] = (((z2I[3] or 0)) + 5)
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      else
        if (Vzo <= 36) then
          if (Vzo <= 28) then
            if (Vzo <= 24) then
              if (Vzo <= 21) then
                if (Vzo == 21) then
                  local xIt = 14926
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = (z2I[P2J] - z2I[ipi])
                else
                  return 
                end
              else
                if (Vzo <= 23) then
                  if (Vzo <= 22) then
                    if (Vzo == 22) then
                      local Myr = 35711
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      z2I[Y8i] = ((P2J ~= 0))
                      if (ipi ~= 0) then
                        hBV = ((hBV + 1) + 6)
                      end
                    else
                      return 
                    end
                  else
                    if (Vzo == 23) then
                      local GSY = 4956
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      z2I[Y8i] = z2I[P2J]
                    else
                      return 
                    end
                  end
                else
                  if (Vzo == 24) then
                    local DTR = 52387
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = {}
                  else
                    return 
                  end
                end
              end
            else
              if (Vzo <= 26) then
                if (Vzo <= 25) then
                  if (Vzo == 25) then
                    local _junk = (((hBV % 7)) + 7)
                  else
                    return 
                  end
                else
                  if (Vzo == 26) then
                    z2I[42] = nil
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 27) then
                  if (Vzo == 27) then
                    z2I[(QUg + 1)] = z2I[QUg]
                  else
                    return 
                  end
                else
                  if (Vzo == 28) then
                    local _junk = (((hBV % 7)) + 6)
                  else
                    return 
                  end
                end
              end
            end
          else
            if (Vzo <= 33) then
              if (Vzo <= 31) then
                if (Vzo <= 29) then
                  if (Vzo == 29) then
                    local _junk = (((hBV % 7)) + 2)
                  else
                    return 
                  end
                else
                  if (Vzo <= 30) then
                    if (Vzo == 30) then
                      z2I[20] = (((z2I[17] or 0)) + 2)
                    else
                      return 
                    end
                  else
                    if (Vzo == 31) then
                      local pPK = 38495
                      local Y8i = ((((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536)) - 32768)
                      hBV = (hBV + 2)
                      hBV = (hBV + Y8i)
                    else
                      return 
                    end
                  end
                end
              else
                if (Vzo <= 32) then
                  if (Vzo == 32) then
                    local GMO = 21287
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local iSO = Vxx[(P2J + 1)]
                    local Ba6
                    if (iSO and (iSO[1] == 0)) then
                      Ba6 = MA3[iSO[2]][iSO[3]]
                    else
                      Ba6 = Bxi((P2J + 1), Kgq)
                    end
                    z2I[Y8i] = Ba6
                  else
                    return 
                  end
                else
                  if (Vzo == 33) then
                    local aEM = 10832
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Yos = z2I[P2J]
                    z2I[Y8i] = math["floor"]((Yos / z2I[ipi]))
                  else
                    return 
                  end
                end
              end
            else
              if (Vzo <= 35) then
                if (Vzo <= 34) then
                  if (Vzo == 34) then
                    local _junk = (((hBV % 7)) + 8)
                  else
                    return 
                  end
                else
                  if (Vzo == 35) then
                    local LVr = 58578
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i][z2I[P2J]] = z2I[ipi]
                  else
                    return 
                  end
                end
              else
                if (Vzo == 36) then
                  local gDP = 48787
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Yb5 = Vxx[(P2J + 1)]
                  local WJs
                  if (Yb5 and (Yb5[1] == 0)) then
                    WJs = MA3[Yb5[2]][Yb5[3]]
                  else
                    WJs = Bxi((P2J + 1), Kgq)
                  end
                  z2I[Y8i] = iug[WJs]
                else
                  return 
                end
              end
            end
          end
        else
          if (Vzo <= 43) then
            if (Vzo <= 40) then
              if (Vzo <= 37) then
                if (Vzo == 37) then
                  z2I[55] = (((z2I[31] or 0)) + 4)
                else
                  return 
                end
              else
                if (Vzo <= 39) then
                  if (Vzo <= 38) then
                    if (Vzo == 38) then
                      local Vdf = 48217
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local P2J = ((((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536)) - 32768)
                      hBV = (hBV + 2)
                      local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local _wKd = z2I[Y8i]
                      local _Q9L = z2I[(Y8i + 1)]
                      local _V4D = z2I[(Y8i + 2)]
                      local _s95 = {_wKd(_Q9L, _V4D)}
                      if (_s95[1] ~= nil) then
                        z2I[(Y8i + 2)] = _s95[1]
                        for _rH5 = 1, ipi do
                          z2I[((Y8i + 2) + _rH5)] = _s95[_rH5]
                        end
                        hBV = (hBV + P2J)
                      end
                    else
                      return 
                    end
                  else
                    if (Vzo == 39) then
                      local haj = 43604
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local _V4D = z2I[Y8i]
                      local _Mxe = (((_V4D ~= nil) and (_V4D ~= false)))
                      if (_Mxe ~= ((P2J ~= 0))) then
                        hBV = ((hBV + 1) + 2)
                      end
                    else
                      return 
                    end
                  end
                else
                  if (Vzo == 40) then
                    local Gax = 58959
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = (z2I[P2J] - z2I[ipi])
                  else
                    return 
                  end
                end
              end
            else
              if (Vzo <= 41) then
                if (Vzo == 41) then
                  z2I[18] = (z2I[16] or 0)
                else
                  return 
                end
              else
                if (Vzo <= 42) then
                  if (Vzo == 42) then
                    local _junk = (((hBV % 7)) + 5)
                  else
                    return 
                  end
                else
                  if (Vzo == 43) then
                    z2I[51] = (((z2I[36] or 0)) + 2)
                  else
                    return 
                  end
                end
              end
            end
          else
            if (Vzo <= 48) then
              if (Vzo <= 44) then
                if (Vzo == 44) then
                  local xgs = 51907
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Pvq = z2I[P2J]
                  z2I[Y8i] = Pvq
                else
                  return 
                end
              else
                if (Vzo <= 45) then
                  if (Vzo == 45) then
                    local _junk = z2I[58]
                    z2I[38] = _junk
                  else
                    return 
                  end
                else
                  if (Vzo <= 47) then
                    if (Vzo <= 46) then
                      if (Vzo == 46) then
                        local Mog = 4833
                        local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local _wKd = z2I[Y8i]
                        local _XZb
                        if (P2J == 0) then
                          _XZb = ((QUg - Y8i) - 1)
                        else
                          _XZb = (P2J - 1)
                        end
                        local _s95 = table["pack"](_wKd(jR9(z2I, (Y8i + 1), (Y8i + _XZb))))
                        local _uBC = _s95["n"]
                        if (ipi == 0) then
                          for _rH5 = 1, _uBC do
                            z2I[((Y8i + _rH5) - 1)] = _s95[_rH5]
                          end
                          QUg = (Y8i + _uBC)
                        else
                          local _Igg = (ipi - 1)
                          for _rH5 = 1, _Igg do
                            z2I[((Y8i + _rH5) - 1)] = _s95[_rH5]
                          end
                        end
                      else
                        return 
                      end
                    else
                      if (Vzo == 47) then
                        z2I[48] = nil
                      else
                        return 
                      end
                    end
                  else
                    if (Vzo == 48) then
                      local hvs = 33493
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      z2I[Y8i] = (((z2I[Y8i] - z2I[P2J])) * z2I[ipi])
                    else
                      return 
                    end
                  end
                end
              end
            else
              if (Vzo <= 50) then
                if (Vzo <= 49) then
                  if (Vzo == 49) then
                    local _junk = (((hBV % 7)) + 2)
                  else
                    return 
                  end
                else
                  if (Vzo == 50) then
                    local EDF = 38950
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Z41 = z2I[P2J]
                    z2I[Y8i] = (Z41 - z2I[ipi])
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 51) then
                  if (Vzo == 51) then
                    local _junk = (((hBV % 7)) + 9)
                  else
                    return 
                  end
                else
                  if (Vzo <= 52) then
                    if (Vzo == 52) then
                      local qgR = 49080
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Acq = Vxx[(P2J + 1)]
                      local D90
                      if (Acq and (Acq[1] == 0)) then
                        D90 = MA3[Acq[2]][Acq[3]]
                      else
                        D90 = Bxi((P2J + 1), Kgq)
                      end
                      z2I[Y8i] = D90
                    else
                      return 
                    end
                  else
                    if (Vzo <= 53) then
                      if (Vzo == 53) then
                        local ILY = 9904
                        local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        z2I[Y8i] = ((-z2I[P2J]) + z2I[ipi])
                      else
                        return 
                      end
                    else
                      if (Vzo == 54) then
                        local uN0 = 1452
                        local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local _Q9L = z2I[P2J]
                        for _rH5 = (P2J + 1), ipi do
                          _Q9L = (_Q9L .. z2I[_rH5])
                        end
                        z2I[Y8i] = _Q9L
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
    else
      if (Vzo <= 82) then
        if (Vzo <= 67) then
          if (Vzo <= 60) then
            if (Vzo <= 58) then
              if (Vzo <= 55) then
                if (Vzo == 55) then
                  local wNR = 10307
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local _wKd = z2I[Y8i]
                  local _XZb
                  if (P2J == 0) then
                    _XZb = ((QUg - Y8i) - 1)
                  else
                    _XZb = (P2J - 1)
                  end
                  local _s95 = table["pack"](_wKd(jR9(z2I, (Y8i + 1), (Y8i + _XZb))))
                  local _uBC = _s95["n"]
                  if (ipi == 0) then
                    for _rH5 = 1, _uBC do
                      z2I[((Y8i + _rH5) - 1)] = _s95[_rH5]
                    end
                    QUg = (Y8i + _uBC)
                  else
                    local _Igg = (ipi - 1)
                    for _rH5 = 1, _Igg do
                      z2I[((Y8i + _rH5) - 1)] = _s95[_rH5]
                    end
                  end
                else
                  return 
                end
              else
                if (Vzo <= 56) then
                  if (Vzo == 56) then
                    local Yee = 49188
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = dNh(z2I[P2J], z2I[ipi])
                  else
                    return 
                  end
                else
                  if (Vzo <= 57) then
                    if (Vzo == 57) then
                      z2I[7] = (((z2I[42] or 0)) + 9)
                    else
                      return 
                    end
                  else
                    if (Vzo == 58) then
                      local DPh = 41394
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      z2I[Y8i] = b1G((z2I[P2J] % 4294967296), (z2I[ipi] % 4294967296))
                    else
                      return 
                    end
                  end
                end
              end
            else
              if (Vzo <= 59) then
                if (Vzo == 59) then
                  local _junk = z2I[0]
                  z2I[12] = _junk
                else
                  return 
                end
              else
                if (Vzo == 60) then
                  local EIl = 9708
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local KTh = Vxx[(ipi + 1)]
                  local Vwk
                  if (KTh and (KTh[1] == 0)) then
                    Vwk = MA3[KTh[2]][KTh[3]]
                  else
                    Vwk = Bxi((ipi + 1), Kgq)
                  end
                  z2I[Y8i] = z2I[P2J][Vwk]
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 62) then
              if (Vzo <= 61) then
                if (Vzo == 61) then
                  z2I[41] = (((z2I[9] or 0)) + 3)
                else
                  return 
                end
              else
                if (Vzo == 62) then
                  local SSB = 18862
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = z2I[P2J][z2I[ipi]]
                else
                  return 
                end
              end
            else
              if (Vzo <= 64) then
                if (Vzo <= 63) then
                  if (Vzo == 63) then
                    z2I[8] = nil
                  else
                    return 
                  end
                else
                  if (Vzo == 64) then
                    local LoM = 44787
                    local Y8i = ((((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536)) - 32768)
                    hBV = (hBV + 2)
                    hBV = (hBV + Y8i)
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 65) then
                  if (Vzo == 65) then
                    z2I[9] = (((z2I[47] or 0)) + 2)
                  else
                    return 
                  end
                else
                  if (Vzo <= 66) then
                    if (Vzo == 66) then
                      z2I[59] = (((z2I[20] or 0)) + 2)
                    else
                      return 
                    end
                  else
                    if (Vzo == 67) then
                      local _junk = z2I[57]
                      z2I[44] = _junk
                    else
                      return 
                    end
                  end
                end
              end
            end
          end
        else
          if (Vzo <= 77) then
            if (Vzo <= 71) then
              if (Vzo <= 68) then
                if (Vzo == 68) then
                  local jBb = 44479
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = (z2I[P2J] * z2I[ipi])
                else
                  return 
                end
              else
                if (Vzo <= 69) then
                  if (Vzo == 69) then
                    z2I[1] = (z2I[28] or 0)
                  else
                    return 
                  end
                else
                  if (Vzo <= 70) then
                    if (Vzo == 70) then
                      local q7h = 29411
                    else
                      return 
                    end
                  else
                    if (Vzo == 71) then
                      z2I[32] = (z2I[13] or 0)
                    else
                      return 
                    end
                  end
                end
              end
            else
              if (Vzo <= 73) then
                if (Vzo <= 72) then
                  if (Vzo == 72) then
                    local Q3h = 30462
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = (-z2I[P2J])
                  else
                    return 
                  end
                else
                  if (Vzo == 73) then
                    local _junk = z2I[27]
                    z2I[56] = _junk
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 74) then
                  if (Vzo == 74) then
                    local YsW = 26261
                    local P2J = ((((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536)) - 32768)
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = (z2I[Y8i] + z2I[(Y8i + 2)])
                    local _rE9 = z2I[(Y8i + 2)]
                    local _rH5 = z2I[Y8i]
                    local _NBY = z2I[(Y8i + 1)]
                    if ((((_rE9 >= 0) and (_rH5 <= _NBY))) or (((_rE9 < 0) and (_rH5 >= _NBY)))) then
                      z2I[(Y8i + 3)] = _rH5
                      hBV = (hBV + P2J)
                    end
                  else
                    return 
                  end
                else
                  if (Vzo <= 75) then
                    if (Vzo == 75) then
                      local yvf = 63397
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local Qiw = Vxx[(P2J + 1)]
                      local HjI
                      if (Qiw and (Qiw[1] == 0)) then
                        HjI = MA3[Qiw[2]][Qiw[3]]
                      else
                        HjI = Bxi((P2J + 1), Kgq)
                      end
                      iug[HjI] = z2I[Y8i]
                    else
                      return 
                    end
                  else
                    if (Vzo <= 76) then
                      if (Vzo == 76) then
                        z2I[57] = (z2I[50] or 0)
                      else
                        return 
                      end
                    else
                      if (Vzo == 77) then
                        local wWU = 62520
                        local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                        hBV = (hBV + 2)
                        z2I[Y8i] = ((z2I[Y8i] / z2I[P2J]) + z2I[ipi])
                      else
                        return 
                      end
                    end
                  end
                end
              end
            end
          else
            if (Vzo <= 78) then
              if (Vzo == 78) then
                local _junk = z2I[3]
                z2I[7] = _junk
              else
                return 
              end
            else
              if (Vzo <= 80) then
                if (Vzo <= 79) then
                  if (Vzo == 79) then
                    local BMB = 23776
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Kcw = z2I[P2J]
                    z2I[Y8i] = (Kcw / z2I[ipi])
                  else
                    return 
                  end
                else
                  if (Vzo == 80) then
                    local _junk = (((hBV % 7)) + 2)
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 81) then
                  if (Vzo == 81) then
                    z2I[3] = (z2I[14] or 0)
                  else
                    return 
                  end
                else
                  if (Vzo == 82) then
                    local OlQ = 26239
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      else
        if (Vzo <= 89) then
          if (Vzo <= 85) then
            if (Vzo <= 83) then
              if (Vzo == 83) then
                z2I[32] = (z2I[9] or 0)
              else
                return 
              end
            else
              if (Vzo <= 84) then
                if (Vzo == 84) then
                  local rFt = 63600
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = z2I[P2J][z2I[ipi]]
                else
                  return 
                end
              else
                if (Vzo == 85) then
                  local _junk = (((hBV % 7)) + 4)
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 88) then
              if (Vzo <= 87) then
                if (Vzo == 87) then
                  z2I[(QUg + 1)] = z2I[QUg]
                else
                  return 
                end
              else
                if (Vzo == 88) then
                  z2I[58] = (((z2I[13] or 0)) + 3)
                else
                  return 
                end
              end
            else
              if (Vzo == 89) then
                z2I[47] = (((z2I[6] or 0)) + 2)
              else
                return 
              end
            end
          end
        else
          if (Vzo <= 94) then
            if (Vzo <= 91) then
              if (Vzo <= 90) then
                if (Vzo == 90) then
                  z2I[(QUg + 1)] = z2I[QUg]
                else
                  return 
                end
              else
                if (Vzo == 91) then
                  local maZ = 13787
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = k9M[(P2J + 1)][1]
                else
                  return 
                end
              end
            else
              if (Vzo <= 93) then
                if (Vzo <= 92) then
                  if (Vzo == 92) then
                    local _junk = (((hBV % 7)) + 5)
                  else
                    return 
                  end
                else
                  if (Vzo == 93) then
                    local LX1 = 13851
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = jbc((z2I[P2J] % 4294967296), (z2I[ipi] % 4294967296))
                  else
                    return 
                  end
                end
              else
                if (Vzo == 94) then
                  z2I[15] = nil
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 95) then
              if (Vzo == 95) then
                local xWA = 13044
                local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local BKO = z2I[ipi]
                z2I[Y8i] = (BKO + z2I[P2J])
              else
                return 
              end
            else
              if (Vzo <= 96) then
                if (Vzo == 96) then
                  local qZu = 26949
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = ((((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536)) - 32768)
                  hBV = (hBV + 2)
                  z2I[Y8i] = (z2I[Y8i] - z2I[(Y8i + 2)])
                  hBV = (hBV + P2J)
                else
                  return 
                end
              else
                if (Vzo <= 98) then
                  if (Vzo <= 97) then
                    if (Vzo == 97) then
                      local RPm = 56229
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local imO = Vxx[(P2J + 1)]
                      local bYd
                      if (imO and (imO[1] == 0)) then
                        bYd = MA3[imO[2]][imO[3]]
                      else
                        bYd = Bxi((P2J + 1), Kgq)
                      end
                      z2I[Y8i][bYd] = z2I[ipi]
                    else
                      return 
                    end
                  else
                    if (Vzo == 98) then
                      local P1i = 56591
                      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                      hBV = (hBV + 2)
                      if (P2J == 0) then
                        local _ZqJ = (E5l - lqu)
                        if (_ZqJ < 0) then
                          _ZqJ = 0
                        end
                        for _rH5 = 1, _ZqJ do
                          z2I[((Y8i + _rH5) - 1)] = fBu[(lqu + _rH5)]
                        end
                        QUg = (Y8i + _ZqJ)
                      else
                        local _Igg = (P2J - 1)
                        for _rH5 = 1, _Igg do
                          z2I[((Y8i + _rH5) - 1)] = fBu[(lqu + _rH5)]
                        end
                      end
                    else
                      return 
                    end
                  end
                else
                  if (Vzo == 99) then
                    local _junk = z2I[0]
                    z2I[38] = _junk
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
    if (Vzo <= 131) then
      if (Vzo <= 119) then
        if (Vzo <= 107) then
          if (Vzo <= 101) then
            if (Vzo <= 100) then
              if (Vzo == 100) then
                z2I[7] = (((z2I[30] or 0)) + 7)
              else
                return 
              end
            else
              if (Vzo == 101) then
                local woW = 36099
                local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                z2I[Y8i] = z2I[P2J][1]
              else
                return 
              end
            end
          else
            if (Vzo <= 103) then
              if (Vzo <= 102) then
                if (Vzo == 102) then
                  z2I[13] = (z2I[62] or 0)
                else
                  return 
                end
              else
                if (Vzo == 103) then
                  local _junk = (((hBV % 7)) + 5)
                else
                  return 
                end
              end
            else
              if (Vzo <= 105) then
                if (Vzo <= 104) then
                  if (Vzo == 104) then
                    local rEn = 44607
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = ((z2I[Y8i] * z2I[P2J]) - z2I[ipi])
                  else
                    return 
                  end
                else
                  if (Vzo == 105) then
                    local Z48 = 39820
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i][1] = z2I[P2J]
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 106) then
                  if (Vzo == 106) then
                    local aSB = 30922
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = hB1((z2I[P2J] % 4294967296), (z2I[ipi] % 4294967296))
                  else
                    return 
                  end
                else
                  if (Vzo == 107) then
                    local ipf = 4298
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y9K = Vxx[(P2J + 1)]
                    local GU6
                    if (Y9K and (Y9K[1] == 0)) then
                      GU6 = MA3[Y9K[2]][Y9K[3]]
                    else
                      GU6 = Bxi((P2J + 1), Kgq)
                    end
                    z2I[Y8i][GU6] = z2I[ipi]
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (Vzo <= 115) then
            if (Vzo <= 111) then
              if (Vzo <= 109) then
                if (Vzo <= 108) then
                  if (Vzo == 108) then
                    local ZMu = 34019
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i][1] = z2I[P2J]
                  else
                    return 
                  end
                else
                  if (Vzo == 109) then
                    local RB1 = 53674
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local V27 = Vxx[(P2J + 1)]
                    local Gx0
                    if (V27 and (V27[1] == 0)) then
                      Gx0 = MA3[V27[2]][V27[3]]
                    else
                      Gx0 = Bxi((P2J + 1), Kgq)
                    end
                    z2I[Y8i] = iug[Gx0]
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 110) then
                  if (Vzo == 110) then
                    local wc6 = 43712
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    if (((z2I[P2J] == z2I[ipi])) ~= ((Y8i ~= 0))) then
                      hBV = ((hBV + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (Vzo == 111) then
                    z2I[22] = (((z2I[34] or 0)) + 1)
                  else
                    return 
                  end
                end
              end
            else
              if (Vzo <= 113) then
                if (Vzo <= 112) then
                  if (Vzo == 112) then
                    local PcJ = 32656
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = ((z2I[Y8i] * z2I[P2J]) + z2I[ipi])
                  else
                    return 
                  end
                else
                  if (Vzo == 113) then
                    local _junk = z2I[21]
                    z2I[29] = _junk
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 114) then
                  if (Vzo == 114) then
                    z2I[57] = (((z2I[5] or 0)) + 7)
                  else
                    return 
                  end
                else
                  if (Vzo == 115) then
                    local jDG = 35360
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local _Mxe = z2I[Y8i]
                    local _Zko = (((ipi - 1)) * 50)
                    local _qSl = ((((P2J == 0)) and (((QUg - Y8i) - 1))) or P2J)
                    for _rH5 = 1, _qSl do
                      _Mxe[(_Zko + _rH5)] = z2I[(Y8i + _rH5)]
                    end
                  else
                    return 
                  end
                end
              end
            end
          else
            if (Vzo <= 116) then
              if (Vzo == 116) then
                local dA9 = 52969
                local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                for _rH5 = Y8i, (Y8i + P2J) do
                  z2I[_rH5] = nil
                end
              else
                return 
              end
            else
              if (Vzo <= 118) then
                if (Vzo <= 117) then
                  if (Vzo == 117) then
                    z2I[(QUg + 1)] = z2I[QUg]
                  else
                    return 
                  end
                else
                  if (Vzo == 118) then
                    local u40 = 60796
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = {z2I[P2J]}
                  else
                    return 
                  end
                end
              else
                if (Vzo == 119) then
                  local F4c = 52842
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  if (((z2I[P2J] < z2I[ipi])) ~= ((Y8i ~= 0))) then
                    hBV = ((hBV + 1) + 2)
                  end
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (Vzo <= 123) then
          if (Vzo <= 120) then
            if (Vzo == 120) then
              local _junk = (((hBV % 7)) + 3)
            else
              return 
            end
          else
            if (Vzo <= 122) then
              if (Vzo <= 121) then
                if (Vzo == 121) then
                  local okt = 28292
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = z2I[P2J][1]
                else
                  return 
                end
              else
                if (Vzo == 122) then
                  local nai = 11535
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local utl = Vxx[(ipi + 1)]
                  local vRm
                  if (utl and (utl[1] == 0)) then
                    vRm = MA3[utl[2]][utl[3]]
                  else
                    vRm = Bxi((ipi + 1), Kgq)
                  end
                  z2I[Y8i] = z2I[P2J][vRm]
                else
                  return 
                end
              end
            else
              if (Vzo == 123) then
                local qJq = 62537
                local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                hBV = (hBV + 2)
                local FNB = z2I[P2J]
                z2I[Y8i] = (FNB / z2I[ipi])
              else
                return 
              end
            end
          end
        else
          if (Vzo <= 126) then
            if (Vzo <= 124) then
              if (Vzo == 124) then
                z2I[55] = nil
              else
                return 
              end
            else
              if (Vzo <= 125) then
                if (Vzo == 125) then
                  z2I[61] = nil
                else
                  return 
                end
              else
                if (Vzo == 126) then
                  local FAH = 48071
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  k9M[(P2J + 1)][1] = z2I[Y8i]
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 127) then
              if (Vzo == 127) then
                local OES = 53703
                local Y8i = ((((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536)) - 32768)
                hBV = (hBV + 2)
                hBV = (hBV + Y8i)
              else
                return 
              end
            else
              if (Vzo <= 129) then
                if (Vzo <= 128) then
                  if (Vzo == 128) then
                    local xo6 = 50612
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = ((z2I[P2J] ~= 0))
                  else
                    return 
                  end
                else
                  if (Vzo == 129) then
                    z2I[61] = nil
                  else
                    return 
                  end
                end
              else
                if (Vzo == 131) then
                  z2I[16] = (((z2I[23] or 0)) + 1)
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (Vzo <= 144) then
        if (Vzo <= 136) then
          if (Vzo <= 132) then
            if (Vzo == 132) then
              local f1Y = 58408
              local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
              hBV = (hBV + 2)
              local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
              hBV = (hBV + 2)
              local _sX0 = dC6[1](TKI[(P2J + 1)], ((16 + P2J) + 1))
              local _LGQ = rR1[_sX0]
              local _nb = B6e(_LGQ)
              local _j6G = 0
              if _nb then
                _j6G = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
              end
              local _d7r = {}
              for _rH5 = 1, _j6G do
                local _aeZ = (((JWE * ((((buffer["readu8"](ShN, (hBV + 7)) - TAR)) % 256)))) % 256)
                hBV = (hBV + 1)
                if (((_aeZ == ecq(93, ecq(93, 106))) or (_aeZ == ecq(1, ecq(1, 59))))) then
                  local _HFA = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local _ker = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  _d7r[_rH5] = z2I[_HFA]
                else
                  local _HFA = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local _ker = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  _d7r[_rH5] = k9M[(_HFA + 1)]
                end
              end
              local _qbl = _LGQ
              z2I[Y8i] = function(...)
  return pOb(_qbl, _d7r, ...)
end
            else
              return 
            end
          else
            if (Vzo <= 134) then
              if (Vzo <= 133) then
                if (Vzo == 133) then
                  z2I[55] = nil
                else
                  return 
                end
              else
                if (Vzo == 134) then
                  local LRb = 24115
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i] = k9M[(P2J + 1)][1]
                else
                  return 
                end
              end
            else
              if (Vzo <= 135) then
                if (Vzo == 135) then
                  local _junk = z2I[50]
                  z2I[39] = _junk
                else
                  return 
                end
              else
                if (Vzo == 136) then
                  local FBo = 11079
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Ln1 = z2I[ipi]
                  z2I[Y8i] = (Ln1 * z2I[P2J])
                else
                  return 
                end
              end
            end
          end
        else
          if (Vzo <= 139) then
            if (Vzo <= 137) then
              if (Vzo == 137) then
                z2I[11] = (((z2I[36] or 0)) + 5)
              else
                return 
              end
            else
              if (Vzo <= 138) then
                if (Vzo == 138) then
                  local _junk = (((hBV % 7)) + 6)
                else
                  return 
                end
              else
                if (Vzo == 139) then
                  local kgP = 54906
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  if (((z2I[P2J] < z2I[ipi])) ~= ((Y8i ~= 0))) then
                    hBV = ((hBV + 1) + 2)
                  end
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 141) then
              if (Vzo <= 140) then
                if (Vzo == 140) then
                  local fQI = 28078
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  if (((z2I[P2J] <= z2I[ipi])) ~= ((Y8i ~= 0))) then
                    hBV = ((hBV + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (Vzo == 141) then
                  local OkR = 2805
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  z2I[Y8i][z2I[P2J]] = z2I[ipi]
                else
                  return 
                end
              end
            else
              if (Vzo <= 143) then
                if (Vzo <= 142) then
                  if (Vzo == 142) then
                    local p0e = 46047
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = b1G((z2I[P2J] % 4294967296), (z2I[ipi] % 4294967296))
                  else
                    return 
                  end
                else
                  if (Vzo == 143) then
                    z2I[24] = (((z2I[20] or 0)) + 6)
                  else
                    return 
                  end
                end
              else
                if (Vzo == 144) then
                  local nYo = 65486
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local S86 = Vxx[(ipi + 1)]
                  local vof
                  if (S86 and (S86[1] == 0)) then
                    vof = MA3[S86[2]][S86[3]]
                  else
                    vof = Bxi((ipi + 1), Kgq)
                  end
                  z2I[(Y8i + 1)] = z2I[P2J]
                  z2I[Y8i] = z2I[P2J][vof]
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (Vzo <= 155) then
          if (Vzo <= 150) then
            if (Vzo <= 148) then
              if (Vzo <= 146) then
                if (Vzo <= 145) then
                  if (Vzo == 145) then
                    local LcD = 31619
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = (not z2I[P2J])
                  else
                    return 
                  end
                else
                  if (Vzo == 146) then
                    local _junk = (((hBV % 7)) + 8)
                  else
                    return 
                  end
                end
              else
                if (Vzo <= 147) then
                  if (Vzo == 147) then
                    local QRf = 15034
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local baR = Vxx[(ipi + 1)]
                    local BLd
                    if (baR and (baR[1] == 0)) then
                      BLd = MA3[baR[2]][baR[3]]
                    else
                      BLd = Bxi((ipi + 1), Kgq)
                    end
                    local _o = z2I[P2J]
                    z2I[(Y8i + 1)] = _o
                    local _wKd = _o[BLd]
                    local _s95 = table["pack"](_wKd(_o))
                    z2I[Y8i] = _s95[1]
                  else
                    return 
                  end
                else
                  if (Vzo == 148) then
                    local lt8 = 32099
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = XaW(z2I[P2J], z2I[ipi])
                  else
                    return 
                  end
                end
              end
            else
              if (Vzo <= 149) then
                if (Vzo == 149) then
                  z2I[28] = nil
                else
                  return 
                end
              else
                if (Vzo == 150) then
                  z2I[(QUg + 1)] = z2I[QUg]
                else
                  return 
                end
              end
            end
          else
            if (Vzo <= 151) then
              if (Vzo == 151) then
                local _junk = z2I[11]
                z2I[31] = _junk
              else
                return 
              end
            else
              if (Vzo <= 152) then
                if (Vzo == 152) then
                  local qAC = 14450
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  if (((z2I[P2J] == z2I[ipi])) ~= ((Y8i ~= 0))) then
                    hBV = ((hBV + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (Vzo <= 153) then
                  if (Vzo == 153) then
                    z2I[20] = (z2I[28] or 0)
                  else
                    return 
                  end
                else
                  if (Vzo == 155) then
                    z2I[10] = nil
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (Vzo <= 160) then
            if (Vzo <= 157) then
              if (Vzo <= 156) then
                if (Vzo == 156) then
                  local Ped = 64215
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local _V4D = z2I[Y8i]
                  local _Mxe = (((_V4D ~= nil) and (_V4D ~= false)))
                  if (_Mxe ~= ((P2J ~= 0))) then
                    hBV = ((hBV + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (Vzo == 157) then
                  z2I[(QUg + 1)] = z2I[QUg]
                else
                  return 
                end
              end
            else
              if (Vzo <= 158) then
                if (Vzo == 158) then
                  z2I[(QUg + 1)] = z2I[QUg]
                else
                  return 
                end
              else
                if (Vzo <= 159) then
                  if (Vzo == 159) then
                    local U3G = 64538
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    z2I[Y8i] = (#(z2I[P2J]))
                  else
                    return 
                  end
                else
                  if (Vzo == 160) then
                    local wn7 = 26661
                    local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                    hBV = (hBV + 2)
                    local OT6 = z2I[ipi]
                    z2I[Y8i] = (OT6 + z2I[P2J])
                  else
                    return 
                  end
                end
              end
            end
          else
            if (Vzo <= 162) then
              if (Vzo <= 161) then
                if (Vzo == 161) then
                  local C8b = 53423
                  local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
                  hBV = (hBV + 2)
                  local WOl = z2I[P2J]
                  z2I[Y8i] = (WOl + z2I[ipi])
                else
                  return 
                end
              else
                if (Vzo == 162) then
                  local b3W = 35427
                  do

                  end
                else
                  return 
                end
              end
            else
              if (Vzo == 163) then
                local zT0 = 11446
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
  while true do
    if (hBV > (kyD - 8)) then
      return 
    end
    local dOS = buffer["readu8"](ShN, (hBV + 7))
    hBV = (hBV + 1)
    local w4R = (((JWE * ((((dOS - TAR)) % 256)))) % 256)
    if (D9N[(w4R + 1)] == 86) then
      local SlR = 44520
      local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
      hBV = (hBV + 2)
      local ipi = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
      hBV = (hBV + 2)
      local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
      hBV = (hBV + 2)
      local _wKd = z2I[Y8i]
      local _XZb
      if (P2J == 0) then
        _XZb = ((QUg - Y8i) - 1)
      else
        _XZb = (P2J - 1)
      end
      return _wKd(jR9(z2I, (Y8i + 1), (Y8i + _XZb)))
    else
      if (D9N[(w4R + 1)] == 130) then
        local iwX = 39489
        local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
        hBV = (hBV + 2)
        local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
        hBV = (hBV + 2)
        if (P2J == 0) then
          return jR9(z2I, Y8i, (QUg - 1))
        elseif (P2J == 1) then
          return 
        else
          return jR9(z2I, Y8i, ((Y8i + P2J) - 2))
        end
      else
        if (D9N[(w4R + 1)] == 154) then
          local rF8 = 47279
          local P2J = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
          hBV = (hBV + 2)
          local Y8i = (((((buffer["readu8"](ShN, (hBV + 7)) + (buffer["readu8"](ShN, (hBV + 8)) * 256)) - wqY((hBV - 1)))) % 65536))
          hBV = (hBV + 2)
          if (P2J == 0) then
            return jR9(z2I, Y8i, (QUg - 1))
          elseif (P2J == 1) then
            return 
          else
            return jR9(z2I, Y8i, ((Y8i + P2J) - 2))
          end
        else
          local Vzo = (D9N[(w4R + 1)] or 0)
          if (Vzo ~= 0) then
            EYE(Vzo)
          else
            return 
          end
        end
      end
    end
  end
end
    return pOb
  end
  local HC1 = {}
  local IXh = false
  local byi = function()
  local XaM = {166, 74, 64, 181, 99, 66, 251, 15, 62, 54, 70, 27, 251, 22, 123, 195}
  local Rbj = function(s)
  local v = 0
  for i = (#s), 1, (-1) do
    local h = ((((5467939 * i) + 12605720)) % 16777216)
    h = ((((h * 2654435) + 97)) % 16777216)
    h = (((h + math["floor"]((h / 8192)))) % 16777216)
    local k = (((XaM[((h % 16) + 1)] + (math["floor"]((h / 65536)) % 256))) % 256)
    v = ((v * 256) + (((string["byte"](s, i) - k)) % 256))
  end
  return v
end
  local CNb = function(u, v)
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
  local Iox = function()
  local gSV = buffer["create"](4)
  local rBH = buffer["readu32"]((function()
  local b = buffer["create"](4)
  buffer["writef32"](b, 0, 0.5)
  return b
end)(), 0)
  local HKU = (#tostring(16777216))
  local qbJ = (#string["rep"]("xy", 3))
  local g4O = (#tostring(123456789))
  local Ufd = ((((((rBH * 35) + (HKU * 92)) + (qbJ * 49)) + 118632)) % 16777216)
  Ufd = ((((Ufd * 2654435) + 97)) % 16777216)
  Ufd = (((Ufd + math["floor"]((Ufd / 8192)))) % 16777216)
  local rUG = ((((((qbJ * 94) + (g4O * 10)) + (rBH * 75)) + 10177853)) % 16777216)
  rUG = ((((rUG * 2654435) + 97)) % 16777216)
  rUG = (((rUG + math["floor"]((rUG / 8192)))) % 16777216)
  return Ufd, rUG
end
  local c6O = function()
  local cHW, yMl, wyP = pcall(Iox)
  if ((((cHW and (type(yMl) == "number")) and (yMl == yMl)) and (type(wyP) == "number")) and (wyP == wyP)) then
    return yMl, wyP
  end
  return 765278, 765279
end
  local vde = function(_k1, _k2, _m1, _m2)
  return (CNb(Rbj(_k1), _m1) + (CNb(Rbj(_k2), _m2) * 16777216))
end
  local F6U
  do
    local function _kkc(a, b)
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
    F6U = _kkc
  end
  local oP4 = (unpack or table["unpack"])
  local FII = (((getfenv and getfenv())) or _G)
  local khD
  local Tuu
  local a5g
  local BAf
  local TFo
  local udk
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
    khD = _ba
    Tuu = _bo
    udk = _bx
    a5g = function(a)
  return (4294967295 - ((a % 4294967296)))
end
    BAf = function(a, c)
  return (((a * ((2 ^ c)))) % 4294967296)
end
    TFo = function(a, c)
  return math["floor"]((a / ((2 ^ c))))
end
  end
  local function Jzz()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local FeZ = TE1cw(vde(" \224b\234\003/", "\152\008\242\234\003/", c6O()), vde("\177Y\206\234\003/", "\185\008\212\234\003/", c6O()), vde("x\194{\234\003/", "\195\211\248\234\003/", c6O()), vde("n\244\189\234\003/", ".3$\234\003/", c6O()))
    local Ndp = "%/yv!<);GnJ}xl|6ChHD8sq.2&F:LjNR5mb_Q>TkpcYWOw@V1{zAKd#uMa$r+,X3gPU(e?to=BSf*40IZ79Ei"
    local uET = {}
    for tww = 1, (#Ndp) do
      uET[string["byte"](Ndp, tww)] = (tww - 1)
    end
    local UOY = function(LHM)
  local YO3 = (#LHM)
  local EL0 = buffer["create"]((math["floor"](((YO3 * 4) / 5)) + 8))
  local ZL7 = 0
  local tww = 1
  while (tww <= YO3) do
    local TuI = ((YO3 - tww) + 1)
    if (TuI > 5) then
      TuI = 5
    end
    if (TuI < 2) then
      break
    end
    local OQ4 = 0
    for GUJ = 0, (TuI - 1) do
      OQ4 = ((OQ4 * 85) + uET[string["byte"](LHM, (tww + GUJ))])
    end
    for GUJ = TuI, 4 do
      OQ4 = ((OQ4 * 85) + 84)
    end
    local oWg = (TuI - 1)
    if (oWg >= 1) then
      buffer["writeu8"](EL0, ZL7, (math["floor"]((OQ4 / 16777216)) % 256))
      ZL7 = (ZL7 + 1)
    end
    if (oWg >= 2) then
      buffer["writeu8"](EL0, ZL7, (math["floor"]((OQ4 / 65536)) % 256))
      ZL7 = (ZL7 + 1)
    end
    if (oWg >= 3) then
      buffer["writeu8"](EL0, ZL7, (math["floor"]((OQ4 / 256)) % 256))
      ZL7 = (ZL7 + 1)
    end
    if (oWg >= 4) then
      buffer["writeu8"](EL0, ZL7, (OQ4 % 256))
      ZL7 = (ZL7 + 1)
    end
    tww = (tww + 5)
  end
  return buffer["readstring"](EL0, 0, ZL7)
end
    local DVE0 = {}
    DVE0[1] = F6U(125, F6U(125, 178))
    DVE0[2] = F6U(73, F6U(73, 208))
    DVE0[3] = F6U(242, F6U(242, 92))
    DVE0[4] = F6U(219, F6U(219, F6U(17, 11)))
    DVE0[5] = F6U(228, 238)
    local T2G = F6U(140, 56010)
    DVE0[6] = F6U(246, F6U(246, 73))
    local zH1 = F6U(102, F6U(102, F6U(75, 58041)))
    DVE0[7] = F6U(240, 74)
    DVE0[8] = F6U(75, F6U(75, 195))
    DVE0[9] = F6U(138, F6U(138, F6U(102, 7)))
    DVE0[10] = F6U(184, F6U(14, 222))
    DVE0[11] = F6U(62, 113)
    DVE0[12] = F6U(46, 192)
    local USk = F6U(60, F6U(60, F6U(95, 43686)))
    local Ywe0 = (#DVE0)
    setmetatable(DVE0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local Ot70 = {}
    Ot70[1] = F6U(166, F6U(164, 6))
    Ot70[2] = F6U(63, F6U(150, 212))
    local MhM = F6U(240, F6U(168, 60167))
    Ot70[3] = F6U(11, 83)
    Ot70[4] = F6U(200, F6U(205, 47))
    Ot70[5] = F6U(183, F6U(99, 193))
    Ot70[6] = F6U(83, 161)
    Ot70[7] = F6U(159, F6U(92, 138))
    Ot70[8] = F6U(204, F6U(204, F6U(177, 213)))
    local Qso = F6U(66, F6U(66, F6U(43, 40565)))
    Ot70[9] = F6U(87, F6U(87, F6U(206, 89)))
    Ot70[10] = F6U(24, F6U(143, 219))
    local EaY = F6U(187, F6U(187, F6U(209, 24370)))
    Ot70[11] = F6U(16, F6U(16, 93))
    Ot70[12] = F6U(133, F6U(133, F6U(244, 71)))
    local H60 = F6U(27, 42269)
    Ot70[13] = F6U(193, F6U(193, 92))
    Ot70[14] = F6U(142, F6U(142, F6U(238, 247)))
    local gxO = F6U(150, F6U(6, 58785))
    local kQ90 = (#Ot70)
    setmetatable(Ot70, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local DVE1 = {}
    DVE1[1] = F6U(238, 214)
    DVE1[2] = F6U(42, 3)
    local XLP = F6U(27, F6U(27, F6U(25, 54175)))
    DVE1[3] = F6U(120, F6U(120, F6U(144, 228)))
    local FLV = F6U(131, F6U(131, 7403))
    DVE1[4] = F6U(80, F6U(20, 71))
    local Ywe1 = (#DVE1)
    setmetatable(DVE1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local Ot71 = {}
    Ot71[1] = F6U(54, F6U(54, F6U(6, 171)))
    Ot71[2] = F6U(143, F6U(197, 8))
    Ot71[3] = F6U(189, 188)
    local OZf = F6U(171, 10858)
    Ot71[4] = F6U(241, F6U(189, 247))
    Ot71[5] = F6U(96, 77)
    Ot71[6] = F6U(191, F6U(69, 247))
    Ot71[7] = F6U(61, F6U(26, 130))
    Ot71[8] = F6U(82, 183)
    Ot71[9] = F6U(38, F6U(38, 86))
    local hmJ = F6U(137, F6U(137, F6U(159, 55103)))
    Ot71[10] = F6U(53, F6U(56, 119))
    Ot71[11] = F6U(96, F6U(96, 183))
    local kQ91 = (#Ot71)
    setmetatable(Ot71, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local AOp = {}
    AOp[1] = {}
    AOp[1][1] = ((F6U(4049235, FeZ[9](0, 3)) + (((F6U(15278938, FeZ[9](0, 4)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[1][2] = ((F6U(15084144, FeZ[9](0, 6)) + (((F6U(15279759, FeZ[9](0, 7)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[1][3] = ((F6U(14515962, FeZ[9](0, 9)) + (((F6U(15280529, FeZ[9](0, 10)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[1][5] = 32
    AOp[1][7] = ((F6U(12538687, FeZ[9](0, 21)) + (((F6U(15283609, FeZ[9](0, 22)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[1][8] = 3
    AOp[1][9] = ((F6U(6001825, FeZ[9](0, 27)) + (((F6U(15285079, FeZ[9](0, 28)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[1][12] = (((F6U(2275436, FeZ[9](0, 36)) + ((((math["huge"] > 1e+308) and 0) or 0)))))
    AOp[1][13] = 29
    AOp[1][15] = 4
    AOp[1][22] = 17
    AOp[1][24] = (((F6U(10709099, FeZ[9](0, 72)) + ((((math["huge"] > 1e+308) and 0) or 0)))))
    AOp[1][25] = (F6U(15297220, FeZ[9](0, 75)))
    AOp[1][29] = 8
    AOp[1][33] = "\174\201\243#,\205\234\254\184;iI%\147\182\002RB\185\221\220\142\007t:-6\243"
    AOp[1][35] = 33
    AOp[1][38] = 16
    AOp[1][42] = "\174\233\243S<\138\234/\184\154i9%b\198.R\210\185\205\220\222\007\020*\128"
    AOp[1][45] = ((F6U(159083, FeZ[9](0, 135)) + (((F6U(15313028, FeZ[9](0, 136)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[1][47] = (((F6U(8626626, FeZ[9](0, 141)) + ((((math["huge"] > 1e+308) and 0) or 0)))))
    AOp[1][50] = 1
    AOp[1][52] = ((F6U(15318037, FeZ[9](0, 156)) + (((F6U(15318295, FeZ[9](0, 157)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[1][54] = 77
    AOp[1][56] = 9
    AOp[1][57] = (((F6U(15271484, FeZ[9](0, 171)) + ((((math["huge"] > 1e+308) and 0) or 0)))))
    AOp[1][60] = 15
    AOp[2] = {}
    AOp[2][2] = 255
    AOp[2][6] = ((F6U(520589, FeZ[9](1, 18)) + (((F6U(15348444, FeZ[9](1, 19)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][10] = 18
    AOp[2][11] = 10
    AOp[2][12] = 11
    AOp[2][13] = ((F6U(2577557, FeZ[9](1, 39)) + (((F6U(15353609, FeZ[9](1, 40)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][14] = 7
    AOp[2][15] = 347
    AOp[2][23] = (((F6U(15002338, FeZ[9](1, 69)) + ((((math["huge"] > 1e+308) and 0) or 0)))))
    AOp[2][25] = (((((F6U(15362756, FeZ[9](1, 75)) + ((((math["huge"] > 1e+308) and 0) or 0))))) + 0.25))
    AOp[2][27] = ((F6U(11545233, FeZ[9](1, 81)) + (((F6U(15364502, FeZ[9](1, 82)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][29] = (((((F6U(15365840, FeZ[9](1, 87)) + ((((math["huge"] > 1e+308) and 0) or 0))))) + 0.8999999999999999))
    AOp[2][30] = (((((F6U(15366613, FeZ[9](1, 90)) + ((((math["huge"] > 1e+308) and 0) or 0))))) + 0.19999999999999996))
    AOp[2][33] = 5
    AOp[2][35] = ((F6U(15370467, FeZ[9](1, 105)) + (((F6U(15370596, FeZ[9](1, 106)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][37] = 1024
    AOp[2][39] = ((F6U(12361981, FeZ[9](1, 117)) + (((F6U(15373704, FeZ[9](1, 118)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][41] = ((F6U(12570528, FeZ[9](1, 123)) + (((F6U(15375267, FeZ[9](1, 124)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][42] = ((F6U(3855427, FeZ[9](1, 126)) + (((F6U(15375981, FeZ[9](1, 127)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][43] = 2
    AOp[2][44] = 46
    AOp[2][56] = ((F6U(9403532, FeZ[9](1, 168)) + (((F6U(15386914, FeZ[9](1, 169)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][58] = ((F6U(15388200, FeZ[9](1, 174)) + (((F6U(15388625, FeZ[9](1, 175)) + ((((math["huge"] > 1e+308) and 0) or 0)))) * 16777216)))
    AOp[2][62] = (((F6U(1327397, FeZ[9](1, 186)) + ((((math["huge"] > 1e+308) and 0) or 0)))))
    AOp[2][63] = 6
    AOp[2][68] = 23
    AOp[2][69] = 0
    AOp[2][71] = ((-(((F6U(15446754, FeZ[9](1, 213)) + ((((math["huge"] > 1e+308) and 0) or 0)))))))
    local JgP = {}
    JgP[1] = UOY("AL6YM=F")
    JgP[2] = UOY("tEgsGu0")
    JgP[3] = UOY(")KI&)5U")
    JgP[4] = UOY(";qi96N=")
    JgP[5] = UOY("(uv(*K+")
    JgP[6] = UOY("(J+gfu0")
    JgP[7] = UOY("1QI0A5}")
    JgP[8] = UOY("14@1Y")
    JgP[9] = UOY("n<n/m")
    JgP[10] = UOY("Wkt*1")
    JgP[11] = UOY("v=i|s{t<")
    JgP[12] = "\216\177\131"
    JgP[13] = UOY("x(H=J$+A")
    JgP[14] = "\1455Z"
    JgP[15] = UOY("!ESNbzZp")
    JgP[16] = "\200\160\129"
    JgP[17] = UOY("Zs=RXW:o%<")
    JgP[18] = "\152"
    JgP[19] = UOY("QRc/utdKJY")
    JgP[20] = "\020"
    JgP[21] = "I\149\189"
    JgP[22] = UOY("{mbY+.<WT")
    JgP[23] = "G\0194"
    JgP[24] = UOY("<ai)+s&s.")
    JgP[25] = "\204\025\191"
    JgP[26] = UOY("ALcS7q>RF")
    JgP[27] = UOY("$m.c1gs:")
    JgP[28] = UOY("$2?ry")
    JgP[29] = UOY("MK|fc12y")
    JgP[30] = UOY("T)apq")
    JgP[31] = "\135\158"
    JgP[32] = UOY(":j>l+D.0")
    JgP[33] = "\209"
    JgP[34] = UOY("/n$N1q2FS")
    JgP[35] = UOY("50(%d")
    JgP[36] = UOY(":saY=")
    JgP[37] = UOY(";/BMVJcz")
    JgP[38] = UOY("dnHM!{<K")
    JgP[39] = UOY("&ptlItZ:")
    JgP[40] = "\200\162"
    JgP[41] = UOY("I&p1K")
    JgP[42] = UOY("RBBWZ")
    JgP[43] = UOY("7Bz=1")
    JgP[44] = ""
    JgP[45] = UOY("zX|hDu!w")
    JgP[46] = UOY("kg#HmLXe")
    JgP[47] = UOY(">t,W.:TF")
    JgP[48] = "\1830\160"
    JgP[49] = UOY("0?+n0Hy3G")
    JgP[50] = UOY("4/99!ck")
    JgP[51] = UOY("96Xd#wF")
    JgP[52] = UOY("SPqahON")
    JgP[53] = UOY("VPwE8=7")
    JgP[54] = ",\173\243"
    JgP[55] = UOY("W;/J_Xa")
    JgP[56] = "8:\255"
    JgP[57] = UOY("uN42mvH")
    JgP[58] = UOY("xuc,R")
    JgP[59] = UOY("X|uPB")
    JgP[60] = UOY("!?}AA")
    JgP[61] = UOY("$Jc!gA3")
    JgP[62] = UOY("d2nvPaw")
    JgP[63] = UOY("8Cqb$|x")
    JgP[64] = UOY("c|4gJ")
    JgP[65] = "\012\162\137"
    JgP[66] = UOY("%Y97v{Z_")
    JgP[67] = "\208"
    JgP[68] = "\022\180"
    JgP[69] = UOY("rv&p3tWt")
    JgP[70] = UOY("5CotmSV")
    JgP[71] = "3\142"
    JgP[72] = "\146?"
    JgP[73] = UOY("/HCqQ6$A")
    JgP[74] = "\128"
    JgP[75] = UOY("&4f;d")
    JgP[76] = "\1618"
    JgP[77] = UOY("X<r})8R@")
    JgP[78] = UOY(";%aU:dy")
    JgP[79] = UOY(";uO+h$?")
    JgP[80] = UOY("q/9ZxMf")
    JgP[81] = UOY("ARASX")
    JgP[82] = "N\252"
    JgP[83] = "\226\030"
    JgP[84] = "\186"
    JgP[85] = UOY("jLzvVld0")
    JgP[86] = "\019\182i"
    JgP[87] = "\164St"
    JgP[88] = UOY("m(>Th")
    JgP[89] = UOY("xXO,SM8")
    JgP[90] = UOY("9HR_,")
    JgP[91] = UOY("s$Q)rQK7<")
    JgP[92] = UOY("o/LsMp@0q")
    JgP[93] = UOY("r.XJAH#<")
    JgP[94] = "\158\152"
    JgP[95] = UOY("<uyxNn.w$")
    JgP[96] = UOY("gs8U>e.mC")
    JgP[97] = UOY("yh5W9#qtF")
    JgP[98] = "\154"
    JgP[99] = UOY("_)I3<{9V")
    JgP[100] = UOY("SeLm}2|U")
    JgP[101] = UOY("=Xf|,")
    JgP[102] = UOY(":Y8UFAG")
    JgP[103] = UOY("@5x2q;gY")
    JgP[104] = "#;"
    JgP[105] = UOY("z;gWR/|j")
    JgP[106] = "\1721"
    JgP[107] = UOY("e86HY3J5")
    JgP[108] = UOY("b,.U,@a+6")
    JgP[109] = UOY("Iu68fg*hW")
    JgP[110] = UOY("YlxCE")
    JgP[111] = UOY("WFne_{;lP")
    JgP[112] = "n"
    JgP[113] = UOY("dV1Be")
    JgP[114] = UOY("8yrec,<")
    JgP[115] = UOY("Jay&=g%iA")
    JgP[116] = "\1273\t"
    JgP[117] = UOY("<BYE0Ak33%")
    JgP[118] = "\195\168\252"
    JgP[119] = UOY("562HGV7c")
    local Iyr = function(CgN, iW7)
  local fGT = ((((((CgN * 2654435) + (iW7 * 40503)) + (7556173 * 7919)) + 17)) % 16777216)
  fGT = ((((fGT * 2654435) + 97)) % 16777216)
  fGT = (((fGT + math["floor"]((fGT / 8192)))) % 16777216)
  return fGT
end
    for nUH = 1, 2 do
      setmetatable(AOp[nUH], {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    end
    setmetatable(AOp, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local lmH = {}
    do
      local iOG = UOY("GwLhfgM?Pvk6liFlRbHz?t#leOLS:JHw%pFSiVdV{CJG4.$AX!Zlq7T#jK2zL=wCev<!..rW%bFb/8O3Gh4yBgM0o!k6|Gjl$&2d?t#CeOMCissGj65fFPr1#9non.$AP!ZpzGN#j&)aL=QJ?vvTHDrO2s>b/TM1GD6f|gM?P<k6!0F|%K61S9X=EOEW1;.M*M$SiTd1{Y$3=.$+e2Zlq7:#jC%XLSP$!vvMN<rO0#Ub/8O1GhqAePFk/)VwjaA|%K61S93=FOLSm)H=np:SiVd4{6RA?.$AX!ZpzG:gdmm0jY<RtvNSm)r@derb/TM1GhR+?gMovkk6!7Fl$&)1?t#|DOLS:<HO(L&fFPMV,mc#82L8E)Zlcn}#jCvVj|3D?vGU3d+xMG?b/Ta)GhRUoU.Q+1k6!7Fl$&w+%X)RqOMCk).M4W9SiTzV{Y$3t.rx;AZlq7F#jC%Vj|3bBh6pSVrt:@:bLPP#Gq<(:gM0o!kCP<ylN9I@?t#leOMCAJmdUFofFPr1{Y(US.3XJAZl5yF#j&6zNkvmQvvTs!rt:gmz;6t}GO{3??|F!ek6!7Fl$&)1?o|OkOLS:<HO(L&f#;ZdUH.D_2L8E)y5/6;#jC)1j|3q=vvTH+rW%bFb/8OAG.T+pgM0o!kC@0llN9I@?t#lew&t#;>e0$ifFPr1zUi&1.$AP!ZpzVpSq7{.j|3q?vvMNNrW%p:WLcd4Gh(9zgM?P!k6!0&|%dh4tl<LSOG5X(HO*b&SiTzVMs5E).rx;BZlq7F#jC%Vj|3bB2sYh?rt:@:b/jzuGhqa??|2sHTftBdl$:yhtl<LSOGrZtHw%pFSiVM1zUi{M.$AP!Zpz<L#Q>?Nj|3bB&wPdBrt:@:b/jA%Ghqa?PFk/;k6zs6lN9IV?t#leOMCAJci))xfFPr1{Y(US.UY74Zl5yF#j&n1Nk!FXvvT2<rt:W:byhlMn|D8I;}XUIkY5<:C{Cg1?t#CeOMC?CW4E+HfFPr1{Y(U*.kt.9Zl5yF#jC)15+smZv;6$Trt:9kbLPPMG&4L3gM0o!kCJARlN9I@?t#l(OMHLrH=HWmfGFQO{6pae.$Ae<HJ,Yv#N(<,jY)WhvNSmxrA9j2b/jzVGhqa?0e=Q1T4witl$&w+|SnyUOMCk)H=HWpfGd#V{6pae.$+o<y5yFk#jCvVj|3D?v)nEL+xu%Tb/Ta%GhR+??|:R8k6!7Fl$&)1?=}|%OLS:<HO(L2f#nD!{6pat.$Ae<)V8aK#_zsqj|3,9R9xgGrt:@:b/jzKGhR+??|:p.k6!7Fl$&)1?=}|vOLS:)HO(L2fFPPz{6{,q.$+o<y5yV@#jCvVj|3Dtv!o}C+x#9>bLMrXG:b:4gM0o!k6!i:2K}#9?*tqpOMCaxH=HWYfnrja{6{3?.$+S)v/M4K#jCvVj|3S/bB/+hrt:@:bLMrgG:Ia9gay4<k6|<LHWJ80?t#D?OMh<.AZ7NWf#;e{{Y((%.YAJ.Zl5yF#j&x{mi1K8vvTs!rtLxOe,a9?GO{3?gi8ZsTiRO1lR;%@?t3q?{c/4wHO(R&fFPr{{h),..$AX!Zlq7F#MWa3g=x%nvNPN<rtQ@YmtEbBGhRaegM0S<O:hutlN99@tx7&tOvq:1HO(L&SiTV@{t/yf2/y4.Z&ulM#jbx1L=wD?Gt}DdrW%>FbLVd{G.81TPFkW8k6li0lN99@<S6<kO)1wzD|T3vSiVdr{6Ra?R)Z|:Z6t#")
      local rUU = 1
      local function WKd()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        local QnD = (((string["byte"](iOG, rUU) - FeZ[12](rUU, 108, 42))) % 256)
        rUU = (rUU + 1)
        return QnD
      end
      local function yyd()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        while (rUU <= (#iOG)) do
          local QnD = WKd()
          if (QnD == 0) then
            local bzF, jSf, qxL, moZ = WKd(), WKd(), WKd(), WKd()
            lmH[((#lmH) + 1)] = {0, (bzF + (jSf * 256)), (qxL + (moZ * 256))}
          else
            local qxL = (WKd() + (WKd() * 256))
            local moZ = {1}
            for EnQ = 1, qxL do
              local bzF, jSf = WKd(), WKd()
              local Nso, MZ8 = WKd(), WKd()
              local Zqo, ZTO = WKd(), WKd()
              local Crd, bXK = WKd(), WKd()
              local vg9, DMP = WKd(), WKd()
              moZ[(EnQ + 1)] = {(bzF + (jSf * 256)), (((Nso + (MZ8 * 256))) + (((Zqo + (ZTO * 256))) * 65536)), (Crd + (bXK * 256)), (vg9 + (DMP * 256))}
            end
            lmH[((#lmH) + 1)] = moZ
          end
        end
      end
      local V51 = pcall(yyd)
      if (not V51) then
        lmH = {}
      end
    end
    setmetatable(lmH, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local function tBU(adt, EbM, f6r)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local Sf8 = buffer["create"]((#adt))
      for nUH = 1, (#adt) do
        local ZCM = (nUH - 1)
        local UTd = string["byte"](adt, nUH)
        local nvW
        if (EbM == 1) then
          nvW = F6U(((((((math["floor"](((UTd) / 16)) + (((((UTd) * 16)) % 256)))) - ((((Ot70[((ZCM % kQ90) + 1)] + (((((ZCM * 494738) + 450532) + FeZ[11](f6r))) % 256)))) % 256))) % 256)), F6U(DVE0[((ZCM % Ywe0) + 1)], (((((ZCM * 396666) + 371945) + FeZ[10](f6r))) % 256)))
        elseif (EbM == 2) then
          nvW = F6U(((((((math["floor"](((UTd) / 32)) + (((((UTd) * 8)) % 256)))) - ((((Ot71[((ZCM % kQ91) + 1)] + (((((ZCM * 172778) + 816072) + FeZ[11](f6r))) % 256)))) % 256))) % 256)), F6U(DVE1[((ZCM % Ywe1) + 1)], (((((ZCM * 141747) + 786124) + FeZ[10](f6r))) % 256)))
        end
        buffer["writeu8"](Sf8, ZCM, nvW)
      end
      return buffer["readstring"](Sf8, 0, (#adt))
    end
    local YlV
    YlV = function(iW7, CgN)
  local yoi = lmH[iW7]
  if (not yoi) then
    return nil
  end
  if (yoi[1] == 0) then
    return AOp[yoi[2]][yoi[3]]
  end
  local fGT = Iyr(CgN, iW7)
  local W6s = {}
  for LPS = 2, (#yoi) do
    local Lpg = yoi[LPS]
    if (Lpg[1] == CgN) then
      for DGu = 0, (Lpg[3] - 1) do
        local BCw = ((Lpg[2] + DGu) + 1)
        W6s[((#W6s) + 1)] = tBU(JgP[BCw], ((((Lpg[4] + DGu)) % 2) + 1), fGT)
      end
    end
  end
  return table["concat"](W6s)
end
    local S2l = {}
    S2l[1] = F6U(156, 178)
    S2l[2] = F6U(129, F6U(129, 75))
    S2l[3] = F6U(89, 239)
    S2l[4] = F6U(173, F6U(207, 34))
    S2l[5] = F6U(106, F6U(106, F6U(2, 225)))
    local Wvr = F6U(80, 64423)
    S2l[6] = F6U(250, F6U(99, 249))
    S2l[7] = F6U(58, F6U(146, 204))
    local cs7 = F6U(84, F6U(29, 44186))
    local xY7 = (#S2l)
    setmetatable(S2l, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local nc7 = {}
    nc7[1] = F6U(214, 234)
    nc7[2] = F6U(176, F6U(220, 136))
    nc7[3] = F6U(62, 219)
    nc7[4] = F6U(37, F6U(93, 227))
    nc7[5] = F6U(226, F6U(9, 154))
    local A86 = (#nc7)
    setmetatable(nc7, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local ZFc = {}
    ZFc[1] = 0
    ZFc[2] = 2
    ZFc[3] = 4
    ZFc[4] = 6
    ZFc[5] = 8
    ZFc[6] = 10
    ZFc[7] = 12
    ZFc[8] = 14
    ZFc[9] = 16
    ZFc[10] = 18
    ZFc[11] = 20
    ZFc[12] = 22
    ZFc[13] = 24
    ZFc[14] = 26
    ZFc[15] = 28
    ZFc[16] = 30
    ZFc[17] = 32
    ZFc[18] = 34
    ZFc[19] = 36
    ZFc[20] = 38
    ZFc[21] = 40
    ZFc[22] = 42
    ZFc[23] = 44
    ZFc[24] = 46
    ZFc[25] = 48
    ZFc[26] = 50
    ZFc[27] = 52
    ZFc[28] = 54
    ZFc[29] = 56
    ZFc[30] = 58
    ZFc[31] = 60
    ZFc[32] = 62
    ZFc[33] = 64
    ZFc[34] = 66
    ZFc[35] = 68
    ZFc[36] = 70
    ZFc[37] = 72
    ZFc[38] = 74
    ZFc[39] = 76
    ZFc[40] = 78
    ZFc[41] = 80
    ZFc[42] = 82
    ZFc[43] = 84
    ZFc[44] = 86
    ZFc[45] = 88
    ZFc[46] = 90
    ZFc[47] = 92
    ZFc[48] = 94
    ZFc[49] = 96
    ZFc[50] = 98
    ZFc[51] = 100
    ZFc[52] = 102
    ZFc[53] = 104
    ZFc[54] = 106
    ZFc[55] = 108
    ZFc[56] = 110
    ZFc[57] = 112
    ZFc[58] = 114
    ZFc[59] = 116
    ZFc[60] = 118
    ZFc[61] = 120
    ZFc[62] = 122
    ZFc[63] = 124
    ZFc[64] = 126
    ZFc[65] = 128
    ZFc[66] = 130
    ZFc[67] = 132
    ZFc[68] = 134
    ZFc[69] = 136
    ZFc[70] = 138
    ZFc[71] = 140
    ZFc[72] = 142
    ZFc[73] = 144
    ZFc[74] = 146
    ZFc[75] = 148
    ZFc[76] = 150
    ZFc[77] = 152
    ZFc[78] = 154
    ZFc[79] = 156
    ZFc[80] = 158
    ZFc[81] = 160
    ZFc[82] = 162
    ZFc[83] = 164
    ZFc[84] = 166
    ZFc[85] = 168
    ZFc[86] = 170
    ZFc[87] = 172
    ZFc[88] = 174
    ZFc[89] = 176
    ZFc[90] = 178
    ZFc[91] = 180
    ZFc[92] = 182
    ZFc[93] = 184
    ZFc[94] = 186
    ZFc[95] = 188
    ZFc[96] = 190
    ZFc[97] = 192
    ZFc[98] = 194
    ZFc[99] = 196
    ZFc[100] = 198
    ZFc[101] = 200
    ZFc[102] = 202
    ZFc[103] = 204
    ZFc[104] = 206
    ZFc[105] = 208
    ZFc[106] = 210
    ZFc[107] = 212
    ZFc[108] = 214
    ZFc[109] = 216
    ZFc[110] = 218
    ZFc[111] = 220
    ZFc[112] = 222
    ZFc[113] = 224
    ZFc[114] = 226
    ZFc[115] = 228
    ZFc[116] = 230
    ZFc[117] = 232
    ZFc[118] = 234
    ZFc[119] = 236
    ZFc[120] = 238
    ZFc[121] = 240
    ZFc[122] = 242
    ZFc[123] = 244
    ZFc[124] = 246
    ZFc[125] = 248
    ZFc[126] = 250
    ZFc[127] = 252
    ZFc[128] = 254
    ZFc[129] = 1
    ZFc[130] = 3
    ZFc[131] = 5
    ZFc[132] = 7
    ZFc[133] = 9
    ZFc[134] = 11
    ZFc[135] = 13
    ZFc[136] = 15
    ZFc[137] = 17
    ZFc[138] = 19
    ZFc[139] = 21
    ZFc[140] = 23
    ZFc[141] = 25
    ZFc[142] = 27
    ZFc[143] = 29
    ZFc[144] = 31
    ZFc[145] = 33
    ZFc[146] = 35
    ZFc[147] = 37
    ZFc[148] = 39
    ZFc[149] = 41
    ZFc[150] = 43
    ZFc[151] = 45
    ZFc[152] = 47
    ZFc[153] = 49
    ZFc[154] = 51
    ZFc[155] = 53
    ZFc[156] = 55
    ZFc[157] = 57
    ZFc[158] = 59
    ZFc[159] = 61
    ZFc[160] = 63
    ZFc[161] = 65
    ZFc[162] = 67
    ZFc[163] = 69
    ZFc[164] = 71
    ZFc[165] = 73
    ZFc[166] = 75
    ZFc[167] = 77
    ZFc[168] = 79
    ZFc[169] = 81
    ZFc[170] = 83
    ZFc[171] = 85
    ZFc[172] = 87
    ZFc[173] = 89
    ZFc[174] = 91
    ZFc[175] = 93
    ZFc[176] = 95
    ZFc[177] = 97
    ZFc[178] = 99
    ZFc[179] = 101
    ZFc[180] = 103
    ZFc[181] = 105
    ZFc[182] = 107
    ZFc[183] = 109
    ZFc[184] = 111
    ZFc[185] = 113
    ZFc[186] = 115
    ZFc[187] = 117
    ZFc[188] = 119
    ZFc[189] = 121
    ZFc[190] = 123
    ZFc[191] = 125
    ZFc[192] = 127
    ZFc[193] = 129
    ZFc[194] = 131
    ZFc[195] = 133
    ZFc[196] = 135
    ZFc[197] = 137
    ZFc[198] = 139
    ZFc[199] = 141
    ZFc[200] = 143
    ZFc[201] = 145
    ZFc[202] = 147
    ZFc[203] = 149
    ZFc[204] = 151
    ZFc[205] = 153
    ZFc[206] = 155
    ZFc[207] = 157
    ZFc[208] = 159
    ZFc[209] = 161
    ZFc[210] = 163
    ZFc[211] = 165
    ZFc[212] = 167
    ZFc[213] = 169
    ZFc[214] = 171
    ZFc[215] = 173
    ZFc[216] = 175
    ZFc[217] = 177
    ZFc[218] = 179
    ZFc[219] = 181
    ZFc[220] = 183
    ZFc[221] = 185
    ZFc[222] = 187
    ZFc[223] = 189
    ZFc[224] = 191
    ZFc[225] = 193
    ZFc[226] = 195
    ZFc[227] = 197
    ZFc[228] = 199
    ZFc[229] = 201
    ZFc[230] = 203
    ZFc[231] = 205
    ZFc[232] = 207
    ZFc[233] = 209
    ZFc[234] = 211
    ZFc[235] = 213
    ZFc[236] = 215
    ZFc[237] = 217
    ZFc[238] = 219
    ZFc[239] = 221
    ZFc[240] = 223
    ZFc[241] = 225
    ZFc[242] = 227
    ZFc[243] = 229
    ZFc[244] = 231
    ZFc[245] = 233
    ZFc[246] = 235
    ZFc[247] = 237
    ZFc[248] = 239
    ZFc[249] = 241
    ZFc[250] = 243
    ZFc[251] = 245
    ZFc[252] = 247
    ZFc[253] = 249
    ZFc[254] = 251
    ZFc[255] = 253
    ZFc[256] = 255
    local wkk = {}
    local G0i = 7783476
    local a9F = UOY(("=Is&737q@F8!ehZ.0iqG_{aLb!y|MrcgCXu}oQXO:wnx{c8B$aWs*+or<wmx2aXNs@:ls7tnHc<jF0>&dY,{L2nA._f_6cUoEHyUYctcl2%#LO}N31vfK>#FJTjg$=1y#T+*|mK<k_0se/&MHv5B13NEN}sI.FA0R<:0n{pv+q#i!iY&u,)p+twNx;8>YnZ7z9#,Ikc$l|}(}%z5b78a3,=YBIsx<e:{MX{L1YHof4:wRK:S.ehDUmSaSVS:t>$.Mr(8Py!skrIMt0S{k8RyS9(}K$@Xyb##|}maLi,6=W@$=s{f>;ip{zd11P{{K|+jl?(1ETLBlr*kLE6NeiX1xyLoo=xwG;=I,@lj<x#Rf)XxR5(xs<LD9VkIiIwxFENmuI:K4DYP/*}Hl_W7WE1S7UsG20Q,OfAuUriu5#kyFy0*y9baW+v.+HFhKBDp}baa%vyXR!D!2>|rfRsnYM{i/cUY;S8H4jvG3C3y273C.:):!(uL/9Qs*Hwu(e0J$,Qhq*.PB<Mv|Tf0Dw&jg}V.adbS!lRjIRqO3;Psk>KrF8_ZrIdD*xyg}Bj@>2ZuuN72_B/5K:cr,_m?>7eF#@MA>wsb3?aoIF;VS(r=2h?1{Qlm<eRN}{PfV*8dNF(=|@%OYxLZTofG=;FV.mv.0D|Xp}Xuy;x+#tRh&7c:Q*ABr3ki.l|,>ewPs6q=QC:SD*B?1JBX:s8mlBIS%:=wjdfYT8lNGx}M!OZM*2Io0R2%xub;xv1N=msAx|G7JUia(3zt_7xLzT/.+DU?qD%84|RsO_gXH!v$m5pIl=TfUcitnt5jCMlk3r%BrUdJYd.c2HR+B.U1Tyy4CJKi*sS0dC$#%FVGC_,p|p(94Ikg|@OT_CC6bst<kg:RzA#XIH6d%mu!Qy_kW1EtKfigJ4*wknBa<+J45s={7j0rCwzZIDEvBp+qp{II8r8yq7%j.N<DEIWg>{n{dO0D5A+h3xh&v/)>qRFHuQe}_uVF!euM42eX7{lO*+4(7dm&}4mq0>Wf0rxf/cbIj8}#hz/I4mZi*kiI6I;ZskJAlA/|8##XCt#>{ay#zRk3iM$s(89i_=s9l/W,VCwtzj@Xk*pFO3l*}/o=?&)y%IGbjeWBg,Mn7$v$&bW9HgOfzBFa(PTByZzgz);;*Mzlw6Fnw81JwpxJn|p?)SWtXPmgw+n,lmCilFTcXC#u_9)J_$1?nYjqp5mCeHTQUZaETp)LCR/)o{H>(<Fo3Vd,dp5|ZY7SPw1,#g@zeu/UJIL+{o!o{_&sHh{7E}nm;Sfa%sqw4q;Dv}V9JShO(L{*:%y,d?bSh};VQTzqxf34}2?RiwNGw:!RIG8dfWLs#5}JRBwx#>peoOf)2RJ3&1wT/?d.QWx#VQhMwl?lq7#{k>_yP,jsX.QWZfI$lS6z<=:J@V<$ns9lMy#.3fL5<KR#|@HJXm_HNUen}>@LPP*2+ZOtk)ib_ndt_1@i%Nf}FKH4V7DB%rlEX*mKk?mUHe5lV5)txvPu5,=ru6MJd=l}pYYQS&yHkyg|3evXLoEfy%Q|0QZ_uY1fC$AJkl02p_pmYHDLUkPnr$5Bq%j;Et!5.Xo!h.QMiN!/)Y$+zdV&oSB5q{}gGS({5AsbYH|b?Jy0Rx|jnFJBm/zC*{w>1AYeXyY}XDfNe2vff.jpm(a{)RsP|zF>cPZmuyko?u$RKkUOv%6d8b_*SONc<Cm=In5a<J.8CxpHR)q@Ae|BDQyv#uFCC{(pb,dr5}Y1sXVKGoF6k+KDV>RD,M.BKU#METkvs!JzyxVl**,zyJkx@IM2rSIIH,QdMN(9)$(y!lnB=0.uysbpGyT;kA:8oWX#zSKn<R#&!s*SZ@:yMhu:&IzL8KgN<K)sVh9{h=2X?q?Yx:1ecv!eJVpsK%(qXxGFPnr{|jcvc*(&,Nb8GcY&?B$kSLL0N}E/E?):jJgO!X7,rvhbE<_wpRC+87YT<ALzNN9m6k{*cog{HM06&x>JhtPmXZTEIqV{_)f!<p@vO%Tl!d!>c%Z?@p}Jvdhxa5L4+pVMHi{G#/pNxK8I{fXW0XhM)6woMHY3eZTitXNT=ero0q%3nmA<?ySEubjf}}wL0<z.KdPhe38&SUmpgV*mwUP>0(rB}va,5N}4Cn%qPFw5Y5}47=ymx07wd).Ma!*OeF:MZ8Bke8x*9.A0F4lmP8#hW=N,FxpyzJ7mn@bGExzH}R}@NgEoYmP/g!Mdjp&lV%.o<JAh+Nnn>x#6h_%):9Te.*W?>OO8s>O+KwSbhy#I1GElBs}sXpv*WeMxIv(SWLY%_6%=nN*afW9!5XsT;:f)7=:w)M1rgg2=;FN*eF_%pBR|#fJ.z;;7aoF+(&G,lDZbG8o5TC|G!W}og_Jqs<E3%QAo@yE(/0xGFJg6ZHhEo)HD*x$kT:!7<;v.Z;2fr,}+e|e8vUdQCHNRw/}7:yHlqB(XuJ;t)saJ>TiG6Nju;6Cg,sTnc6dRZm&N6mlsGv#F,j):6e(Vvqv>15I9%6jXI?Je$n/dh8oDlyt.4#BoHE*3|Rum?yUVD)XlnR)mB_%gPx4Gc+a=U<tP6qI%&;>adBQwQhk8G}Ck:$*a@taVeRu?;A5h<X%U:hsLtA0f<XX$w{y(y%,C:plwO1xDxiVB(phVPynXwx<KUHacv{@A%%3mkM0S_f/>n,Q_|a7vse+J#yd%_R)Mb|i9@R5y{kaN@cyQKS#sjHx+#jYxdoJS,sx5$2j;R}9T)9/7tV43Mv@LdT@5=Bg7oZ.1B8MX<TX1.UjP;odhU5Oiw7_b%jDd1Pc+#Sx;k_Q}=8=r*tg&x.LB/R0Lf!HSvT,CNV|%DQI7HvuO,,Gns=9.+Ro)Re%QU!:!1}m.*v8W*q?|<ISAOU=e*X+MspM8FjmB:r)kGj9q+;gfg(4=&D>(=h=egwTsuJ%HqRj/pv8gwU5cZI=O(9cM@PT4<OAtOSz>A)5hY#21v2F3(k>iSn3G%IMI,|pwP}@>k?.6*|!W>M,L&gK)74((.d@t&@8Q,+F}HCWU*#grd;*&|5=.C&H30PTyQyDxi}<|$oQT=vp0X|1geGYQR:D5gG_hd@ni+=Z&,8tTu/kZGt:vewu66OS,Y4ko,PXnm<RLRz3NQIh_gSvo<WaWZ;MV)da+Rh6QazB%sTS<q;M@f,ZZkps:4sOFM<7v3yH{q=n%>0g6=QtP!g=9sm&2**z:SAbtw&q5u&s0fMe6AZ%/QWf*Z!aqy(s%CukDX9!YcG81H:wa=X*fsy?g8+qlQ!G$$7Q(P;0)Oq)&+xP7%S+DUZS,EEneq}&@8nu*ZXz@agxc;&.hyZn=z5Q<R0.xF/R|Fd<*;ytuxxi+gQF>a<k539|hq5g?4DWv3RsTVQr&Nj3$}5oU+8{)huW4LqgnQ?e8H9Dca91@3H8)R(T|anUCGxXY#rSu2)ztug/.GPeh?(7T!OZ|W_im}sL@LlWI/H80rv|w?E}}yY@oGXN$Q9swkB@7(C4OVef}jXql;IxMr!7/k{eb<w0H1h/Do}OZ;lPnm8*aqopA!axETK35X)Qey!5neDrUy;!Yw?p+}4@lw>wF=o4o5RF7@SSGhz?hmi!<4Z$#%&zZ|}J,v}Aj(1}N#$!p)3}R>EL7_QKF7L3@tA|2(G0Y#1?cBd!u<J,72ABvL@;@LNaMdi*AUgnuG<=M#3*t4IS+vI?VHI4NZ@cSqN2<%KneLtHpc,*F?q;3CIJp4zlu7)ZEGbXF66+n+KhDsvOsrHZV;))o>GBm@FSALphFB8M|W4aYO/k(tYm79!q/H,2vTN)wlhUdn&n8hS94$7Golf>q1**)B11Ah5ZJNk@QV(D8b*1PAz%PD/U;Z.*=gEMg$(}*KiPp!EeQTvy@B5aB<BGa7!8GPVuHzKwZJe9brJHeVnF}r51&$%Up*=d0:bjBgxPUP!<_GbjH=B<LTj94yKC31QPKyLxY%a@)0Pm@y!0ht=56u{Fp$)yZ)Ga5/wQ%R7JZVyd8Xe<IVQSdU}y$A,ZIrceVhc=l7YYX>l2<eSRyx7L;H$gd@T:n=BFh{;ZHkksMY}xjmy=2sEvCdx&H_EbSayPy_2M3G5R>bl<jH6VGvtWs#|pBCI.OTu2dHtql!0LmzM$N.|q<okiK" .. ("Rs3ZnGYIp{#k5GGt53_@8V|#F1trFGh6/UjM?%bTUmJ.t%43y!}nkwoS&XDPfoIXOXEMMo8Ma{:!Z?}m7!@CRy<l+oCYX>d6cT<lik2mH<jaM*,UL(1)SUHFou,E$b.;1:UiWKfAt{blXTk:(byD=z#k5sC+X5dU&qq++Y+rphJ<1B{v/!n!Oa4u/J,k,#)Ijt_DjZVoz5CmKh+0j}GnhR{$(&/=HG/_fzm+62Q(2ZGvx>xdtFwp)54q:to1&am>c0;kCpGvOXAZ_xr)$.mPXkJG@yCTGefEEkzh>Uz51zu+hpODa_l6VjN;)/>u=Kg3wgB>x)h%L.B/|4lut?KLJ<!p@I@l0TUFwh=m>)DNV&qSQahu<*}:_FxMbfFr*2{fadjKw*{4abPf}4a3.p)5Y0W|3>gFoU@EHVb}Z+Vrvcr29:HM=D3y%vZMmhc:U6U|Q5{sFg:pW$f@jTzl,8RVy2hGyW7w}t+UU*I#/f8Qrt6z0)hhz43pm!9H?WExJb+<>Ds4?kX_)2#qg5)I?n001PUAmvQ*tlcY6ILH84$MGVfC.jC2/_n3KJ:WDD(%a/XF*SACJA%Rds3Ma%t+EG2/DUbLWnmwepJb|}jdi3>}FeY?s5a9esCRgoV%m3s$zlm.Pi>Jp$W39mCUIi/sM}lmjZ254@PzNa4,c)1Khgo/UU?!b6LcGCCfC*HX3Tw/gi3Ejg9k:%5Wihx:+<PZD}4A!0WxxZ)iWv?sz>gCTLzq#=m2UfQva|xa%,f?hQrSH/FQt85MloK7Ay!VjqY4w1sdr_1%1tI@S$WHh+Oim.{68soeVPR/qpqV>f!)4#PyJg,PILOOICEAQz?U6(bWp1u|:#gfUpkAt&_c+4EM<T2SmeC@B;NN3#N/g|$HlSuJdxe1rm43PdknQn35GUM),BHslU76Kr/s3;Hdj3NJYPWNf8U&Z8x80(&c}0xa?@Slri_p/2?1_r+bt!PJylBbsyg4)|r!*eu|lCI/hAAMfgg_d0iFhnBbPdUt5A8a5hv?D<kx.&#&c&lK<JlY}Y3n}bU}UomJ.Ys3}Arz1/s3iN:|p0P+nD,HESeUWbW*QL%CVof;4e>@g/gy/txPMQK|Mj2Mjc*10lFMkUapG%LiSUbb$blC/aBXx$J7JJ6K5f|?i,aS<G*M:),NQcsINkqPRzcU&U<8Si&n.tbY7Ve!OI|)BgsV5bVzA)It8fg*XzXx19|)PXAQ*:=yth2Yr7MS4TyXao$*9@lnKPDP=Ar8b<yPXIhn8F=R/JHm<Zrt3)B3xz>.y3Uh##.x}7BT/F+?+xfz+oM6$|Ef%MP_#.xt/pXD#M!po:Jb#8E_7|5)@uOfQgC>_|qbTW8&PFA}:uP+e)mU}Z)x61Xc&veDJJr7B3>/9Hu_.tFd>tgQqV8_bTlADxQ7:VW;b_dT2*rTDj<ld=9EU?yP?5F}_OO2kd(NTv>(#1m_DlT0Lh,uM%hzqN:Q#NM8GDx)n8;7G3,iyt2I(KVYX5{a:FPn,>gpLa})Edn%sKSTo!lwjUsF!.D_=wzXCRL!JYv7{|}#o{(.KMJ8}Q#!h}Vtcnt(deSjQS$$D|5DYq<LKm?DXuaFb:QlMRY8|rbGAzw}JMYnN3y}uF4;VXQ7Y=4E,WBPTc$,dr_b>jhk8OWzt=@b9B|I>a@Y2eW<37(;}9Sxu5*P2*@7Ex2n%.vD3jdr|;u9RBjZzAJ|kg59,H3Z;j28=8yu$dPy+_%UPduK{h6_8wGT9Nj=X5:)P=K$.Cs:JBHmPDY)cDy&Nbuy=uGhGnJ_nYs%)WAyAssA#}|p5l06<(>_K)%m48xz.yVBpJu7P:F$R.k,8@rym,a=UL+qg5|/s>)wwPCX6,VP(q0!K0luTwOF#,lEFnN;Dm_I7IT75c9w)BDc!4agSK==wVhP)W{N@E$bIVA,fDlXM0.j&I9kJ2SFS&|/rT@O_l$aLa_Q<Jew<LI)W4sN{Pr},@=WL>9$tG3w5b@jXId5_F*eZflOcS}}$8+hnLrNIqPN!);rI:mlkWJ!M>iQQUQw(c3/K2Zof)xF*NddccztvY8r;>I&.aFNYDmb)2:U#Z=cWgp1IyH4*C+6)_(c&&7lqg8lbr$co+3Qym3g.hd+rNaBA.8,:sX@$hn7q+,_r9!@)%3AZBj,Cb|AhuJFH=Dqs;(r#>qC&9,he{7}c*n:hYq!fG2Hj2g7;T=nWf{8ajRNlUBww_|@DHbw5FR7FD8F:zglGD*D|m4>}aPs;h(pk|g=b(;0k>ZgL;@womF#bMsghK!svSCua1*&irmOoUIJ?aYpqqqlG=2#wBAWvs(AlTn<I2=xIU?Zey..H>NY&T9ase:>@*lS!cvg=;Un+u.pXvy4AJY/u<5iy?CPY;vi&?zqy2V3H+v|8w;8#z1JKjpegr=AWW2<x4w=JOC|*|re6glh6wf52(*eI(4?zP)iWFM4iH0OX0$j&Ssu83SN4p&jl/d<Umroy/.nniJkXmT,5lhPr!/mRE|Vb|Vu#6l2J?7DyYeCw&rAx=<Ou8%*+x+E_|i:gOiR@<sgq/hm$Y6$Hf?po_PH;G3*U4kS?Qn6a?GU%_ow0@Ww2uGJPdDfPC5C2JUNlhXlgm/_3(f7AD{k@U{phmIWrg?1USRnk?kaYQAkT/ObE*$9V&>_e>}a*k8PfiiSP)je6U2.bm;pZx!p&w.)WHTyrU$vj#*_hQA&/r},r3?MFRWlWYM_CqK}8)lHj*!;o%T|=#i4tQtF!9H3$Kz0_3Y6A>E@(znjAJD?EmNQ*?mxebZNDed/VwGeQQ5!6C6+fUh_x.1Zq,lmH|vHD!PB$M@LJNS&Mli2bJuX(H#J:g<4lKec</ItK8wY.$7%d7}C*o:Pv*Iam1OxdhvPZJhXcZoBa:n&eX8z_*g6|FUZ5o..%9QP(+U6HRbkix8p?30;c951z7&C}gF$j(/,/|bdA%I(qFyFIm}zgi@Mu1u/xlX+?IB&A_7hvFGK9SjuF|;U|JV+rpAIP.3<)cnohRN_SrSXPg|6=0$09?XOWk8Wo{{)KwwY26.aT,C94q%A+69(|5(>a0nag/hi59n5daAdfXoWms$N43M8&_lOZ)7X+2$QYvu19;iXTgKFGo?@Vqh+%J#Ik?{Aw7Q&FI/?SZ;lfI2$5f.d,0u.IBDmF{WbDrtIT8.(nD7i6dMvgXSm5|d6<Z/C(j%{oIr7w}H5wF@|ki6afF_0@XXCH5lGnbmk>uM&lJ!sNjCD)WmI6q$)>1K(miuyzp#ZF7BCFlFuq0OMAV5B84<+X>R}D(e_A:>a&(KNYN&8_T5|zZ$#LW.#RC0o:IDlz60QI,Q#yiE&Izx#38q5,B(p4XAJgJ+eGN@4:JFc8>oE>d.)D?C.=6;#@+*x9XS9v0j<6.aO4#$MH4*ZeerQon5ygZ>3X(x}76r%piTfMU6?&W|0TQp0_$VtR(#a9,l>wWR7+0e)p<3.C04=naWnk(L?rlJ+sa!j7a)+/QERVIPZbZ#pr?cZp>.bdHjV28CMszTJh}eYw7Np&)?dzNQPR1RD5QrW&=d1}=e6r%=LC?4_iuHglKKr96X}ra306A2a*sviw3%Y53JZ<fl%u|o7&_$+tw=0&)Ml,6kA|6fO+1gx*W<J8lW6+)VM6=5=mf#spSU9WX>*fo=;*0Z$W0a$HjJ,k@:hD0vS_@Es2Cse>yok(oq2J8PhYfC$,X_:iTJWKnm6ia{V?k#k3wkY<zf;B;ddz)r:F4$CD/fC&irX6J#VmfQ#xg}nZ(8tr+qL@OAmT.OD,r!))!R)qK$l%!vd7_2i.%S7UfR%:ShQX5tYtY43yARQ/0KA:1Uljp5?!plHh%ucj@L)*jjbdSir.8yv/L)@9?vNr#oE>eqg6u!fgHeTd9}&U0+l<xzI=/sS+D>AkV+=CgL;ElR|H@L)G0e}Hf(bhpTkYLfrC,{:963U8So8&6SGr}_Nx)W.I9Hq*P6I4)d/9)p51cQqc:>3V@;b%rc1_fAZwzN&,31*HRpa8%q_HB@7l=}v!|MzEUVr6z{4$jOLYI+w!.nX;ajASHrGbBXHSGAahlv2(4YUuXA|0zj=REp6X?JCFg9x_eWUx3JZn)c=$:BWX7_dOJ6,>aizvX8h@JfVR+{$K_jp" .. "mBrkftH_.RjP*!HV%SaQ,Z))&f+zyM=q9?uMvutiZZ,_:pz03O!3H:=Ji=7(N3Fg&oKP_QNYqQ@loBJt#>}>xTQVHY/a#g95vo$_Zcs:f0oW&#o#?h/c:5_1ku>!k*<b2Xrpk.#P*0$%rB)<@>h8>=4y|.)KVd,M;E5YuRZb_t2wR0pB#Yoix0i#g>W@|v.Uh,}h!|a5x7YzWW#<I&f&r5s#We:zLxM#EaGjk4VQ#B10G(=;x{qbwxt+V3aI{{Zr:y{zGWNeKIGWk?EOc&DpEQ+dUNZ:T/>?r9pk4d6v3==_m}=$q=P?_:93,h<g0/v#aaB)*0NtK+3xSo!N2/;8C&7mD>Fm$f}/aN+8kdaS}Sb+hq:vLBL{,3}/uZQ?cRMavb?ivW2|)@o9+(as%&6@BrDV27?5&qvYp7RyGHaoxSzj&kdVRDb5Ef|eFb|cnB)K=bGvWwQReGJT0Z#S%,PF=21a!UJh6O6M7yqhb(tDWDbBm$Tb)82%2c)M.K2Qv6I)dhVT*/?P3*1Ikg%t///:8nqw@84L/J7QpEaXBJPuXsnMXaqe4U5F@B0{!u=1KK11wZXbR_8$+Oc>a)MThKMD<{8|K*{rqQ%pYhr21#u&sw:/JfaL<f1;lk%=gLZ:Q?S=oDbhu=jb{*}kkIZMfhqZyNR!px7!zvG8zRB(/)<64sxOKYD9v4G(4|t|eyA#fgpS(e<e=>5<J?JD/Em:1gh")))
    wkk[1] = {["srr"] = F6U(50, F6U(50, 49366)), ["tAK"] = F6U(183, F6U(183, F6U(237, 15634056))), ["d5h"] = F6U(7, F6U(55, 3349375)), ["YyU"] = (function()
  local SkD = {}
  SkD[1] = F6U(210, 12075072)
  SkD[2] = F6U(119, F6U(119, 10564143))
  SkD[3] = F6U(80, F6U(232, 9093443))
  SkD[4] = F6U(224, 7582590)
  SkD[5] = F6U(251, F6U(251, 6112105))
  SkD[6] = F6U(195, 4601287)
  SkD[7] = F6U(239, 3090009)
  SkD[8] = F6U(47, 1619524)
  SkD[9] = F6U(240, 108785)
  return SkD
end)(), ["bT7"] = F6U(243, 1837056), ["TT8"] = F6U(247, F6U(105, 42758)), ["wC0"] = F6U(52, 14163627), ["Wie"] = F6U(184, F6U(83, 367701)), ["P7A"] = F6U(117, F6U(94, 39323))}
    wkk[2] = {["d5h"] = F6U(205, F6U(205, F6U(104, 3350335))), ["Wie"] = F6U(163, 367644), ["wC0"] = F6U(149, F6U(149, F6U(207, 14163591))), ["VzA"] = F6U(158, F6U(158, 42)), ["YyU"] = (function()
  local PXH = {}
  return PXH
end)(), ["TSp"] = F6U(110, 90), ["bT7"] = F6U(150, F6U(150, F6U(214, 1838248))), ["tAK"] = F6U(109, F6U(109, 15633983)), ["v0D"] = F6U(17, F6U(17, 23880))}
    wkk[3] = {["d5h"] = F6U(111, 3350413), ["wC0"] = F6U(59, 14163574), ["tAK"] = F6U(14, F6U(21, 15634122)), ["MUd"] = {}, ["bT7"] = F6U(149, F6U(149, 1838225)), ["ELM"] = F6U(215, F6U(238, 228)), ["Wie"] = F6U(238, 367698), ["CqL"] = true, ["nAH"] = {}, ["YyU"] = (function()
  local ohi = {}
  return ohi
end)()}
    wkk[4] = {["d5h"] = F6U(223, F6U(223, 3350120)), ["YyU"] = (function()
  local Bd7 = {}
  return Bd7
end)(), ["wC0"] = F6U(45, F6U(45, F6U(199, 14163705))), ["bT7"] = F6U(217, F6U(217, 1838214)), ["tAK"] = F6U(248, 15633939), ["poj"] = F6U(30, F6U(30, 16477)), ["y9h"] = true, ["Wie"] = F6U(240, F6U(54, 367739))}
    wkk[5] = {["wC0"] = F6U(198, F6U(168, 14163589)), ["Wie"] = F6U(127, 367813), ["LXx"] = F6U(231, 9205), ["tAK"] = F6U(31, F6U(53, 15634087)), ["cfq"] = {40}, ["bpG"] = F6U(203, F6U(203, 136)), ["YyU"] = (function()
  local BDF = {}
  BDF[1] = F6U(250, F6U(250, F6U(17, 12075143)))
  return BDF
end)(), ["FA7"] = {91, 18, 64}, ["SIE"] = {196}, ["d5h"] = F6U(130, F6U(130, F6U(48, 3350251))), ["bT7"] = F6U(150, F6U(198, 1838276))}
    wkk[6] = {["tAj"] = true, ["tAK"] = F6U(218, 15634045), ["Wie"] = F6U(184, 367619), ["hLX"] = F6U(115, F6U(8, 40488)), ["YyU"] = (function()
  local Gx4 = {}
  return Gx4
end)(), ["Y3f"] = true, ["bT7"] = F6U(40, F6U(40, F6U(3, 1837059))), ["WUE"] = F6U(199, F6U(199, 17157)), ["d5h"] = F6U(253, F6U(253, 3349852)), ["wC0"] = F6U(172, F6U(172, F6U(191, 14163691))), ["Buk"] = F6U(241, 8042)}
    wkk[7] = {["Lxu"] = F6U(28, F6U(121, 175)), ["w6u"] = F6U(98, F6U(98, F6U(100, 130))), ["YyU"] = (function()
  local pRx = {}
  pRx[1] = F6U(159, F6U(159, F6U(171, 12075059)))
  return pRx
end)(), ["aVw"] = F6U(108, F6U(108, F6U(247, 30586))), ["bT7"] = F6U(134, F6U(43, 1838137)), ["pAl"] = {12, 96, 208}, ["d5h"] = F6U(188, F6U(188, F6U(246, 3346759))), ["vlk"] = {41, 32, 215}, ["Wie"] = F6U(151, F6U(255, 367824)), ["tAK"] = F6U(125, F6U(250, 15634174)), ["wC0"] = F6U(115, 14163571)}
    wkk[8] = {["bT7"] = F6U(25, F6U(25, 1839080)), ["d5h"] = F6U(230, F6U(230, 3346482)), ["wC0"] = F6U(171, 14163630), ["rFA"] = false, ["YyU"] = (function()
  local cnH = {}
  cnH[1] = F6U(27, F6U(27, 12075161))
  cnH[2] = F6U(63, F6U(124, 10564197))
  cnH[3] = F6U(184, F6U(184, F6U(216, 9093420)))
  cnH[4] = F6U(144, F6U(144, F6U(68, 7582675)))
  cnH[5] = F6U(201, F6U(142, 6112036))
  return cnH
end)(), ["h0D"] = F6U(251, F6U(107, 54965)), ["Wie"] = F6U(73, 367856), ["tAK"] = F6U(216, F6U(216, F6U(40, 15633979)))}
    wkk[9] = {["YyU"] = (function()
  local FoU = {}
  return FoU
end)(), ["Wie"] = F6U(64, F6U(64, 367798)), ["CR5"] = F6U(85, F6U(79, 47)), ["bT7"] = F6U(16, 1838298), ["aXa"] = {24, 160}, ["DHR"] = {201, 192}, ["tAK"] = F6U(48, F6U(48, 15633973)), ["wC0"] = F6U(245, F6U(92, 14163551)), ["d5h"] = F6U(252, F6U(58, 3347721)), ["uHP"] = {85, 231}}
    wkk[10] = {["wC0"] = F6U(239, 14163532), ["C3c"] = F6U(231, 2110), ["tAK"] = F6U(144, F6U(140, 15634131)), ["Wer"] = false, ["YyU"] = (function()
  local sVs = {}
  return sVs
end)(), ["Hkb"] = F6U(60, F6U(60, 26)), ["Wie"] = F6U(35, F6U(35, F6U(28, 367787))), ["ip7"] = F6U(224, F6U(208, 97)), ["bT7"] = F6U(21, F6U(21, 1838280)), ["d5h"] = F6U(24, F6U(172, 3347802))}
    wkk[11] = {["YyU"] = (function()
  local uRS = {}
  return uRS
end)(), ["Wie"] = F6U(73, F6U(73, 367796)), ["wC0"] = F6U(101, 14163607), ["SE4"] = {140}, ["bT7"] = F6U(27, F6U(194, 1838209)), ["zxF"] = F6U(16, F6U(16, 106)), ["U7b"] = F6U(47, F6U(47, 104)), ["tAK"] = F6U(126, F6U(156, 15634065)), ["d5h"] = F6U(146, F6U(146, 3347851))}
    wkk[12] = {["vrM"] = F6U(70, F6U(70, 27412)), ["bT7"] = F6U(206, 1838086), ["d5h"] = F6U(13, 3347509), ["wC0"] = F6U(223, 14163552), ["sRb"] = true, ["Wie"] = F6U(253, 367688), ["tAK"] = F6U(238, F6U(238, F6U(186, 15634095))), ["yZH"] = F6U(203, F6U(12, 72)), ["rvM"] = {}, ["YoW"] = F6U(89, F6U(89, F6U(157, 33944))), ["YyU"] = (function()
  local cH2 = {}
  return cH2
end)()}
    wkk[13] = {["YyU"] = (function()
  local fG4 = {}
  return fG4
end)(), ["tAK"] = F6U(42, F6U(251, 15634174)), ["Wie"] = F6U(25, F6U(25, 367794)), ["wga"] = {73, 231, 29}, ["bT7"] = F6U(197, F6U(197, F6U(116, 1838209))), ["eUu"] = {7}, ["wC0"] = F6U(113, F6U(113, F6U(172, 14163652))), ["cY0"] = F6U(9, 148), ["zJX"] = {183, 120}, ["d5h"] = F6U(69, 3347600)}
    wkk[14] = {["DtG"] = F6U(230, F6U(150, 4945)), ["YyU"] = (function()
  local jH8 = {}
  jH8[1] = F6U(11, 12075156)
  return jH8
end)(), ["eDN"] = F6U(139, F6U(139, F6U(237, 29706))), ["wC0"] = F6U(126, F6U(126, F6U(164, 14163657))), ["Xdh"] = true, ["d5h"] = F6U(239, F6U(239, F6U(193, 3347510))), ["Wie"] = F6U(91, 367848), ["tAK"] = F6U(118, 15634103), ["bT7"] = F6U(249, F6U(249, F6U(70, 1838290)))}
    wkk[15] = {["wC0"] = F6U(69, F6U(69, 14163678)), ["d5h"] = F6U(187, F6U(187, F6U(246, 3345294))), ["YyU"] = (function()
  local C3B = {}
  return C3B
end)(), ["tAK"] = F6U(21, 15634062), ["jh0"] = false, ["orE"] = F6U(220, F6U(49, 29064)), ["Wie"] = F6U(62, F6U(62, 367792)), ["bT7"] = F6U(173, F6U(173, F6U(222, 1837496))), ["k3i"] = false, ["ruH"] = F6U(199, F6U(199, F6U(32, 9984))), ["Zv5"] = {}}
    wkk[16] = {["Wie"] = F6U(36, F6U(205, 367704)), ["d5h"] = F6U(94, 3346133), ["tAK"] = F6U(235, F6U(34, 15634036)), ["zvq"] = {251, 190, 52}, ["YyU"] = (function()
  local BWQ = {}
  BWQ[1] = F6U(255, F6U(15, 12075121))
  return BWQ
end)(), ["bT7"] = F6U(84, F6U(131, 1838145)), ["Et9"] = F6U(33, 18), ["L9b"] = true, ["ifh"] = F6U(36, F6U(36, 47575)), ["wC0"] = F6U(174, F6U(174, F6U(83, 14163672)))}
    wkk[17] = {["Wie"] = F6U(81, F6U(36, 367835)), ["hpA"] = F6U(225, F6U(225, F6U(77, 23369))), ["wC0"] = F6U(250, F6U(100, 14163689)), ["oBn"] = false, ["dLN"] = F6U(154, F6U(154, 53619)), ["bT7"] = F6U(2, 1838622), ["YyU"] = (function()
  local GOQ = {}
  return GOQ
end)(), ["dtx"] = false, ["x3T"] = F6U(126, F6U(126, F6U(72, 72))), ["tAK"] = F6U(222, F6U(222, 15634007)), ["d5h"] = F6U(10, F6U(10, 3345678))}
    wkk[18] = {["K3p"] = F6U(147, F6U(147, 127)), ["MDL"] = false, ["bT7"] = F6U(204, F6U(204, F6U(194, 1838164))), ["tAK"] = F6U(29, 15634036), ["d5h"] = F6U(116, F6U(116, 3342967)), ["Wie"] = F6U(108, 367811), ["wC0"] = F6U(35, F6U(35, F6U(174, 14163598))), ["lwT"] = F6U(39, 127), ["nUt"] = F6U(162, F6U(159, 49482)), ["YyU"] = (function()
  local eeA = {}
  eeA[1] = F6U(252, F6U(59, 12075076))
  return eeA
end)(), ["zuC"] = F6U(3, 57491), ["PaA"] = false}
    wkk[19] = {["Bb2"] = F6U(120, F6U(120, 153)), ["bT7"] = F6U(63, F6U(63, F6U(120, 1838187))), ["Wie"] = F6U(239, F6U(62, 367741)), ["d5h"] = F6U(97, 3343003), ["tAK"] = F6U(147, 15634064), ["aFT"] = true, ["wC0"] = F6U(85, F6U(85, 14163493)), ["Igt"] = F6U(155, F6U(155, 136)), ["YyU"] = (function()
  local k3k = {}
  return k3k
end)(), ["p6F"] = F6U(13, F6U(145, 2298))}
    wkk[20] = {["tAK"] = F6U(223, F6U(223, 15633957)), ["aci"] = F6U(152, F6U(152, 16073)), ["V9K"] = {206}, ["bT7"] = F6U(130, 1838099), ["XGC"] = false, ["Wie"] = F6U(156, F6U(156, F6U(222, 367731))), ["YyU"] = (function()
  local oFh = {}
  return oFh
end)(), ["wC0"] = F6U(68, 14163666), ["vuh"] = F6U(226, F6U(60, 1203)), ["d5h"] = F6U(153, 3342715), ["GsM"] = false, ["VHe"] = {92, 14, 15}}
    setmetatable(wkk, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local Ji7 = "\000\000&\127\000\134\000H2p\000OG7W\000iR\000n\031\000z\000b\000N\021\000\000\000\000\\6\000\000\000\000\000)\130\000I\022\000\000~{q-\000\000v\008\000\000\000\028f\135_]\000T\000C\000\000LV\000\000\000.\000\000?Z\000\020\000\132\001\0008\000\129\000\000\000\000/\000@\006Y;\000\000\137\000\015#\000\024k\000\000E\000U\000\r\000*u\"\131\136\023(!A0\n\000\000c\000\000\000\0173\000\000\000`\000'\000\025\000\000\030\000\000<\000:\000\000\000\000\019\027x\000\000\133\000j\004a^\000\000\000\011\012Q\139\000m\000\000\140\026,B d\000%\016\029\000\000K5\000\000\000\000\000\018\000F\000S4\000\000\000>h\000\000\000\000[\003rg\000\000\128\000\000\000w\000+\005J\t1|tlo\000X\000\0009\000\000y\014D\138=\000\000\000s}e\000P\000\000M$\002\007"
    return {FeZ, AOp, lmH, YlV, wkk, S2l, xY7, nc7, A86, a9F, G0i, Ji7, ZFc, 165, 6967, 7132, 6951, 21, 128, 2, 270499, 82722, 251010, 886812, 3, 0, 2, 20}
  end
  local function mWh(FeZ, AOp, lmH, YlV, wkk, S2l, xY7, nc7, A86, a9F, G0i, Ji7, ZFc, Qsr, Lao, UJl, NxX, xJa, gHV, EKO, Xaw, H1O, DBF, ew3, PgR, Yj2, gQ6, vhl)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local KbY = function(s, alpha, _cZaibF, _byxCQe)
  local _NqYVjiara = {}
  local _uFoBMuyNk = 0
  for _, cp in utf8["codes"](alpha) do
    _uFoBMuyNk = (_uFoBMuyNk + 1)
    _NqYVjiara[cp] = (_uFoBMuyNk - 1)
  end
  local _ZyuJW = {}
  local _ggLBCL = 0
  for _, cp in utf8["codes"](s) do
    _ggLBCL = (_ggLBCL + 1)
    _ZyuJW[_ggLBCL] = cp
  end
  local _qQJoK = buffer["create"](_ggLBCL)
  local _ZsFcDnP = 0
  local _JuamciuP = 1
  while (_JuamciuP <= _ggLBCL) do
    local _zxmaMQzFs = ((_ggLBCL - _JuamciuP) + 1)
    if (_zxmaMQzFs > 5) then
      _zxmaMQzFs = 5
    end
    if (_zxmaMQzFs < 2) then
      break
    end
    local _xHTyV = 0
    for _lfvHTPV = 0, (_zxmaMQzFs - 1) do
      _xHTyV = ((_xHTyV * 85) + _NqYVjiara[_ZyuJW[(_JuamciuP + _lfvHTPV)]])
    end
    for _lfvHTPV = _zxmaMQzFs, 4 do
      _xHTyV = ((_xHTyV * 85) + 84)
    end
    local _wdFVLjf = (_zxmaMQzFs - 1)
    if (_wdFVLjf >= 1) then
      _ZsFcDnP = (_ZsFcDnP + 1)
      local _mKaCjQjo = (math["floor"]((_xHTyV / (bit32["bxor"](16778499, 1283)))) % 256)
      buffer["writeu8"](_qQJoK, (_ZsFcDnP - 1), bit32["bxor"](_mKaCjQjo, (((_cZaibF + (((_ZsFcDnP - 1)) * _byxCQe))) % 256)))
    end
    if (_wdFVLjf >= 2) then
      _ZsFcDnP = (_ZsFcDnP + 1)
      local _mKaCjQjo = (math["floor"]((_xHTyV / 65536)) % 256)
      buffer["writeu8"](_qQJoK, (_ZsFcDnP - 1), bit32["bxor"](_mKaCjQjo, (((_cZaibF + (((_ZsFcDnP - 1)) * _byxCQe))) % 256)))
    end
    if (_wdFVLjf >= 3) then
      _ZsFcDnP = (_ZsFcDnP + 1)
      local _mKaCjQjo = (math["floor"]((_xHTyV / 256)) % 256)
      buffer["writeu8"](_qQJoK, (_ZsFcDnP - 1), bit32["bxor"](_mKaCjQjo, (((_cZaibF + (((_ZsFcDnP - 1)) * _byxCQe))) % 256)))
    end
    if (_wdFVLjf >= 4) then
      _ZsFcDnP = (_ZsFcDnP + 1)
      local _mKaCjQjo = (_xHTyV % 256)
      buffer["writeu8"](_qQJoK, (_ZsFcDnP - 1), bit32["bxor"](_mKaCjQjo, (((_cZaibF + (((_ZsFcDnP - 1)) * _byxCQe))) % 256)))
    end
    _JuamciuP = (_JuamciuP + 5)
  end
  return buffer["readstring"](_qQJoK, 0, _ZsFcDnP)
end
    local FTu = function(_ruKovtc, _JQQQtAwUD)
  local _UexJx = {["_ruKovtc"] = _ruKovtc, ["_JQQQtAwUD"] = _JQQQtAwUD, ["_AZDYLbidt"] = 0, ["_iuNpWReC"] = 0, ["_ZYPML"] = 4294967295}
  return _UexJx
end
    local JpI = function(_AfLghe)
  local _mKaCjQjo
  if (_AfLghe["_AZDYLbidt"] < _AfLghe["_JQQQtAwUD"]) then
    _mKaCjQjo = buffer["readu8"](_AfLghe["_ruKovtc"], _AfLghe["_AZDYLbidt"])
  else
    _mKaCjQjo = 0
  end
  _AfLghe["_AZDYLbidt"] = (_AfLghe["_AZDYLbidt"] + 1)
  return _mKaCjQjo
end
    local Ybt = function(_AfLghe)
  if (_AfLghe["_ZYPML"] < (bit32["bxor"](16785894, 8678))) then
    _AfLghe["_ZYPML"] = bit32["lshift"](_AfLghe["_ZYPML"], 8)
    _AfLghe["_iuNpWReC"] = bit32["bor"](bit32["lshift"](_AfLghe["_iuNpWReC"], 8), JpI(_AfLghe))
  end
end
    local LhY = function(_AfLghe, probs, _uFoBMuyNk)
  local _AZDYLbidt = probs[_uFoBMuyNk]
  local _bdBie = (bit32["rshift"](_AfLghe["_ZYPML"], 11) * _AZDYLbidt)
  local _xYoTCyif
  if (_AfLghe["_iuNpWReC"] < _bdBie) then
    _AfLghe["_ZYPML"] = _bdBie
    probs[_uFoBMuyNk] = (_AZDYLbidt + bit32["rshift"]((2048 - _AZDYLbidt), 5))
    _xYoTCyif = 0
  else
    _AfLghe["_ZYPML"] = (_AfLghe["_ZYPML"] - _bdBie)
    _AfLghe["_iuNpWReC"] = (_AfLghe["_iuNpWReC"] - _bdBie)
    probs[_uFoBMuyNk] = (_AZDYLbidt - bit32["rshift"](_AZDYLbidt, 5))
    _xYoTCyif = 1
  end
  Ybt(_AfLghe)
  return _xYoTCyif
end
    local nEo = function(_AfLghe, nbits)
  local _LVMyNE = 0
  for _ = 1, nbits do
    _AfLghe["_ZYPML"] = bit32["rshift"](_AfLghe["_ZYPML"], 1)
    local _WkyyCfTUH
    if (_AfLghe["_iuNpWReC"] >= _AfLghe["_ZYPML"]) then
      _AfLghe["_iuNpWReC"] = (_AfLghe["_iuNpWReC"] - _AfLghe["_ZYPML"])
      _WkyyCfTUH = 1
    else
      _WkyyCfTUH = 0
    end
    _LVMyNE = ((_LVMyNE * 2) + _WkyyCfTUH)
    Ybt(_AfLghe)
  end
  return _LVMyNE
end
    local C15 = function(_AfLghe, probs, _GCUrM, nbits)
  local _PdLnVEj = 1
  for _ = 1, nbits do
    _PdLnVEj = ((_PdLnVEj * 2) + LhY(_AfLghe, probs, (_GCUrM + _PdLnVEj)))
  end
  return (_PdLnVEj - bit32["lshift"](1, nbits))
end
    local EPV = function(_AfLghe, probs, _GCUrM, nbits)
  local _PdLnVEj = 1
  local _LVMyNE = 0
  for _uFoBMuyNk = 0, (nbits - 1) do
    local _mKaCjQjo = LhY(_AfLghe, probs, (_GCUrM + _PdLnVEj))
    _PdLnVEj = ((_PdLnVEj * 2) + _mKaCjQjo)
    _LVMyNE = (_LVMyNE + bit32["lshift"](_mKaCjQjo, _uFoBMuyNk))
  end
  return _LVMyNE
end
    local lac = function(_mliWFTPH, _qgoGrG, _ewSNDa, _QDGMV, _DZPZf)
  local HWE = (bit32["bxor"](51907, 52931))
  local lii = (bit32["bxor"](45751, 45495))
  local _SJGUe = buffer["fromstring"](_mliWFTPH)
  local _Cawkrs = (#_mliWFTPH)
  local _AfLghe = FTu(_SJGUe, _Cawkrs)
  JpI(_AfLghe)
  for _ = 1, 4 do
    _AfLghe["_iuNpWReC"] = bit32["bor"](bit32["lshift"](_AfLghe["_iuNpWReC"], 8), JpI(_AfLghe))
  end
  local _Hdiqq = bit32["lshift"](1, _DZPZf)
  local _okrJGEem = (_Hdiqq - 1)
  local _QhOSskmec = (bit32["lshift"](1, _QDGMV) - 1)
  local _CIrkwD, _vsTrPOp = {}, {}
  for s = 0, 11 do
    _CIrkwD[s] = {}
    _vsTrPOp[s] = {}
    for _AZDYLbidt = 0, (_Hdiqq - 1) do
      _CIrkwD[s][_AZDYLbidt] = HWE
      _vsTrPOp[s][_AZDYLbidt] = HWE
    end
  end
  local _tERHJ, _SKbjxV, _NLUKVP, _kxlue = {}, {}, {}, {}
  for s = 0, 11 do
    _tERHJ[s] = HWE
    _SKbjxV[s] = HWE
    _NLUKVP[s] = HWE
    _kxlue[s] = HWE
  end
  local _ZEabDs = {}
  for _uFoBMuyNk = 0, 3 do
    _ZEabDs[_uFoBMuyNk] = {}
    for _lfvHTPV = 0, 64 do
      _ZEabDs[_uFoBMuyNk][_lfvHTPV] = HWE
    end
  end
  local _rveOOj = {}
  for _uFoBMuyNk = 0, 114 do
    _rveOOj[_uFoBMuyNk] = HWE
  end
  local _cZZjaBTe = {}
  for _uFoBMuyNk = 0, 16 do
    _cZZjaBTe[_uFoBMuyNk] = HWE
  end
  local function newLenDec()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local _eSVgQMEO = {["choice"] = {HWE, HWE}, ["low"] = {}, ["mid"] = {}, ["high"] = {}}
    for _AZDYLbidt = 0, (_Hdiqq - 1) do
      _eSVgQMEO["low"][_AZDYLbidt] = {}
      _eSVgQMEO["mid"][_AZDYLbidt] = {}
      for _uFoBMuyNk = 0, 8 do
        _eSVgQMEO["low"][_AZDYLbidt][_uFoBMuyNk] = HWE
        _eSVgQMEO["mid"][_AZDYLbidt][_uFoBMuyNk] = HWE
      end
    end
    for _uFoBMuyNk = 0, 256 do
      _eSVgQMEO["high"][_uFoBMuyNk] = HWE
    end
    return _eSVgQMEO
  end
  local function decodeLen(_eSVgQMEO, _CBbCD)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    if (LhY(_AfLghe, _eSVgQMEO["choice"], 1) == 0) then
      return C15(_AfLghe, _eSVgQMEO["low"][_CBbCD], 0, 3)
    end
    if (LhY(_AfLghe, _eSVgQMEO["choice"], 2) == 0) then
      return (8 + C15(_AfLghe, _eSVgQMEO["mid"][_CBbCD], 0, 3))
    end
    return (16 + C15(_AfLghe, _eSVgQMEO["high"], 0, 8))
  end
  local _ENFYuzTb = newLenDec()
  local _eSzJol = newLenDec()
  local _izhuiqZLg = {}
  local _blImgZ = bit32["lshift"](lii, (_ewSNDa + _QDGMV))
  for _uFoBMuyNk = 0, _blImgZ do
    _izhuiqZLg[_uFoBMuyNk] = HWE
  end
  local _KnpomkbgM = 0
  local _qjhEPxSmk, _FVgmG, _HZbPm, _dkFyLwO = 0, 0, 0, 0
  local _qQJoK = buffer["create"]((((_qgoGrG > 0) and _qgoGrG) or 1))
  local _yPLILX = 0
  while (_yPLILX < _qgoGrG) do
    local _CBbCD = (_yPLILX % _Hdiqq)
    if (LhY(_AfLghe, _CIrkwD[_KnpomkbgM], _CBbCD) == 0) then
      local _tMCtT = 0
      if (_yPLILX > 0) then
        _tMCtT = buffer["readu8"](_qQJoK, (_yPLILX - 1))
      end
      local _ECPmcNj = (bit32["lshift"](bit32["band"](_yPLILX, _QhOSskmec), _ewSNDa) + bit32["rshift"](_tMCtT, (8 - _ewSNDa)))
      local _GCUrM = (_ECPmcNj * lii)
      local _PdLnVEj = 1
      if (_KnpomkbgM < 7) then
        while (_PdLnVEj < 256) do
          _PdLnVEj = ((_PdLnVEj * 2) + LhY(_AfLghe, _izhuiqZLg, (_GCUrM + _PdLnVEj)))
        end
      else
        local _vzSPu = buffer["readu8"](_qQJoK, ((_yPLILX - _qjhEPxSmk) - 1))
        while (_PdLnVEj < 256) do
          _vzSPu = bit32["band"]((_vzSPu * 2), 511)
          local _GymILfTFI = bit32["band"](bit32["rshift"](_vzSPu, 8), 1)
          local _mKaCjQjo = LhY(_AfLghe, _izhuiqZLg, ((_GCUrM + bit32["lshift"]((1 + _GymILfTFI), 8)) + _PdLnVEj))
          _PdLnVEj = ((_PdLnVEj * 2) + _mKaCjQjo)
          if (_GymILfTFI ~= _mKaCjQjo) then
            while (_PdLnVEj < 256) do
              _PdLnVEj = ((_PdLnVEj * 2) + LhY(_AfLghe, _izhuiqZLg, (_GCUrM + _PdLnVEj)))
            end
            break
          end
        end
      end
      buffer["writeu8"](_qQJoK, _yPLILX, (_PdLnVEj % 256))
      _yPLILX = (_yPLILX + 1)
      if (_KnpomkbgM < 4) then
        _KnpomkbgM = 0
      elseif (_KnpomkbgM < 10) then
        _KnpomkbgM = (_KnpomkbgM - 3)
      else
        _KnpomkbgM = (_KnpomkbgM - 6)
      end
    else
      local _QzBUgVpc
      if (LhY(_AfLghe, _tERHJ, _KnpomkbgM) == 1) then
        if (LhY(_AfLghe, _SKbjxV, _KnpomkbgM) == 0) then
          if (LhY(_AfLghe, _vsTrPOp[_KnpomkbgM], _CBbCD) == 0) then
            _KnpomkbgM = ((((_KnpomkbgM < 7)) and 9) or 11)
            buffer["writeu8"](_qQJoK, _yPLILX, buffer["readu8"](_qQJoK, ((_yPLILX - _qjhEPxSmk) - 1)))
            _yPLILX = (_yPLILX + 1)
            _QzBUgVpc = (-1)
          end
        else
          local _SVFeiM
          if (LhY(_AfLghe, _NLUKVP, _KnpomkbgM) == 0) then
            _SVFeiM = _FVgmG
          else
            if (LhY(_AfLghe, _kxlue, _KnpomkbgM) == 0) then
              _SVFeiM = _HZbPm
            else
              _SVFeiM = _dkFyLwO
              _dkFyLwO = _HZbPm
            end
            _HZbPm = _FVgmG
          end
          _FVgmG = _qjhEPxSmk
          _qjhEPxSmk = _SVFeiM
        end
        if (_QzBUgVpc ~= (-1)) then
          _QzBUgVpc = (decodeLen(_eSzJol, _CBbCD) + 2)
          _KnpomkbgM = ((((_KnpomkbgM < 7)) and 8) or 11)
        end
      else
        _dkFyLwO, _HZbPm, _FVgmG = _HZbPm, _FVgmG, _qjhEPxSmk
        _QzBUgVpc = (decodeLen(_ENFYuzTb, _CBbCD) + 2)
        _KnpomkbgM = ((((_KnpomkbgM < 7)) and 7) or 10)
        local _cufXuY = (_QzBUgVpc - 2)
        if (_cufXuY > 3) then
          _cufXuY = 3
        end
        local _eznpBJs = C15(_AfLghe, _ZEabDs[_cufXuY], 0, 6)
        if (_eznpBJs < 4) then
          _qjhEPxSmk = _eznpBJs
        else
          local _DkWyBjbcA = (bit32["rshift"](_eznpBJs, 1) - 1)
          _qjhEPxSmk = bit32["lshift"](bit32["bor"](2, bit32["band"](_eznpBJs, 1)), _DkWyBjbcA)
          if (_eznpBJs < 14) then
            _qjhEPxSmk = (_qjhEPxSmk + EPV(_AfLghe, _rveOOj, (_qjhEPxSmk - _eznpBJs), _DkWyBjbcA))
          else
            _qjhEPxSmk = (_qjhEPxSmk + bit32["lshift"](nEo(_AfLghe, (_DkWyBjbcA - 4)), 4))
            _qjhEPxSmk = (_qjhEPxSmk + EPV(_AfLghe, _cZZjaBTe, 0, 4))
          end
        end
      end
      if (_QzBUgVpc ~= (-1)) then
        for _ = 1, _QzBUgVpc do
          if (_yPLILX >= _qgoGrG) then
            break
          end
          buffer["writeu8"](_qQJoK, _yPLILX, buffer["readu8"](_qQJoK, ((_yPLILX - _qjhEPxSmk) - 1)))
          _yPLILX = (_yPLILX + 1)
        end
      end
    end
  end
  return _qQJoK
end
    local cQD = function(_rZuOhYM, _oIvYuIj, maskKey, maskStep, _qgoGrG, _ewSNDa, _QDGMV, _DZPZf)
  return lac(KbY(_rZuOhYM, _oIvYuIj, maskKey, maskStep), _qgoGrG, _ewSNDa, _QDGMV, _DZPZf)
end
    local XjT_unp
    local XjT_done
    local function XjT_rb(i)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((string["byte"](a9F, (i + 1)) - FeZ[3](i))) % 256)
    end
    local function XjT_pm(pos)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      return (((((pos * 131) + (G0i * 17)) + 73)) % 256)
    end
    local function XjT_dec()
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      if XjT_done then
        return XjT_unp
      end
      XjT_done = true
      local XjT_buf = buffer["create"](Lao)
      local XjT_dl = (Qsr - 3)
      local XjT_m = 7
      for XjT_i = 0, (XjT_dl - 1) do
        XjT_m = ((((((XjT_m * 131) + string["byte"](a9F, (XjT_i + 1))) + (XjT_i * 7)) + (FeZ[3](XjT_i) * 31))) % 1000003)
      end
      local XjT_t = ((string["byte"](a9F, (XjT_dl + 1)) + (string["byte"](a9F, (XjT_dl + 2)) * 256)) + (string["byte"](a9F, (XjT_dl + 3)) * 65536))
      if (XjT_t ~= XjT_m) then
        return nil
      end
      local XjT_n = (XjT_rb(12) + (XjT_rb(13) * 256))
      if ((XjT_n < 1) or ((25 + (XjT_n * 14)) > Qsr)) then
        return nil
      end
      local XjT_hp = (14 + (XjT_n * 14))
      if ((XjT_hp + 8) ~= XjT_dl) then
        return nil
      end
      local XjT_h = 0
      for XjT_i = 1, XjT_n do
        local XjT_e = (14 + (((XjT_i - 1)) * 14))
        local XjT_f = {}
        local XjT_o = XjT_e
        for XjT_k = 1, 4 do
          local XjT_id = XjT_rb(((8 + XjT_k) - 1))
          local XjT_w = ((((XjT_id == 1)) and 2) or 4)
          local XjT_v = (XjT_rb(XjT_o) + (XjT_rb((XjT_o + 1)) * 256))
          if (XjT_w == 4) then
            XjT_v = ((XjT_v + (XjT_rb((XjT_o + 2)) * 65536)) + (XjT_rb((XjT_o + 3)) * 16777216))
          end
          XjT_f[XjT_id] = XjT_v
          XjT_o = (XjT_o + XjT_w)
        end
        local XjT_st = (XjT_f[0] - 1)
        local XjT_ln = XjT_f[1]
        local XjT_of = XjT_f[2]
        local XjT_wt = XjT_f[3]
        if (((((XjT_st < 0) or (XjT_ln < 1)) or (XjT_of < Qsr)) or ((XjT_of + XjT_ln) > UJl)) or ((XjT_st + XjT_ln) > Lao)) then
          return nil
        end
        local XjT_d = 7
        for XjT_j = 0, (XjT_ln - 1) do
          local XjT_x = (XjT_st + XjT_j)
          local XjT_v = (((string["byte"](a9F, ((XjT_of + XjT_j) + 1)) - FeZ[4](XjT_i, XjT_h, XjT_x, XjT_ln))) % 256)
          XjT_v = (((ZFc[(XjT_v + 1)] - FeZ[8](XjT_x, nc7, A86, DBF, ew3))) % 256)
          XjT_v = F6U(XjT_v, FeZ[7](XjT_x, S2l, xY7, Xaw, H1O))
          XjT_v = F6U(XjT_v, FeZ[13](XjT_x, xJa))
          buffer["writeu8"](XjT_buf, XjT_x, XjT_v)
          XjT_d = (((((XjT_d * 131) + XjT_v) + FeZ[5](XjT_j))) % 1000003)
        end
        if ((XjT_wt ~= 0) and (XjT_d ~= XjT_wt)) then
          return nil
        end
        XjT_h = XjT_d
      end
      local XjT_raw = lac(buffer["tostring"](XjT_buf), NxX, PgR, Yj2, gQ6)
      if (not XjT_raw) then
        return nil
      end
      local XjT_mb = buffer["create"](NxX)
      for XjT_i = 0, (NxX - 1) do
        buffer["writeu8"](XjT_mb, XjT_i, (((buffer["readu8"](XjT_raw, XjT_i) + XjT_pm(XjT_i))) % 256))
      end
      XjT_raw = nil
      XjT_unp = XjT_mb
      return XjT_unp
    end
    local function uDX(proto)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local XjT_u = XjT_dec()
      if (not XjT_u) then
        return nil
      end
      local XjT_off = FeZ[1](proto["d5h"], 1)
      local XjT_bl = FeZ[1](proto["bT7"], 2)
      if (((XjT_off < 0) or (XjT_bl < 8)) or ((XjT_off + XjT_bl) > NxX)) then
        return nil
      end
      local XjT_pb = buffer["create"](XjT_bl)
      for XjT_i = 0, (XjT_bl - 1) do
        buffer["writeu8"](XjT_pb, XjT_i, (((buffer["readu8"](XjT_u, (XjT_off + XjT_i)) - XjT_pm((XjT_off + XjT_i)))) % 256))
      end
      return XjT_pb
    end
    for iW7 = 1, vhl do
      local fOG = wkk[iW7]
      if (type(fOG) ~= "table") then
        do
          return function()

end
        end
      end
      if (type(fOG["YyU"]) ~= "table") then
        do
          return function()

end
        end
      end
      local fOG_off = FeZ[1](fOG["d5h"], 1)
      local fOG_bl = FeZ[1](fOG["bT7"], 2)
      if (((type(fOG_off) ~= "number") or (fOG_off < 0)) or (fOG_bl < 8)) then
        do
          return function()

end
        end
      end
      if ((fOG_off + fOG_bl) > NxX) then
        do
          return function()

end
        end
      end
    end
    for iW7 = 1, vhl do
      setmetatable(wkk[iW7], {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    end
    local nWT = {}
    local tWg = {}
    for iW7 = 0, 255 do
      tWg[(iW7 + 1)] = iW7
    end
    for iW7 = 255, 1, (-1) do
      local SvS = FeZ[15](iW7)
      tWg[(iW7 + 1)], tWg[(SvS + 1)] = tWg[(SvS + 1)], tWg[(iW7 + 1)]
    end
    for iW7 = 0, 255 do
      nWT[(iW7 + 1)] = string["byte"](Ji7, (tWg[(iW7 + 1)] + 1))
    end
    local O3i
    O3i = function(nat, XHB, ...)
  local tq8 = {...}
  local F6T = select("#", ...)
  local Uny = uDX(nat)
  if (not Uny) then
    return 
  end
  local qHq = (buffer["readu8"](Uny, 0) + (buffer["readu8"](Uny, 1) * 256))
  local A68 = buffer["readu8"](Uny, 2)
  local E2K = (buffer["readu8"](Uny, 4) + (buffer["readu8"](Uny, 5) * 256))
  local LYv = (buffer["readu8"](Uny, 6) + (buffer["readu8"](Uny, 7) * 256))
  local A8G = {}
  local emQ = buffer["readu8"](Uny, 3)
  for iW7 = 1, qHq do
    A8G[((emQ + iW7) - 1)] = tq8[iW7]
  end
  local DhF = nat["YyU"]
  local Uj7 = 1
  local guh = (emQ + qHq)
  local dRo
  local NH6 = FeZ[1](nat["Wie"], 3)
  local tAK = FeZ[1](nat["tAK"], 4)
  local wC0 = FeZ[1](nat["wC0"], 5)
  local P68 = function(TKt)
  local _h = (((((((tAK * ((TKt + 1))) + (wC0 * 7919)) + (NH6 * 2654435)) + (TKt * 40503)) + 17)) % 16777216)
  _h = ((((_h * 2654435) + 97)) % 16777216)
  _h = (((_h + math["floor"]((_h / 8192)))) % 16777216)
  return (_h % 65536)
end
  local eKy, Ryn = FeZ[2](NH6)
  local GOp = 1
  for bWi = 1, 8 do
    GOp = (((GOp * ((2 - (eKy * GOp))))) % 256)
  end
  local n5D = FeZ[1](nat["bT7"], 2)
  local DhJ = function(X5D)
  if (X5D <= 47) then
    if (X5D <= 16) then
      if (X5D <= 9) then
        if (X5D <= 5) then
          if (X5D <= 1) then
            if (X5D == 1) then
              local Otq = 46543
              local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              A8G[Sxg] = Tuu((A8G[AdY] % 4294967296), (A8G[GNA] % 4294967296))
            else
              return 
            end
          else
            if (X5D <= 3) then
              if (X5D <= 2) then
                if (X5D == 2) then
                  A8G[28] = (((A8G[48] or 0)) + 9)
                else
                  return 
                end
              else
                if (X5D == 3) then
                  A8G[58] = (A8G[28] or 0)
                else
                  return 
                end
              end
            else
              if (X5D <= 4) then
                if (X5D == 4) then
                  local nYP = 9629
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local wOW = lmH[(AdY + 1)]
                  local lfX
                  if (wOW and (wOW[1] == 0)) then
                    lfX = AOp[wOW[2]][wOW[3]]
                  else
                    lfX = YlV((AdY + 1), NH6)
                  end
                  A8G[Sxg] = lfX
                else
                  return 
                end
              else
                if (X5D == 5) then
                  local _junk = (((Uj7 % 7)) + 2)
                else
                  return 
                end
              end
            end
          end
        else
          if (X5D <= 6) then
            if (X5D == 6) then
              local BYj = 49888
              local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              A8G[Sxg] = ((A8G[Sxg] / A8G[AdY]) + A8G[GNA])
            else
              return 
            end
          else
            if (X5D <= 8) then
              if (X5D <= 7) then
                if (X5D == 7) then
                  local Zrq = 52798
                  local Sxg = ((((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536)) - 32768)
                  Uj7 = (Uj7 + 2)
                  Uj7 = (Uj7 + Sxg)
                else
                  return 
                end
              else
                if (X5D == 8) then
                  local NKo = 32614
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local lXT = lmH[(AdY + 1)]
                  local AI8
                  if (lXT and (lXT[1] == 0)) then
                    AI8 = AOp[lXT[2]][lXT[3]]
                  else
                    AI8 = YlV((AdY + 1), NH6)
                  end
                  FII[AI8] = A8G[Sxg]
                else
                  return 
                end
              end
            else
              if (X5D == 9) then
                A8G[25] = (A8G[59] or 0)
              else
                return 
              end
            end
          end
        end
      else
        if (X5D <= 13) then
          if (X5D <= 11) then
            if (X5D <= 10) then
              if (X5D == 10) then
                A8G[29] = nil
              else
                return 
              end
            else
              if (X5D == 11) then
                local JOg = 58782
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                for _cuJ = Sxg, (Sxg + AdY) do
                  A8G[_cuJ] = nil
                end
              else
                return 
              end
            end
          else
            if (X5D <= 12) then
              if (X5D == 12) then
                A8G[63] = nil
              else
                return 
              end
            else
              if (X5D == 13) then
                local _junk = (((Uj7 % 7)) + 2)
              else
                return 
              end
            end
          end
        else
          if (X5D <= 15) then
            if (X5D <= 14) then
              if (X5D == 14) then
                local _junk = (((Uj7 % 7)) + 4)
              else
                return 
              end
            else
              if (X5D == 15) then
                local k1i = 24136
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                if (((A8G[AdY] < A8G[GNA])) ~= ((Sxg ~= 0))) then
                  Uj7 = ((Uj7 + 1) + 2)
                end
              else
                return 
              end
            end
          else
            if (X5D == 16) then
              local Utn = 24339
              local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              A8G[Sxg] = XHB[(AdY + 1)][1]
            else
              return 
            end
          end
        end
      end
    else
      if (X5D <= 27) then
        if (X5D <= 22) then
          if (X5D <= 19) then
            if (X5D <= 18) then
              if (X5D <= 17) then
                if (X5D == 17) then
                  A8G[42] = (((A8G[23] or 0)) + 0)
                else
                  return 
                end
              else
                if (X5D == 18) then
                  local RUc = 62301
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = ((-A8G[AdY]) + A8G[GNA])
                else
                  return 
                end
              end
            else
              if (X5D == 19) then
                local AeG = 55672
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local _tag = FeZ[1](DhF[(AdY + 1)], ((16 + AdY) + 1))
                local _sCt = wkk[_tag]
                local _nb = uDX(_sCt)
                local _YBR = 0
                if _nb then
                  _YBR = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                end
                local _leL = {}
                for _cuJ = 1, _YBR do
                  local _Qs2 = (((GOp * ((((buffer["readu8"](Uny, (Uj7 + 7)) - Ryn)) % 256)))) % 256)
                  Uj7 = (Uj7 + 1)
                  if (((_Qs2 == F6U(216, F6U(216, F6U(158, 140)))) or (_Qs2 == F6U(89, F6U(89, F6U(4, 44)))))) then
                    local _nnv = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local _m51 = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    _leL[_cuJ] = A8G[_nnv]
                  else
                    local _m51 = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local _nnv = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    _leL[_cuJ] = XHB[(_nnv + 1)]
                  end
                end
                local _F9P = _sCt
                A8G[Sxg] = function(...)
  return O3i(_F9P, _leL, ...)
end
              else
                return 
              end
            end
          else
            if (X5D <= 21) then
              if (X5D <= 20) then
                if (X5D == 20) then
                  local Nu1 = 10896
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg][1] = A8G[AdY]
                else
                  return 
                end
              else
                if (X5D == 21) then
                  local p0m = 61086
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = {A8G[AdY]}
                else
                  return 
                end
              end
            else
              if (X5D == 22) then
                local FrC = 25933
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                A8G[Sxg] = ((A8G[Sxg] * A8G[AdY]) - A8G[GNA])
              else
                return 
              end
            end
          end
        else
          if (X5D <= 23) then
            if (X5D == 23) then
              local uqk = 57123
              local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
              Uj7 = (Uj7 + 2)
              A8G[Sxg] = khD((A8G[AdY] % 4294967296), (A8G[GNA] % 4294967296))
            else
              return 
            end
          else
            if (X5D <= 25) then
              if (X5D <= 24) then
                if (X5D == 24) then
                  local OMO = 746
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  XHB[(AdY + 1)][1] = A8G[Sxg]
                else
                  return 
                end
              else
                if (X5D == 25) then
                  local n5s = 11075
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg][A8G[AdY]] = A8G[GNA]
                else
                  return 
                end
              end
            else
              if (X5D <= 26) then
                if (X5D == 26) then
                  local _junk = (((Uj7 % 7)) + 6)
                else
                  return 
                end
              else
                if (X5D == 27) then
                  local A6T = 3925
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local CTQ = lmH[(AdY + 1)]
                  local Ftw
                  if (CTQ and (CTQ[1] == 0)) then
                    Ftw = AOp[CTQ[2]][CTQ[3]]
                  else
                    Ftw = YlV((AdY + 1), NH6)
                  end
                  A8G[Sxg] = FII[Ftw]
                else
                  return 
                end
              end
            end
          end
        end
      else
        if (X5D <= 40) then
          if (X5D <= 32) then
            if (X5D <= 28) then
              if (X5D == 28) then
                local OVK = 59136
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                A8G[Sxg] = (#(A8G[AdY]))
              else
                return 
              end
            else
              if (X5D <= 29) then
                if (X5D == 29) then
                  local mas = 28678
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = (not A8G[AdY])
                else
                  return 
                end
              else
                if (X5D <= 30) then
                  if (X5D == 30) then
                    local pBV = 4173
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = ((A8G[Sxg] * A8G[AdY]) + A8G[GNA])
                  else
                    return 
                  end
                else
                  if (X5D <= 31) then
                    if (X5D == 31) then
                      local PZi = 34919
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local _jm5 = A8G[Sxg]
                      local _qVp = (((GNA - 1)) * 50)
                      local _ytX = ((((AdY == 0)) and (((guh - Sxg) - 1))) or AdY)
                      for _cuJ = 1, _ytX do
                        _jm5[(_qVp + _cuJ)] = A8G[(Sxg + _cuJ)]
                      end
                    else
                      return 
                    end
                  else
                    if (X5D == 32) then
                      local vRU = 41771
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local DYk = A8G[AdY]
                      A8G[Sxg] = (DYk + A8G[GNA])
                    else
                      return 
                    end
                  end
                end
              end
            end
          else
            if (X5D <= 37) then
              if (X5D <= 33) then
                if (X5D == 33) then
                  A8G[(guh + 1)] = A8G[guh]
                else
                  return 
                end
              else
                if (X5D <= 34) then
                  if (X5D == 34) then
                    local tpo = 22059
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = (A8G[AdY] - A8G[GNA])
                  else
                    return 
                  end
                else
                  if (X5D <= 35) then
                    if (X5D == 35) then
                      local aRd = 43248
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = a5g(A8G[AdY])
                    else
                      return 
                    end
                  else
                    if (X5D <= 36) then
                      if (X5D == 36) then
                        local dzt = 47860
                        local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        A8G[Sxg] = A8G[AdY]
                      else
                        return 
                      end
                    else
                      if (X5D == 37) then
                        local YJR = 12249
                        local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local lvv = A8G[AdY]
                        A8G[Sxg] = lvv
                      else
                        return 
                      end
                    end
                  end
                end
              end
            else
              if (X5D <= 38) then
                if (X5D == 38) then
                  local _junk = A8G[48]
                  A8G[48] = _junk
                else
                  return 
                end
              else
                if (X5D <= 39) then
                  if (X5D == 39) then
                    local fx5 = 27302
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local _h2B = A8G[Sxg]
                    local _E8L
                    if (AdY == 0) then
                      _E8L = ((guh - Sxg) - 1)
                    else
                      _E8L = (AdY - 1)
                    end
                    local _ARJ = table["pack"](_h2B(oP4(A8G, (Sxg + 1), (Sxg + _E8L))))
                    local _KuF = _ARJ["n"]
                    if (GNA == 0) then
                      for _cuJ = 1, _KuF do
                        A8G[((Sxg + _cuJ) - 1)] = _ARJ[_cuJ]
                      end
                      guh = (Sxg + _KuF)
                    else
                      local _YQE = (GNA - 1)
                      for _cuJ = 1, _YQE do
                        A8G[((Sxg + _cuJ) - 1)] = _ARJ[_cuJ]
                      end
                    end
                  else
                    return 
                  end
                else
                  if (X5D == 40) then
                    A8G[61] = nil
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (X5D <= 43) then
            if (X5D <= 42) then
              if (X5D <= 41) then
                if (X5D == 41) then
                  local HlQ = 43675
                else
                  return 
                end
              else
                if (X5D == 42) then
                  local swp = 40712
                  local Sxg = ((((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536)) - 32768)
                  Uj7 = (Uj7 + 2)
                  Uj7 = (Uj7 + Sxg)
                else
                  return 
                end
              end
            else
              if (X5D == 43) then
                A8G[23] = nil
              else
                return 
              end
            end
          else
            if (X5D <= 44) then
              if (X5D == 44) then
                local Gox = 45373
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local _B0V = A8G[AdY]
                for _cuJ = (AdY + 1), GNA do
                  _B0V = (_B0V .. A8G[_cuJ])
                end
                A8G[Sxg] = _B0V
              else
                return 
              end
            else
              if (X5D <= 45) then
                if (X5D == 45) then
                  local ktB = 29701
                  local Sxg = ((((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536)) - 32768)
                  Uj7 = (Uj7 + 2)
                  Uj7 = (Uj7 + Sxg)
                else
                  return 
                end
              else
                if (X5D <= 46) then
                  if (X5D == 46) then
                    local Tfj = 20746
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    if (((A8G[AdY] < A8G[GNA])) ~= ((Sxg ~= 0))) then
                      Uj7 = ((Uj7 + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (X5D == 47) then
                    A8G[(guh + 1)] = A8G[guh]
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
    if (X5D <= 96) then
      if (X5D <= 71) then
        if (X5D <= 58) then
          if (X5D <= 54) then
            if (X5D <= 49) then
              if (X5D <= 48) then
                if (X5D == 48) then
                  A8G[0] = nil
                else
                  return 
                end
              else
                if (X5D == 49) then
                  local zEn = 37544
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = (A8G[GNA] + A8G[AdY])
                else
                  return 
                end
              end
            else
              if (X5D <= 50) then
                if (X5D == 50) then
                  local UiP = 60763
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GmP = lmH[(GNA + 1)]
                  local Upa
                  if (GmP and (GmP[1] == 0)) then
                    Upa = AOp[GmP[2]][GmP[3]]
                  else
                    Upa = YlV((GNA + 1), NH6)
                  end
                  A8G[Sxg] = A8G[AdY][Upa]
                else
                  return 
                end
              else
                if (X5D <= 51) then
                  if (X5D == 51) then
                    local ma7 = 33433
                    local AdY = ((((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536)) - 32768)
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = (A8G[Sxg] - A8G[(Sxg + 2)])
                    Uj7 = (Uj7 + AdY)
                  else
                    return 
                  end
                else
                  if (X5D <= 53) then
                    if (X5D <= 52) then
                      if (X5D == 52) then
                        local _junk = (((Uj7 % 7)) + 9)
                      else
                        return 
                      end
                    else
                      if (X5D == 53) then
                        local _junk = A8G[50]
                        A8G[6] = _junk
                      else
                        return 
                      end
                    end
                  else
                    if (X5D == 54) then
                      local KTA = 11351
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      if (((A8G[AdY] == A8G[GNA])) ~= ((Sxg ~= 0))) then
                        Uj7 = ((Uj7 + 1) + 2)
                      end
                    else
                      return 
                    end
                  end
                end
              end
            end
          else
            if (X5D <= 55) then
              if (X5D == 55) then
                local mG0 = 28740
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local uc1 = lmH[(AdY + 1)]
                local IJ3
                if (uc1 and (uc1[1] == 0)) then
                  IJ3 = AOp[uc1[2]][uc1[3]]
                else
                  IJ3 = YlV((AdY + 1), NH6)
                end
                A8G[Sxg] = IJ3
              else
                return 
              end
            else
              if (X5D <= 56) then
                if (X5D == 56) then
                  local kea = 61976
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  XHB[(AdY + 1)][1] = A8G[Sxg]
                else
                  return 
                end
              else
                if (X5D <= 57) then
                  if (X5D == 57) then
                    local wy1 = 33143
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local pVw = lmH[(GNA + 1)]
                    local wQW
                    if (pVw and (pVw[1] == 0)) then
                      wQW = AOp[pVw[2]][pVw[3]]
                    else
                      wQW = YlV((GNA + 1), NH6)
                    end
                    local _o = A8G[AdY]
                    A8G[(Sxg + 1)] = _o
                    local _h2B = _o[wQW]
                    local _ARJ = table["pack"](_h2B(_o))
                    A8G[Sxg] = _ARJ[1]
                  else
                    return 
                  end
                else
                  if (X5D == 58) then
                    local _junk = (((Uj7 % 7)) + 2)
                  else
                    return 
                  end
                end
              end
            end
          end
        else
          if (X5D <= 66) then
            if (X5D <= 60) then
              if (X5D <= 59) then
                if (X5D == 59) then
                  A8G[56] = nil
                else
                  return 
                end
              else
                if (X5D == 60) then
                  A8G[26] = nil
                else
                  return 
                end
              end
            else
              if (X5D <= 62) then
                if (X5D <= 61) then
                  if (X5D == 61) then
                    local Uvh = 13700
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    if (((A8G[AdY] == A8G[GNA])) ~= ((Sxg ~= 0))) then
                      Uj7 = ((Uj7 + 1) + 2)
                    end
                  else
                    return 
                  end
                else
                  if (X5D == 62) then
                    A8G[(guh + 1)] = A8G[guh]
                  else
                    return 
                  end
                end
              else
                if (X5D <= 64) then
                  if (X5D <= 63) then
                    if (X5D == 63) then
                      local aH0 = 24024
                    else
                      return 
                    end
                  else
                    if (X5D == 64) then
                      local lsx = 64318
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      if (((A8G[AdY] <= A8G[GNA])) ~= ((Sxg ~= 0))) then
                        Uj7 = ((Uj7 + 1) + 2)
                      end
                    else
                      return 
                    end
                  end
                else
                  if (X5D <= 65) then
                    if (X5D == 65) then
                      local cVG = 59464
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = A8G[AdY][A8G[GNA]]
                    else
                      return 
                    end
                  else
                    if (X5D == 66) then
                      local jKT = 64643
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = Tuu((A8G[AdY] % 4294967296), (A8G[GNA] % 4294967296))
                    else
                      return 
                    end
                  end
                end
              end
            end
          else
            if (X5D <= 67) then
              if (X5D == 67) then
                local Rux = 4898
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                A8G[Sxg] = (A8G[AdY] - A8G[GNA])
              else
                return 
              end
            else
              if (X5D <= 68) then
                if (X5D == 68) then
                  local gt7 = 17694
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local _BZ0 = A8G[Sxg]
                  local _jm5 = (((_BZ0 ~= nil) and (_BZ0 ~= false)))
                  if (_jm5 ~= ((AdY ~= 0))) then
                    Uj7 = ((Uj7 + 1) + 2)
                  end
                else
                  return 
                end
              else
                if (X5D <= 70) then
                  if (X5D <= 69) then
                    if (X5D == 69) then
                      A8G[62] = (A8G[54] or 0)
                    else
                      return 
                    end
                  else
                    if (X5D == 70) then
                      local xJ9 = 14637
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = math["floor"]((A8G[AdY] / A8G[GNA]))
                    else
                      return 
                    end
                  end
                else
                  if (X5D == 71) then
                    local oMt = 32771
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local _tag = FeZ[1](DhF[(AdY + 1)], ((16 + AdY) + 1))
                    local _sCt = wkk[_tag]
                    local _nb = uDX(_sCt)
                    local _YBR = 0
                    if _nb then
                      _YBR = (buffer["readu8"](_nb, 4) + (buffer["readu8"](_nb, 5) * 256))
                    end
                    local _leL = {}
                    for _cuJ = 1, _YBR do
                      local _Qs2 = (((GOp * ((((buffer["readu8"](Uny, (Uj7 + 7)) - Ryn)) % 256)))) % 256)
                      Uj7 = (Uj7 + 1)
                      if (((_Qs2 == F6U(6, F6U(6, 18))) or (_Qs2 == F6U(120, 80)))) then
                        local _nnv = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local _m51 = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        _leL[_cuJ] = A8G[_nnv]
                      else
                        local _m51 = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local _nnv = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        _leL[_cuJ] = XHB[(_nnv + 1)]
                      end
                    end
                    local _F9P = _sCt
                    A8G[Sxg] = function(...)
  return O3i(_F9P, _leL, ...)
end
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      else
        if (X5D <= 79) then
          if (X5D <= 76) then
            if (X5D <= 73) then
              if (X5D <= 72) then
                if (X5D == 72) then
                  local X8U = 56735
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = TFo(A8G[AdY], A8G[GNA])
                else
                  return 
                end
              else
                if (X5D == 73) then
                  local iVQ = 12714
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local _BZ0 = A8G[AdY]
                  local _jm5 = (((_BZ0 ~= nil) and (_BZ0 ~= false)))
                  if (_jm5 == ((GNA ~= 0))) then
                    A8G[Sxg] = _BZ0
                  else
                    Uj7 = ((Uj7 + 1) + 2)
                  end
                else
                  return 
                end
              end
            else
              if (X5D <= 75) then
                if (X5D <= 74) then
                  if (X5D == 74) then
                    local qQt = 65039
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = A8G[AdY][A8G[GNA]]
                  else
                    return 
                  end
                else
                  if (X5D == 75) then
                    local KML = 53691
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local mk1 = lmH[(GNA + 1)]
                    local piw
                    if (mk1 and (mk1[1] == 0)) then
                      piw = AOp[mk1[2]][mk1[3]]
                    else
                      piw = YlV((GNA + 1), NH6)
                    end
                    A8G[(Sxg + 1)] = A8G[AdY]
                    A8G[Sxg] = A8G[AdY][piw]
                  else
                    return 
                  end
                end
              else
                if (X5D == 76) then
                  local kut = 42548
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = (((A8G[Sxg] - A8G[AdY])) * A8G[GNA])
                else
                  return 
                end
              end
            end
          else
            if (X5D <= 77) then
              if (X5D == 77) then
                A8G[(guh + 1)] = A8G[guh]
              else
                return 
              end
            else
              if (X5D <= 78) then
                if (X5D == 78) then
                  A8G[47] = (((A8G[12] or 0)) + 6)
                else
                  return 
                end
              else
                if (X5D == 79) then
                  local J69 = 33059
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local NeW = A8G[AdY]
                  A8G[Sxg] = (NeW - A8G[GNA])
                else
                  return 
                end
              end
            end
          end
        else
          if (X5D <= 88) then
            if (X5D <= 85) then
              if (X5D <= 83) then
                if (X5D <= 80) then
                  if (X5D == 80) then
                    A8G[59] = (A8G[11] or 0)
                  else
                    return 
                  end
                else
                  if (X5D <= 81) then
                    if (X5D == 81) then
                      local u2Y = 46623
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = ((AdY ~= 0))
                      if (GNA ~= 0) then
                        Uj7 = ((Uj7 + 1) + 6)
                      end
                    else
                      return 
                    end
                  else
                    if (X5D == 83) then
                      A8G[22] = (A8G[39] or 0)
                    else
                      return 
                    end
                  end
                end
              else
                if (X5D <= 84) then
                  if (X5D == 84) then
                    A8G[24] = (A8G[56] or 0)
                  else
                    return 
                  end
                else
                  if (X5D == 85) then
                    local H9L = 40381
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg][1] = A8G[AdY]
                  else
                    return 
                  end
                end
              end
            else
              if (X5D <= 87) then
                if (X5D <= 86) then
                  if (X5D == 86) then
                    local SmM = 29311
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local dSg = A8G[AdY]
                    A8G[Sxg] = (dSg * A8G[GNA])
                  else
                    return 
                  end
                else
                  if (X5D == 87) then
                    A8G[25] = (A8G[56] or 0)
                  else
                    return 
                  end
                end
              else
                if (X5D == 88) then
                  local _junk = (((Uj7 % 7)) + 5)
                else
                  return 
                end
              end
            end
          else
            if (X5D <= 93) then
              if (X5D <= 89) then
                if (X5D == 89) then
                  local _junk = (((Uj7 % 7)) + 6)
                else
                  return 
                end
              else
                if (X5D <= 90) then
                  if (X5D == 90) then
                    local _junk = (((Uj7 % 7)) + 7)
                  else
                    return 
                  end
                else
                  if (X5D <= 91) then
                    if (X5D == 91) then
                      local wyK = 55753
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = ((((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536)) - 32768)
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = (A8G[Sxg] + A8G[(Sxg + 2)])
                      local _wGw = A8G[(Sxg + 2)]
                      local _cuJ = A8G[Sxg]
                      local _RUP = A8G[(Sxg + 1)]
                      if ((((_wGw >= 0) and (_cuJ <= _RUP))) or (((_wGw < 0) and (_cuJ >= _RUP)))) then
                        A8G[(Sxg + 3)] = _cuJ
                        Uj7 = (Uj7 + AdY)
                      end
                    else
                      return 
                    end
                  else
                    if (X5D == 93) then
                      local Hb2 = 46229
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = (A8G[AdY] / A8G[GNA])
                    else
                      return 
                    end
                  end
                end
              end
            else
              if (X5D <= 95) then
                if (X5D <= 94) then
                  if (X5D == 94) then
                    A8G[53] = (((A8G[15] or 0)) + 5)
                  else
                    return 
                  end
                else
                  if (X5D == 95) then
                    local _junk = A8G[63]
                    A8G[3] = _junk
                  else
                    return 
                  end
                end
              else
                if (X5D == 96) then
                  local vQZ = 8620
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  if (AdY == 0) then
                    local _b0S = (F6T - qHq)
                    if (_b0S < 0) then
                      _b0S = 0
                    end
                    for _cuJ = 1, _b0S do
                      A8G[((Sxg + _cuJ) - 1)] = tq8[(qHq + _cuJ)]
                    end
                    guh = (Sxg + _b0S)
                  else
                    local _YQE = (AdY - 1)
                    for _cuJ = 1, _YQE do
                      A8G[((Sxg + _cuJ) - 1)] = tq8[(qHq + _cuJ)]
                    end
                  end
                else
                  return 
                end
              end
            end
          end
        end
      end
    else
      if (X5D <= 127) then
        if (X5D <= 117) then
          if (X5D <= 103) then
            if (X5D <= 101) then
              if (X5D <= 98) then
                if (X5D <= 97) then
                  if (X5D == 97) then
                    local _junk = A8G[36]
                    A8G[62] = _junk
                  else
                    return 
                  end
                else
                  if (X5D == 98) then
                    local Isv = 25230
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = (A8G[AdY] * A8G[GNA])
                  else
                    return 
                  end
                end
              else
                if (X5D <= 99) then
                  if (X5D == 99) then
                    local V3I = 50152
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local WbP = lmH[(AdY + 1)]
                    local K96
                    if (WbP and (WbP[1] == 0)) then
                      K96 = AOp[WbP[2]][WbP[3]]
                    else
                      K96 = YlV((AdY + 1), NH6)
                    end
                    FII[K96] = A8G[Sxg]
                  else
                    return 
                  end
                else
                  if (X5D == 101) then
                    local _junk = A8G[8]
                    A8G[38] = _junk
                  else
                    return 
                  end
                end
              end
            else
              if (X5D <= 102) then
                if (X5D == 102) then
                  local h1v = 50758
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = udk((A8G[AdY] % 4294967296), (A8G[GNA] % 4294967296))
                else
                  return 
                end
              else
                if (X5D == 103) then
                  local Hq3 = 21705
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg][A8G[AdY]] = A8G[GNA]
                else
                  return 
                end
              end
            end
          else
            if (X5D <= 108) then
              if (X5D <= 106) then
                if (X5D <= 104) then
                  if (X5D == 104) then
                    local xnx = 32751
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local EVR = A8G[AdY]
                    A8G[Sxg] = (EVR + A8G[GNA])
                  else
                    return 
                  end
                else
                  if (X5D <= 105) then
                    if (X5D == 105) then
                      A8G[26] = nil
                    else
                      return 
                    end
                  else
                    if (X5D == 106) then
                      local DZv = 14925
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = {}
                    else
                      return 
                    end
                  end
                end
              else
                if (X5D <= 107) then
                  if (X5D == 107) then
                    local WzT = 11396
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = A8G[AdY][1]
                  else
                    return 
                  end
                else
                  if (X5D == 108) then
                    local eX4 = 45893
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = khD((A8G[AdY] % 4294967296), (A8G[GNA] % 4294967296))
                  else
                    return 
                  end
                end
              end
            else
              if (X5D <= 113) then
                if (X5D <= 110) then
                  if (X5D <= 109) then
                    if (X5D == 109) then
                      A8G[33] = (A8G[22] or 0)
                    else
                      return 
                    end
                  else
                    if (X5D == 110) then
                      A8G[(guh + 1)] = A8G[guh]
                    else
                      return 
                    end
                  end
                else
                  if (X5D <= 112) then
                    if (X5D <= 111) then
                      if (X5D == 111) then
                        local w1f = 38499
                        local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local _BZ0 = A8G[Sxg]
                        local _jm5 = (((_BZ0 ~= nil) and (_BZ0 ~= false)))
                        if (_jm5 ~= ((AdY ~= 0))) then
                          Uj7 = ((Uj7 + 1) + 2)
                        end
                      else
                        return 
                      end
                    else
                      if (X5D == 112) then
                        local DUv = 44514
                        local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local CFF = lmH[(AdY + 1)]
                        local mIq
                        if (CFF and (CFF[1] == 0)) then
                          mIq = AOp[CFF[2]][CFF[3]]
                        else
                          mIq = YlV((AdY + 1), NH6)
                        end
                        A8G[Sxg][mIq] = A8G[GNA]
                      else
                        return 
                      end
                    end
                  else
                    if (X5D == 113) then
                      local dob = 27322
                      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                      Uj7 = (Uj7 + 2)
                      A8G[Sxg] = (-A8G[AdY])
                    else
                      return 
                    end
                  end
                end
              else
                if (X5D <= 114) then
                  if (X5D == 114) then
                    local ksM = 13852
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = (A8G[AdY] ^ A8G[GNA])
                  else
                    return 
                  end
                else
                  if (X5D <= 115) then
                    if (X5D == 115) then
                      local _junk = A8G[56]
                      A8G[63] = _junk
                    else
                      return 
                    end
                  else
                    if (X5D <= 116) then
                      if (X5D == 116) then
                        local _junk = A8G[30]
                        A8G[9] = _junk
                      else
                        return 
                      end
                    else
                      if (X5D == 117) then
                        local hyi = 14382
                        local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                        Uj7 = (Uj7 + 2)
                        local _h2B = A8G[Sxg]
                        local _E8L
                        if (AdY == 0) then
                          _E8L = ((guh - Sxg) - 1)
                        else
                          _E8L = (AdY - 1)
                        end
                        local _ARJ = table["pack"](_h2B(oP4(A8G, (Sxg + 1), (Sxg + _E8L))))
                        local _KuF = _ARJ["n"]
                        if (GNA == 0) then
                          for _cuJ = 1, _KuF do
                            A8G[((Sxg + _cuJ) - 1)] = _ARJ[_cuJ]
                          end
                          guh = (Sxg + _KuF)
                        else
                          local _YQE = (GNA - 1)
                          for _cuJ = 1, _YQE do
                            A8G[((Sxg + _cuJ) - 1)] = _ARJ[_cuJ]
                          end
                        end
                      else
                        return 
                      end
                    end
                  end
                end
              end
            end
          end
        else
          if (X5D <= 121) then
            if (X5D <= 118) then
              if (X5D == 118) then
                local _junk = (((Uj7 % 7)) + 7)
              else
                return 
              end
            else
              if (X5D <= 120) then
                if (X5D <= 119) then
                  if (X5D == 119) then
                    local KNy = 29195
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local UMT = lmH[(GNA + 1)]
                    local S2Z
                    if (UMT and (UMT[1] == 0)) then
                      S2Z = AOp[UMT[2]][UMT[3]]
                    else
                      S2Z = YlV((GNA + 1), NH6)
                    end
                    A8G[Sxg] = A8G[AdY][S2Z]
                  else
                    return 
                  end
                else
                  if (X5D == 120) then
                    local K4P = 9143
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local uPA = lmH[(AdY + 1)]
                    local Pkh
                    if (uPA and (uPA[1] == 0)) then
                      Pkh = AOp[uPA[2]][uPA[3]]
                    else
                      Pkh = YlV((AdY + 1), NH6)
                    end
                    A8G[Sxg][Pkh] = A8G[GNA]
                  else
                    return 
                  end
                end
              else
                if (X5D == 121) then
                  local _junk = A8G[1]
                  A8G[12] = _junk
                else
                  return 
                end
              end
            end
          else
            if (X5D <= 123) then
              if (X5D <= 122) then
                if (X5D == 122) then
                  local dlY = 57024
                  local AdY = ((((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536)) - 32768)
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local _h2B = A8G[Sxg]
                  local _B0V = A8G[(Sxg + 1)]
                  local _BZ0 = A8G[(Sxg + 2)]
                  local _ARJ = {_h2B(_B0V, _BZ0)}
                  if (_ARJ[1] ~= nil) then
                    A8G[(Sxg + 2)] = _ARJ[1]
                    for _cuJ = 1, GNA do
                      A8G[((Sxg + 2) + _cuJ)] = _ARJ[_cuJ]
                    end
                    Uj7 = (Uj7 + AdY)
                  end
                else
                  return 
                end
              else
                if (X5D == 123) then
                  A8G[50] = (((A8G[56] or 0)) + 1)
                else
                  return 
                end
              end
            else
              if (X5D <= 125) then
                if (X5D <= 124) then
                  if (X5D == 124) then
                    local sF2 = 44609
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Q3X = A8G[AdY]
                    A8G[Sxg] = (Q3X / A8G[GNA])
                  else
                    return 
                  end
                else
                  if (X5D == 125) then
                    local HTK = 21812
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local XuD = lmH[(AdY + 1)]
                    local meF
                    if (XuD and (XuD[1] == 0)) then
                      meF = AOp[XuD[2]][XuD[3]]
                    else
                      meF = YlV((AdY + 1), NH6)
                    end
                    local _h2B = FII[meF]
                    local _ARJ = table["pack"](_h2B())
                    A8G[Sxg] = _ARJ[1]
                  else
                    return 
                  end
                end
              else
                if (X5D <= 126) then
                  if (X5D == 126) then
                    local yLM = 47035
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local KDx = lmH[(AdY + 1)]
                    local mlV
                    if (KDx and (KDx[1] == 0)) then
                      mlV = AOp[KDx[2]][KDx[3]]
                    else
                      mlV = YlV((AdY + 1), NH6)
                    end
                    A8G[Sxg] = mlV
                  else
                    return 
                  end
                else
                  if (X5D == 127) then
                    A8G[10] = (A8G[36] or 0)
                  else
                    return 
                  end
                end
              end
            end
          end
        end
      else
        if (X5D <= 134) then
          if (X5D <= 130) then
            if (X5D <= 129) then
              if (X5D <= 128) then
                if (X5D == 128) then
                  local wnc = 27614
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = A8G[AdY][1]
                else
                  return 
                end
              else
                if (X5D == 129) then
                  local wD6 = 42072
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = BAf(A8G[AdY], A8G[GNA])
                else
                  return 
                end
              end
            else
              if (X5D == 130) then
                A8G[41] = (A8G[22] or 0)
              else
                return 
              end
            end
          else
            if (X5D <= 132) then
              if (X5D <= 131) then
                if (X5D == 131) then
                  local IaX = 15410
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local pE1 = A8G[AdY]
                  A8G[Sxg] = (pE1 % A8G[GNA])
                else
                  return 
                end
              else
                if (X5D == 132) then
                  A8G[46] = nil
                else
                  return 
                end
              end
            else
              if (X5D <= 133) then
                if (X5D == 133) then
                  local b00 = 13083
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local dVE = lmH[(AdY + 1)]
                  local Fje
                  if (dVE and (dVE[1] == 0)) then
                    Fje = AOp[dVE[2]][dVE[3]]
                  else
                    Fje = YlV((AdY + 1), NH6)
                  end
                  A8G[Sxg] = FII[Fje]
                else
                  return 
                end
              else
                if (X5D == 134) then
                  A8G[3] = (((A8G[40] or 0)) + 9)
                else
                  return 
                end
              end
            end
          end
        else
          if (X5D <= 138) then
            if (X5D <= 135) then
              if (X5D == 135) then
                local hHC = 19973
                local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                Uj7 = (Uj7 + 2)
                A8G[Sxg] = ((A8G[AdY] ~= 0))
              else
                return 
              end
            else
              if (X5D <= 137) then
                if (X5D <= 136) then
                  if (X5D == 136) then
                    local kY9 = 29314
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    A8G[Sxg] = XHB[(AdY + 1)][1]
                  else
                    return 
                  end
                else
                  if (X5D == 137) then
                    local kKu = 731
                    local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                    Uj7 = (Uj7 + 2)
                    local _h2B = A8G[Sxg]
                    local _E8L
                    if (AdY == 0) then
                      _E8L = ((guh - Sxg) - 1)
                    else
                      _E8L = (AdY - 1)
                    end
                    local _ARJ = table["pack"](_h2B(oP4(A8G, (Sxg + 1), (Sxg + _E8L))))
                    local _KuF = _ARJ["n"]
                    if (GNA == 0) then
                      for _cuJ = 1, _KuF do
                        A8G[((Sxg + _cuJ) - 1)] = _ARJ[_cuJ]
                      end
                      guh = (Sxg + _KuF)
                    else
                      local _YQE = (GNA - 1)
                      for _cuJ = 1, _YQE do
                        A8G[((Sxg + _cuJ) - 1)] = _ARJ[_cuJ]
                      end
                    end
                  else
                    return 
                  end
                end
              else
                if (X5D == 138) then
                  local Gjc = 29507
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  A8G[Sxg] = udk((A8G[AdY] % 4294967296), (A8G[GNA] % 4294967296))
                else
                  return 
                end
              end
            end
          else
            if (X5D <= 140) then
              if (X5D <= 139) then
                if (X5D == 139) then
                  local yWd = 2156
                  local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
                  Uj7 = (Uj7 + 2)
                  local Eg8 = A8G[AdY]
                  A8G[Sxg] = math["floor"]((Eg8 / A8G[GNA]))
                else
                  return 
                end
              else
                if (X5D == 140) then
                  A8G[0] = (((A8G[47] or 0)) + 7)
                else
                  return 
                end
              end
            else
              if (X5D <= 141) then
                if (X5D == 141) then
                  local eiJ = 15481
                  local _ = (1 + 1)
                else
                  return 
                end
              else
                if (X5D == 144) then
                  local QNc = 56430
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
  while true do
    if (Uj7 > (n5D - 8)) then
      return 
    end
    local SZO = buffer["readu8"](Uny, (Uj7 + 7))
    Uj7 = (Uj7 + 1)
    local dPc = (((GOp * ((((SZO - Ryn)) % 256)))) % 256)
    if (nWT[(dPc + 1)] == 82) then
      local xts = 50249
      local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
      Uj7 = (Uj7 + 2)
      local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
      Uj7 = (Uj7 + 2)
      local GNA = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
      Uj7 = (Uj7 + 2)
      local _h2B = A8G[Sxg]
      local _E8L
      if (AdY == 0) then
        _E8L = ((guh - Sxg) - 1)
      else
        _E8L = (AdY - 1)
      end
      return _h2B(oP4(A8G, (Sxg + 1), (Sxg + _E8L)))
    else
      if (nWT[(dPc + 1)] == 92) then
        local nTP = 36666
        local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
        Uj7 = (Uj7 + 2)
        local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
        Uj7 = (Uj7 + 2)
        if (AdY == 0) then
          return oP4(A8G, Sxg, (guh - 1))
        elseif (AdY == 1) then
          return 
        else
          return oP4(A8G, Sxg, ((Sxg + AdY) - 2))
        end
      else
        if (nWT[(dPc + 1)] == 100) then
          local WUO = 41611
          local AdY = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
          Uj7 = (Uj7 + 2)
          local Sxg = (((((buffer["readu8"](Uny, (Uj7 + 7)) + (buffer["readu8"](Uny, (Uj7 + 8)) * 256)) - P68((Uj7 - 1)))) % 65536))
          Uj7 = (Uj7 + 2)
          if (AdY == 0) then
            return oP4(A8G, Sxg, (guh - 1))
          elseif (AdY == 1) then
            return 
          else
            return oP4(A8G, Sxg, ((Sxg + AdY) - 2))
          end
        else
          local X5D = (nWT[(dPc + 1)] or 0)
          if (X5D ~= 0) then
            DhJ(X5D)
          else
            return 
          end
        end
      end
    end
  end
end
    return O3i
  end
  local Jzz_d = Jzz()
  local O3i = mWh(Jzz_d[1], Jzz_d[2], Jzz_d[3], Jzz_d[4], Jzz_d[5], Jzz_d[6], Jzz_d[7], Jzz_d[8], Jzz_d[9], Jzz_d[10], Jzz_d[11], Jzz_d[12], Jzz_d[13], Jzz_d[14], Jzz_d[15], Jzz_d[16], Jzz_d[17], Jzz_d[18], Jzz_d[19], Jzz_d[20], Jzz_d[21], Jzz_d[22], Jzz_d[23], Jzz_d[24], Jzz_d[25], Jzz_d[26], Jzz_d[27], Jzz_d[28])
  local f2v, Eiq = pcall(O3i, Jzz_d[5][1], {})
  if f2v then
    return Eiq
  else
    error(Eiq, 0)
  end
end
  local function Z17(cYC, pzw)
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local eV9 = {}
    local lRZ = {0, 0, 0, 0, 0, 0, 0, 0}
    local KoT = 0
    local fiZ = 1
    local KcJ, SuV, WLV, FFd, nWm, ew0, aok, dte
    while true do
      KcJ = pzw[fiZ]
      fiZ = (fiZ + 1)
      if (KcJ == 17) then
        SuV = (pzw[fiZ] + (pzw[(fiZ + 1)] * 256))
        fiZ = (fiZ + 2)
        KoT = (KoT + 1)
        eV9[KoT] = SuV
      elseif (KcJ == 18) then
        eV9[KoT] = nil
        KoT = (KoT - 1)
      elseif (KcJ == 19) then
        WLV = eV9[KoT]
        KoT = (KoT + 1)
        eV9[KoT] = WLV
      elseif (KcJ == 20) then
        WLV = eV9[KoT]
        eV9[KoT] = eV9[(KoT - 1)]
        eV9[(KoT - 1)] = WLV
      elseif (KcJ == 21) then
        KoT = (KoT - 1)
        eV9[KoT] = (eV9[KoT] + eV9[(KoT + 1)])
      elseif (KcJ == 22) then
        KoT = (KoT - 1)
        eV9[KoT] = (eV9[KoT] - eV9[(KoT + 1)])
      elseif (KcJ == 23) then
        KoT = (KoT - 1)
        eV9[KoT] = (eV9[KoT] * eV9[(KoT + 1)])
      elseif (KcJ == 24) then
        KoT = (KoT - 1)
        eV9[KoT] = (eV9[KoT] % eV9[(KoT + 1)])
      elseif (KcJ == 25) then
        KoT = (KoT - 1)
        WLV = eV9[KoT]
        nWm = eV9[(KoT + 1)]
        eV9[KoT] = ((bit32 and bit32["bxor"](WLV, nWm)) or (((WLV + nWm)) % 2))
      elseif (KcJ == 26) then
        KoT = (KoT - 1)
        WLV = eV9[KoT]
        nWm = eV9[(KoT + 1)]
        eV9[KoT] = ((bit32 and bit32["band"](WLV, nWm)) or 0)
      elseif (KcJ == 27) then
        KoT = (KoT - 1)
        WLV = eV9[KoT]
        nWm = eV9[(KoT + 1)]
        eV9[KoT] = ((bit32 and bit32["bor"](WLV, nWm)) or 0)
      elseif (KcJ == 28) then
        KoT = (KoT - 1)
        WLV = eV9[KoT]
        nWm = eV9[(KoT + 1)]
        eV9[KoT] = (math["floor"]((WLV * ((2 ^ nWm)))) % 4294967296)
      elseif (KcJ == 29) then
        KoT = (KoT - 1)
        WLV = eV9[KoT]
        nWm = eV9[(KoT + 1)]
        eV9[KoT] = math["floor"]((WLV / ((2 ^ nWm))))
      elseif (KcJ == 30) then
        KoT = (KoT + 1)
        eV9[KoT] = lRZ[(pzw[fiZ] + 1)]
        fiZ = (fiZ + 1)
      elseif (KcJ == 31) then
        lRZ[(pzw[fiZ] + 1)] = eV9[KoT]
        eV9[KoT] = nil
        KoT = (KoT - 1)
        fiZ = (fiZ + 1)
      elseif (KcJ == 32) then
        ew0 = pzw[fiZ]
        aok = pzw[(fiZ + 1)]
        fiZ = (fiZ + 2)
        if (aok == 0) then
          KoT = (KoT + 1)
          eV9[KoT] = cYC[(ew0 + 1)]()
        elseif (aok == 1) then
          eV9[KoT] = cYC[(ew0 + 1)](eV9[KoT])
        else
          eV9[(KoT - 1)] = cYC[(ew0 + 1)](eV9[(KoT - 1)], eV9[KoT])
          eV9[KoT] = nil
          KoT = (KoT - 1)
        end
      elseif (KcJ == 33) then
        dte = ((pzw[fiZ] + (pzw[(fiZ + 1)] * 256)) - 32768)
        fiZ = ((fiZ + 2) + dte)
      elseif (KcJ == 34) then
        dte = ((pzw[fiZ] + (pzw[(fiZ + 1)] * 256)) - 32768)
        fiZ = (fiZ + 2)
        if (eV9[KoT] == 0) then
          fiZ = (fiZ + dte)
        end
        eV9[KoT] = nil
        KoT = (KoT - 1)
      elseif (KcJ == 35) then
        dte = ((pzw[fiZ] + (pzw[(fiZ + 1)] * 256)) - 32768)
        fiZ = (fiZ + 2)
        if (eV9[KoT] ~= 0) then
          fiZ = (fiZ + dte)
        end
        eV9[KoT] = nil
        KoT = (KoT - 1)
      elseif (KcJ == 37) then
        return eV9[KoT]
      else
        KoT = 0
      end
    end
  end
  coroutine["wrap"](function()
  local function VJb()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    return 
  end
  local L3m = "L\239\163~T\172\027.<\023s\190\019I\171<\155)\212l#\r"
  local pzw = {}
  for FFd = 1, (#L3m) do
    local nWm = string["byte"](L3m, FFd)
    pzw[FFd] = (((nWm - ((((((((FFd - 1)) * 166) + 30523) + ((((FFd - 1)) * ((FFd - 1))) * 7))) % 256)))) % 256)
  end
  local cYC = {function(WLV)
  if (WLV == nil) then
    VJb()
    return 
  end
  local agy = WLV(nHulAl)
  if (agy == nil) then
    VJb()
    return 
  end
  HC1[1] = agy
  IXh = true
end}
  cYC[2] = byi
  Z17(cYC, pzw)
  cYC = nil
  pzw = nil
  L3m = nil
end)()
  byi = nil
  local function tHa()
    ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
    local dC6 = (HC1 and HC1[1])
    if HC1 then
      HC1[1] = nil
    end
    if (type(dC6) ~= "table") then
      dC6 = {function()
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
    local BO2 = "Wkf+q;E4UgZvp&VMtm3=}z_6Q*x:re!b?suwdHN<a,h2BK.P>IcjT89LiCDR|(F{$oX#y)0l5SO/GJnA@7Y1%"
    local CWq = {}
    for psR = 1, (#BO2) do
      CWq[string["byte"](BO2, psR)] = (psR - 1)
    end
    local BnY = function(sTX)
  local ft8 = (#sTX)
  local vbG = buffer["create"]((math["floor"](((ft8 * 4) / 5)) + 8))
  local zJL = 0
  local psR = 1
  while (psR <= ft8) do
    local rE0 = ((ft8 - psR) + 1)
    if (rE0 > 5) then
      rE0 = 5
    end
    if (rE0 < 2) then
      break
    end
    local Ve8 = 0
    for Bvc = 0, (rE0 - 1) do
      Ve8 = ((Ve8 * 85) + CWq[string["byte"](sTX, (psR + Bvc))])
    end
    for Bvc = rE0, 4 do
      Ve8 = ((Ve8 * 85) + 84)
    end
    local pK8 = (rE0 - 1)
    if (pK8 >= 1) then
      buffer["writeu8"](vbG, zJL, (math["floor"]((Ve8 / 16777216)) % 256))
      zJL = (zJL + 1)
    end
    if (pK8 >= 2) then
      buffer["writeu8"](vbG, zJL, (math["floor"]((Ve8 / 65536)) % 256))
      zJL = (zJL + 1)
    end
    if (pK8 >= 3) then
      buffer["writeu8"](vbG, zJL, (math["floor"]((Ve8 / 256)) % 256))
      zJL = (zJL + 1)
    end
    if (pK8 >= 4) then
      buffer["writeu8"](vbG, zJL, (Ve8 % 256))
      zJL = (zJL + 1)
    end
    psR = (psR + 5)
  end
  return buffer["readstring"](vbG, 0, zJL)
end
    local mfU0 = {}
    mfU0[1] = ecq(28, ecq(249, 68))
    mfU0[2] = ecq(204, ecq(36, 135))
    local UKu = ecq(65, ecq(65, ecq(93, 18108)))
    mfU0[3] = ecq(110, ecq(57, 130))
    mfU0[4] = ecq(118, ecq(118, 251))
    mfU0[5] = ecq(124, ecq(219, 170))
    mfU0[6] = ecq(134, ecq(61, 195))
    local YB2 = ecq(187, ecq(187, ecq(253, 35496)))
    mfU0[7] = ecq(86, ecq(86, 156))
    mfU0[8] = ecq(236, ecq(236, ecq(238, 127)))
    local MGx = ecq(158, 13256)
    local ut80 = (#mfU0)
    setmetatable(mfU0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local c8t0 = {}
    c8t0[1] = ecq(24, ecq(24, 220))
    local d1S = ecq(207, ecq(207, ecq(68, 16769)))
    c8t0[2] = ecq(189, ecq(189, ecq(65, 212)))
    local P0h = ecq(133, ecq(133, 12699))
    c8t0[3] = ecq(112, ecq(112, ecq(238, 57)))
    local Dyd = ecq(54, ecq(54, ecq(167, 55870)))
    c8t0[4] = ecq(180, ecq(180, 7))
    c8t0[5] = ecq(246, ecq(246, ecq(201, 96)))
    c8t0[6] = ecq(170, ecq(170, 155))
    c8t0[7] = ecq(249, 44)
    local utf = ecq(167, ecq(167, ecq(96, 11064)))
    c8t0[8] = ecq(31, 1)
    c8t0[9] = ecq(170, 19)
    c8t0[10] = ecq(126, ecq(48, 118))
    c8t0[11] = ecq(86, ecq(86, ecq(59, 203)))
    c8t0[12] = ecq(223, ecq(223, 38))
    local WED = ecq(246, 49591)
    c8t0[13] = ecq(48, ecq(48, ecq(45, 93)))
    local FLf = ecq(19, ecq(19, ecq(159, 25672)))
    c8t0[14] = ecq(16, 11)
    c8t0[15] = ecq(242, ecq(242, 82))
    c8t0[16] = ecq(102, 94)
    local TE6 = ecq(22, ecq(22, ecq(226, 23267)))
    local tlD0 = (#c8t0)
    setmetatable(c8t0, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local mfU1 = {}
    mfU1[1] = ecq(64, ecq(64, 253))
    mfU1[2] = ecq(93, ecq(93, ecq(53, 249)))
    local CTb = ecq(122, ecq(104, 46534))
    mfU1[3] = ecq(84, ecq(84, ecq(98, 41)))
    mfU1[4] = ecq(149, ecq(149, ecq(53, 73)))
    mfU1[5] = ecq(126, ecq(126, ecq(98, 150)))
    local fYb = ecq(147, ecq(147, 49640))
    mfU1[6] = ecq(216, 34)
    mfU1[7] = ecq(158, ecq(158, ecq(16, 172)))
    mfU1[8] = ecq(51, ecq(51, 177))
    local WLb = ecq(212, ecq(212, 30238))
    mfU1[9] = ecq(82, ecq(2, 50))
    mfU1[10] = ecq(127, ecq(127, ecq(245, 90)))
    local DpS = ecq(48, ecq(59, 51956))
    mfU1[11] = ecq(215, ecq(215, 181))
    mfU1[12] = ecq(125, 219)
    local ut81 = (#mfU1)
    setmetatable(mfU1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local c8t1 = {}
    c8t1[1] = ecq(100, ecq(100, 244))
    c8t1[2] = ecq(109, ecq(109, ecq(226, 27)))
    local JUA = ecq(195, ecq(195, ecq(55, 41352)))
    c8t1[3] = ecq(15, ecq(15, ecq(210, 10)))
    local SGI = ecq(59, ecq(59, ecq(65, 33865)))
    c8t1[4] = ecq(86, ecq(86, 200))
    c8t1[5] = ecq(161, ecq(161, 91))
    c8t1[6] = ecq(54, ecq(54, ecq(169, 185)))
    local McT = ecq(147, ecq(147, ecq(255, 39951)))
    local tlD1 = (#c8t1)
    setmetatable(c8t1, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local MA3 = {}
    MA3[1] = {}
    MA3[1][3] = 0
    MA3[1][8] = "7/\231\209\228\156\237\152\tx.lg\204\199\007\247\207\167\137\170\t\179`\201%\233\213#F"
    MA3[2] = {}
    MA3[2][5] = ((-(((ecq(1228920, dC6[9](1, 15)) + (((((0 / 0) ~= 0) and 0) or 0)))))))
    MA3[2][9] = "\230\025g?\174C\203C_\245\219\135\211\187"
    MA3[2][11] = "\226\236c\024\174?\207S[\213\215\127\211\1836\n"
    local B26 = {}
    B26[1] = BnY("aoZOfmVfO")
    B26[2] = BnY("LwrBCg9")
    B26[3] = BnY("bz.x&G#}s")
    B26[4] = BnY("+5AU9B!Y")
    B26[5] = BnY("+AY)m$RU")
    B26[6] = BnY("GyHnEAS7")
    B26[7] = BnY("e#tFNLfT")
    B26[8] = BnY("g{apW4h6>")
    B26[9] = BnY(".M<%!H*O8")
    B26[10] = BnY("Xtx,5A4mg")
    B26[11] = BnY("V#_+#77")
    B26[12] = BnY("gZ5}Qe/")
    B26[13] = BnY("+/UmLyv")
    B26[14] = BnY("KdWJw:7")
    B26[15] = "\216\254\144"
    B26[16] = "U\183"
    B26[17] = BnY("rOpQ2Mx6")
    B26[18] = BnY("?sQi2")
    B26[19] = BnY("_JGoN@C")
    B26[20] = "O\252\237"
    B26[21] = BnY("el}#tP/")
    B26[22] = BnY(">9ey6,xS")
    B26[23] = BnY("OV91WyZ:")
    B26[24] = " \014"
    B26[25] = BnY("HD%$zpeT){&h")
    local e40 = function(mbu, tEK)
  local sJ7 = ((((((mbu * 2654435) + (tEK * 40503)) + (15532345 * 7919)) + 17)) % 16777216)
  sJ7 = ((((sJ7 * 2654435) + 97)) % 16777216)
  sJ7 = (((sJ7 + math["floor"]((sJ7 / 8192)))) % 16777216)
  return sJ7
end
    for m85 = 1, 2 do
      setmetatable(MA3[m85], {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    end
    setmetatable(MA3, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local Vxx = {}
    do
      local kKX = BnY("r?4ymv62T{JUBYe|:b7J2Sd7<x$75kZxZJ8/y0ZtRf>W|hzuY6*aDm5URm%?OBrwqCFS&Ba7|ZgQtthD4uT3mS=wB)ioaiw<CW*/63VHaUD!pU5zn9jiHFmQN?*NRzn<,_q0wLSlAMgNCEAC;HuJ|Bz6u}3+5|FL)CBq_idOfGdZmSr}8rCEf>W/<y?)UqjQrJFu2MOvmFf0Dkc8g6lc>RWc96xwsKJt%t<pMDY_ebUo,t!iIiGVHbnXm$M<@6r@YKNZ$t?uaPw=bkb6|KI}jT2!@WpFF$M7$>.ZB.0eiDTup>3HtnsZ{.(jYD")
      local rgG = 1
      local function NJv()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        local QlF = (((string["byte"](kKX, rgG) - dC6[12](rgG, 243, 183))) % 256)
        rgG = (rgG + 1)
        return QlF
      end
      local function fzo()
        ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
        while (rgG <= (#kKX)) do
          local QlF = NJv()
          if (QlF == 0) then
            local HVq, kih, Jyc, KCa = NJv(), NJv(), NJv(), NJv()
            Vxx[((#Vxx) + 1)] = {0, (HVq + (kih * 256)), (Jyc + (KCa * 256))}
          else
            local Jyc = (NJv() + (NJv() * 256))
            local KCa = {1}
            for BI4 = 1, Jyc do
              local HVq, kih = NJv(), NJv()
              local u9W, bjC = NJv(), NJv()
              local DUb, KbJ = NJv(), NJv()
              local Qte, bQ2 = NJv(), NJv()
              local TLe, WCv = NJv(), NJv()
              KCa[(BI4 + 1)] = {(HVq + (kih * 256)), (((u9W + (bjC * 256))) + (((DUb + (KbJ * 256))) * 65536)), (Qte + (bQ2 * 256)), (TLe + (WCv * 256))}
            end
            Vxx[((#Vxx) + 1)] = KCa
          end
        end
      end
      local GTh = pcall(fzo)
      if (not GTh) then
        Vxx = {}
      end
    end
    setmetatable(Vxx, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local function W48(sG7, yYh, GW8)
      ---- Protected by Dex Utility  [.gg/2Shh6sVWNa] --                
      local Xak = buffer["create"]((#sG7))
      for m85 = 1, (#sG7) do
        local JgU = (m85 - 1)
        local twM = string["byte"](sG7, m85)
        local hgC
        if (yYh == 1) then
          hgC = ecq(((((((math["floor"](((twM) / 4)) + (((((twM) * 64)) % 256)))) - ((((c8t0[((JgU % tlD0) + 1)] + (((((JgU * 61745) + 438261) + dC6[11](GW8))) % 256)))) % 256))) % 256)), ecq(mfU0[((JgU % ut80) + 1)], (((((JgU * 45918) + 245538) + dC6[10](GW8))) % 256)))
        elseif (yYh == 2) then
          hgC = ecq(((((((math["floor"](((twM) / 4)) + (((((twM) * 64)) % 256)))) - ((((c8t1[((JgU % tlD1) + 1)] + (((((JgU * 478542) + 16217) + dC6[11](GW8))) % 256)))) % 256))) % 256)), ecq(mfU1[((JgU % ut81) + 1)], (((((JgU * 271913) + 454486) + dC6[10](GW8))) % 256)))
        end
        buffer["writeu8"](Xak, JgU, hgC)
      end
      return buffer["readstring"](Xak, 0, (#sG7))
    end
    local Bxi
    Bxi = function(tEK, mbu)
  local gJM = Vxx[tEK]
  if (not gJM) then
    return nil
  end
  if (gJM[1] == 0) then
    return MA3[gJM[2]][gJM[3]]
  end
  local sJ7 = e40(mbu, tEK)
  local kWf = {}
  for S4E = 2, (#gJM) do
    local vdK = gJM[S4E]
    if (vdK[1] == mbu) then
      for Csi = 0, (vdK[3] - 1) do
        local FA6 = ((vdK[2] + Csi) + 1)
        kWf[((#kWf) + 1)] = W48(B26[FA6], ((((vdK[4] + Csi)) % 2) + 1), sJ7)
      end
    end
  end
  return table["concat"](kWf)
end
    local Myt = {}
    Myt[1] = ecq(133, ecq(133, ecq(60, 41)))
    Myt[2] = ecq(193, ecq(193, ecq(208, 217)))
    Myt[3] = ecq(131, ecq(138, 69))
    local Bus = ecq(178, 5223)
    Myt[4] = ecq(29, ecq(10, 86))
    Myt[5] = ecq(115, ecq(115, ecq(230, 11)))
    Myt[6] = ecq(207, ecq(207, 244))
    Myt[7] = ecq(135, 90)
    local ijT = ecq(233, ecq(233, 30826))
    Myt[8] = ecq(212, ecq(212, ecq(234, 121)))
    Myt[9] = ecq(239, ecq(239, 167))
    Myt[10] = ecq(255, ecq(255, 135))
    Myt[11] = ecq(80, ecq(103, 123))
    Myt[12] = ecq(93, 67)
    Myt[13] = ecq(13, ecq(13, 96))
    Myt[14] = ecq(57, ecq(57, 171))
    local fk6 = ecq(16, ecq(16, ecq(115, 14601)))
    Myt[15] = ecq(137, ecq(137, ecq(168, 242)))
    local dii = (#Myt)
    setmetatable(Myt, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local Xot = {}
    Xot[1] = ecq(224, 126)
    local Dlt = ecq(91, 24487)
    Xot[2] = ecq(156, 191)
    Xot[3] = ecq(139, ecq(139, 152))
    local tts = ecq(212, 16212)
    Xot[4] = ecq(138, ecq(138, ecq(216, 235)))
    Xot[5] = ecq(210, 4)
    Xot[6] = ecq(194, ecq(194, ecq(1, 37)))
    local vn1 = (#Xot)
    setmetatable(Xot, {{["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end}})
    local igF = nil
    local rR1 = {}
    local vTo = 9490867
    local ccQ = BnY("3%CNi_y8ZMe0W!Nh>&6fpi*#eN@=pO$1RF/SD,#0IeCS&lqhyGO6ZR1iQ(23_sP%VCwTj.c;r.I.H$$_C0)oPpZDk3GOZwv$+b)}cWyt(E3U>pu$CN#=czC%/=*zipsqLe20,0n4?3xa!Sm|=_/r5.7g6?dwAK|9W1;d_!?GEc|oQarDrT7PW%DTh$@JkbrcBTlROo&S@(unsLGq(R=pmZGq!}W6ad:lR?#uW(Q(f2YTL6k#Hx;J88fOe0V:+_H*g;n?z{d0:}Ep!bK9BTTv+OzfwG?|M0&AR;q|EbT{oWa}PJNs+&Z|NK>X%.it=K}?TWjzv9qcl}Ms96a,.!BTkmf)NKm5=</cMW!(+2OYsJ<x::wV8)mQ0B2+WHT}4wvGH@H&FSOk:mq#i07*f@263le?_9Pec#}e>3/WnxrHq(C1h2ljHvxge=X<.}BA=Uj*bm41gdX/j0a0IWMP3da}fFLn|q=z?{D?{Wto$d6OW_C@jJe37}<jJ|d#CX:rZdGh/j/l5EdLVXIBuRukHAM:|TL&kH8DgOMTbPk15,4tI2$h;%o#x119a}eRX,a@3ex$:yPl5Z2knj6?q$K1I6H<nkC|)tcC?lEIe+}?,!ErXR#AWA&ZzW44zxpAFH%7BtX=i:o}MC|NN{j6<wTo6+9;S3)Ub{:zKY_uSy!9/tvqHCJ6xvzb==WJg4RYEUHTRUN+Lc@JQi$z05n8TGR1gmT{.k)pps*2Y(u))bOZbS{MNFX{H9l}E@utK?v<welYa<u0au6h_$HFKEf3sqo=$>hNP>5*r4tmAM:S!p/luv,g7pM4bJ#>NK=WM%Vg:yZXnD9@>.@.BX$tc,brl!SAQYtuaVLXVvPE<Fr%sif5J0xrW2Y7&v/45+1)qwN|itBHyV:+;c@,TqMzf<1U0C$<+")
    rR1[1] = {["gml"] = ecq(194, 13919709), ["xWe"] = (function()
  local A89 = {}
  A89[1] = ecq(232, ecq(81, 7913546))
  A89[2] = ecq(205, ecq(181, 6402806))
  A89[3] = ecq(161, ecq(56, 4932349))
  A89[4] = ecq(220, 3420965)
  A89[5] = ecq(192, ecq(192, ecq(120, 1950641)))
  return A89
end)(), ["qD7"] = ecq(244, ecq(13, 11472501)), ["rFR"] = ecq(192, ecq(237, 57368)), ["ys2"] = ecq(38, ecq(38, ecq(34, 10001976))), ["jeQ"] = ecq(250, 15430647), ["dsa"] = ecq(153, 123689), ["wHd"] = ecq(11, ecq(11, 54387)), ["taC"] = ecq(54, ecq(141, 10923)), ["KKy"] = ecq(130, ecq(130, 37919))}
    rR1[2] = {["jeQ"] = ecq(114, ecq(63, 15430558)), ["ys2"] = ecq(23, ecq(201, 10001943)), ["eEv"] = {}, ["qD7"] = ecq(183, ecq(160, 11472625)), ["xWe"] = (function()
  local dAD = {}
  return dAD
end)(), ["aVP"] = ecq(200, ecq(200, ecq(44, 94))), ["dsa"] = ecq(247, ecq(247, 123710)), ["gml"] = ecq(178, ecq(178, 13919518))}
    rR1[3] = {["ys2"] = ecq(173, 10002137), ["xWe"] = (function()
  local s9f = {}
  return s9f
end)(), ["n7v"] = ecq(243, 9), ["jeQ"] = ecq(101, ecq(101, ecq(114, 15430612))), ["dsa"] = ecq(2, 123756), ["bnV"] = ecq(215, ecq(27, 101)), ["gml"] = ecq(75, ecq(75, 13919517)), ["qD7"] = ecq(197, 11472637)}
    rR1[4] = {["ys2"] = ecq(156, 10002009), ["bez"] = {82}, ["jeQ"] = ecq(77, 15430342), ["qD7"] = ecq(10, ecq(10, 11472556)), ["dsa"] = ecq(71, ecq(141, 123513)), ["gml"] = ecq(127, ecq(127, 13919516)), ["xWe"] = (function()
  local dBB = {}
  return dBB
end)(), ["Euv"] = ecq(99, ecq(127, 60))}
    rR1[5] = {["xWe"] = (function()
  local ZlK = {}
  return ZlK
end)(), ["RTF"] = ecq(103, ecq(103, 45)), ["gml"] = ecq(96, ecq(96, ecq(119, 13919596))), ["Mys"] = {93, 1, 231}, ["dsa"] = ecq(43, ecq(43, 123323)), ["sbL"] = ecq(14, ecq(14, ecq(74, 25948))), ["qD7"] = ecq(57, ecq(57, 11472518)), ["q7B"] = true, ["XKk"] = ecq(71, ecq(71, ecq(133, 87))), ["ys2"] = ecq(19, 10002019), ["Kmz"] = true, ["jeQ"] = ecq(204, 15430450)}
    rR1[6] = {["gml"] = ecq(171, ecq(141, 13919548)), ["ojZ"] = false, ["jeQ"] = ecq(85, ecq(85, 15430554)), ["xWe"] = (function()
  local mdj = {}
  return mdj
end)(), ["dsa"] = ecq(163, ecq(61, 123302)), ["ys2"] = ecq(197, ecq(45, 10002079)), ["qD7"] = ecq(20, ecq(20, ecq(55, 11472623))), ["yiY"] = true}
    setmetatable(rR1, {["__tostring"] = function()
  while true do

  end
end, ["__newindex"] = function()
  while true do

  end
end})
    local sOa = "\153\000W\000\127\000n\000\152\000\146\135\000x\000\000\000\016f\000\000zb\000\000\138\000JMQ\t\000\031\023\003\000\000\000GyF\020(\128$*\005\000&\008'/}\025\000\139\000\006H\000\002\000\000\140ckps\\To\000\1363\000\000\000\000\000\000\014\158\011Z\030\000_\018\1372v\000\141.L\000V@>5\000\000+\147U\000\000\000\1494\000\000\000\012\000{t\000R:\133\000\000\151`0\000P\026\000[\129\015\131?\0008\000m6\007\000\000D\000B\000\027\000\000K\000\000\148\000e1\004C\000=\024a\000I\000\000Y\0009<i;\021\144\000g\000|\000\154]\000\130h!\157\028%,\159\"A~S\000\000\022\000\000j\160\155\000\000^rX\156\019\000l\0007\001\000\000\000E\029\000\000\132\143\000\000u\017\000 \000\000\000\000\r\150\000O\000\000-q)#\145\000\142d\000\161\000\000\nw\134N"
    return {dC6, MA3, Vxx, Bxi, rR1, Myt, dii, Xot, vn1, ccQ, vTo, sOa, nil, 39, 691, 730, 673, 144, 2, 128, 31395, 705802, 85462, 597331, 3, 0, 2, 6}
  end
  if IXh then
    local tHa_d = tHa()
    local pOb = hZt(tHa_d[1], tHa_d[2], tHa_d[3], tHa_d[4], tHa_d[5], tHa_d[6], tHa_d[7], tHa_d[8], tHa_d[9], tHa_d[10], tHa_d[11], tHa_d[12], tHa_d[13], tHa_d[14], tHa_d[15], tHa_d[16], tHa_d[17], tHa_d[18], tHa_d[19], tHa_d[20], tHa_d[21], tHa_d[22], tHa_d[23], tHa_d[24], tHa_d[25], tHa_d[26], tHa_d[27], tHa_d[28])
    local HTe = table["pack"](pOb, tHa_d[5][1], {})
    return HTe[1](HTe[2], HTe[3])
  end
end)()