ForageSiloExtensionSettingsEvent = {}
local ForageSiloExtensionSettingsEvent_mt = Class(ForageSiloExtensionSettingsEvent, Event)

InitEventClass(ForageSiloExtensionSettingsEvent, "ForageSiloExtensionSettingsEvent")

function ForageSiloExtensionSettingsEvent.emptyNew()
    return Event.new(ForageSiloExtensionSettingsEvent_mt)
end

function ForageSiloExtensionSettingsEvent.new(feedFillTypes, allFillTypes)
    local self = ForageSiloExtensionSettingsEvent.emptyNew()
    self.feedFillTypes = feedFillTypes == true
    self.allFillTypes = allFillTypes == true
    return self
end

function ForageSiloExtensionSettingsEvent:readStream(streamId, connection)
    self.feedFillTypes = streamReadBool(streamId)
    self.allFillTypes = streamReadBool(streamId)
    self:run(connection)
end

function ForageSiloExtensionSettingsEvent:writeStream(streamId, connection)
    streamWriteBool(streamId, self.feedFillTypes)
    streamWriteBool(streamId, self.allFillTypes)
end

function ForageSiloExtensionSettingsEvent:run(connection)
    if connection:getIsServer() then
        ForageSiloExtension:applyServerSettings(self.feedFillTypes, self.allFillTypes)
    end
end
