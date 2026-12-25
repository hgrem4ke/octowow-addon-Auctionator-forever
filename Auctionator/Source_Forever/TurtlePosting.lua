-- Record a sale only after its native creation event and matching owned-auction row.
local listener = CreateFrame("Frame")
local attempts, created, recorded = {}, {}, {}
local queryQueued = false
local generation = 0

function Auctionator.Selling.ObserveTurtlePost(link)
  local itemID = C_Item.GetItemInfoInstant(link)
  if itemID then attempts[itemID] = GetTime() + 30 end
end

local function record(row)
  local itemID = row.itemKey and row.itemKey.itemID
  if not itemID or not attempts[itemID] or GetTime() > attempts[itemID] then return end
  local link = row.itemLink or ("item:" .. itemID)
  local price = row.buyoutAmount or row.bidAmount
  if not price or price <= 0 or not row.quantity or row.quantity < 1 then return end
  local info = {itemLink = link, quantity = row.quantity, buyoutAmount = row.buyoutAmount or 0, bidAmount = row.bidAmount}
  recorded[row.auctionID] = true
  if Auctionator.Config.Get(Auctionator.Config.Options.AUCTION_CHAT_LOG) then
    Auctionator.Utilities.Message(Auctionator.Selling.ComposeAuctionPostedMessage(info))
  end
  Auctionator.EventBus:Fire(listener, Auctionator.Selling.Events.AuctionCreated, info)
  Auctionator.EventBus:Fire(listener, Auctionator.Selling.Events.RefreshHistory)
end

listener:RegisterEvent("AUCTION_HOUSE_AUCTION_CREATED")
listener:RegisterEvent("OWNED_AUCTIONS_UPDATED")
listener:RegisterEvent("AUCTION_HOUSE_CLOSED")
listener:SetScript("OnEvent", function(_, event, id)
  if event == "AUCTION_HOUSE_CLOSED" then
    attempts, created, recorded = {}, {}, {}
    generation = generation + 1
    queryQueued = false
  elseif event == "AUCTION_HOUSE_AUCTION_CREATED" then
    if not id or id <= 0 or recorded[id] then return end
    local hasAttempt = false
    for itemID,deadline in pairs(attempts) do
      if GetTime() > deadline then attempts[itemID] = nil else hasAttempt = true end
    end
    if not hasAttempt then return end
    created[id] = true
    if not queryQueued then
      queryQueued = true
      local current = generation
      C_Timer.After(0, function()
        if current ~= generation then return end
        queryQueued = false
        Auctionator.AH.QueryOwnedAuctions({})
      end)
    end
  elseif event == "OWNED_AUCTIONS_UPDATED" and next(created) then
    for _, row in ipairs(C_AuctionHouse.GetOwnedAuctions() or {}) do
      if created[row.auctionID] and not recorded[row.auctionID] then
        record(row)
        created[row.auctionID] = nil
      end
    end
  end
end)
Auctionator.EventBus:RegisterSource(listener, "Turtle auction confirmations")
