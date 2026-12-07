type State = { onEnter: (() -> ())?, onExit: (() -> ())?, onUpdate: ((dt: number) -> ())? }

local StateMachine = {}
StateMachine.__index = StateMachine

function StateMachine.new()
    return setmetatable({ states = {} :: { [string]: State }, current = nil :: string? }, StateMachine)
end

function StateMachine:add(name, state)
    self.states[name] = state
end

function StateMachine:transition(stateName)
    local currentState = self.current and self.states[self.current]
    if currentState and currentState.onExit then
        currentState.onExit()
    end
    self.current = stateName
    local nextState = self.states[stateName]
    if nextState and nextState.onEnter then
        nextState.onEnter()
    end
end

function StateMachine:update(dt)
    if not self.current then
        return
    end
    local state = self.states[self.current]
    if state and state.onUpdate then
        state.onUpdate(dt)
    end
end
