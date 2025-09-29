function canCreateAbstract(self, abstractClass)
    if not isCalledFromSubclass(self, abstractClass) then
        error("Cannot create an instance of an abstract class")
        return false
    end
    return true
end

function isCalledFromSubclass(self, otherClass)
    if self == otherClass then
        return false
    end
    return true
end

function getReturnValues(self, otherClass, public, protected)
    if (isCalledFromSubclass(self, otherClass)) then
        return public, protected
    else
        return public
    end
end