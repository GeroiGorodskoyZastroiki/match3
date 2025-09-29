-- Базовый интерфейс для поведения элементов
local ElementBehavior = {}
ElementBehavior.__index = ElementBehavior

function ElementBehavior:onMatch(matchedElements)
    -- Абстрактный метод - вызывается при совпадении
    error("Must be implemented by subclass")
end

function ElementBehavior:onSwap()
    -- Вызывается при перемещении элемента
end

function ElementBehavior:onCreate()
    -- Вызывается при создании элемента
end