local EventEmitter = {}
EventEmitter.__index = EventEmitter

function EventEmitter.new()
    return setmetatable({ listeners = {} :: { [string]: { () -> () } } }, EventEmitter)
end

function EventEmitter:on(event, listener)
    if not self.listeners[event] then
        self.listeners[event] = {}
    end
    table.insert(self.listeners[event], listener)
    return function()
        local listeners = self.listeners[event]
        for i, callback in ipairs(listeners) do
            if callback == listener then
                table.remove(listeners, i)
                break
            end
        end
    end
end

function EventEmitter:emit(event, data)
    local listeners = self.listeners[event]
    if not listeners then
        return
    end
    for i, listener in ipairs(listeners) do
        listener(data)
    end
end

function EventEmitter:clear(event)
    self.listeners[event] = {}
end
