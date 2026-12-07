local Timer = {}
Timer.__index = Timer

function Timer.new(duration)
    return setmetatable({
        duration = duration,
        elapsed = 0,
        running = false,
        callbacks = {},
    }, Timer)
end

function Timer:onComplete(callback)
    table.insert(self.callbacks, callback)
end

function Timer:update(dt)
    if not self.running then
        return
    end
    self.elapsed = self.elapsed + dt
    if self.elapsed >= self.duration then
        self.running = false
        for i, callback in ipairs(self.callbacks) do
            callback()
        end
    end
end

function Timer:start()
    self.elapsed = 0
    self.running = true
end

function Timer:stop()
    self.running = false
end

function Timer:progress()
    return math.clamp(self.elapsed / self.duration, 0, 1)
end
