type Item = { id: string, name: string, quantity: number, weight: number }

local Inventory = {}
Inventory.__index = Inventory

function Inventory.new(capacity)
    return setmetatable({ capacity = capacity, items = {} :: { [string]: Item }, totalWeight = 0 }, Inventory)
end

function Inventory:add(item)
    local newWeight = self.totalWeight + item.weight * item.quantity
    if newWeight > self.capacity then
        return false
    end
    if self.items[item.id] then
        self.items[item.id].quantity = self.items[item.id].quantity + item.quantity
    else
        self.items[item.id] = item
    end
    self.totalWeight = self.totalWeight + item.weight * item.quantity
    return true
end

function Inventory:remove(itemId, amount)
    local item = self.items[itemId]
    if not item or item.quantity < amount then
        return false
    end
    item.quantity = item.quantity - amount
    self.totalWeight = self.totalWeight - item.weight * amount
    if item.quantity == 0 then
        self.items[itemId] = nil
    end
    return true
end

function Inventory:get(id)
    return self.items[id]
end

function Inventory:list()
    local result = {}
    for id, item in pairs(self.items) do
        table.insert(result, item)
    end
    return result
end
