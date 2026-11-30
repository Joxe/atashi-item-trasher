--[[
	Modify the value on the next line to set how many soul shards you want!
]]--

local soulShardLimit = 10 -- In slots, so the actual value is x3

--[[
	You scrolled too far!
]]--
local soulShardItemId = "6265"

local shitItems = {
	2672, -- Stringy Wolf Meat
	3667, -- Tender Crocolisk Meat
	3685, -- Raptor Egg
	3730, -- Big Bear Meat
	3731, -- Lion Meat
	4655, -- Giant Clam Meat
	5503, -- Clam Meat
	5504, -- Tangy Clam Meat
	5637, -- Large Fang
	7072, -- Naga Scale
	7974, -- Zesty Clam Meat
	5784, -- Slimy Murloc Scale
	6530, -- Nightcrawlers
	7307, -- Flesh Eating Worms
	7974, -- Zesty Clam Meat
	12184, -- Raptor Flesh
	12203, -- Red Wolf Meat
	12208, -- Tender Wolf Meat
	12037, -- Mystery Meat
	12202, -- Tiger Meat
	17056, -- Light Feather
	17057, -- Shiny Fish Scales
	17058, -- Fish Oil
}

local function OnEvent(self, event, ...)
	if CursorHasItem() then
		-- Make sure we don't delete things that happen to be on the cursor at the time.
		return
	end

	local k = 0 

	for bagIdx = 0, 4 do 
		for slotIdx = 1, C_Container.GetContainerNumSlots(bagIdx) do
			local itemId = C_Container.GetContainerItemID(bagIdx, slotIdx)
			--[[
			if soulShardItemId == itemId then
				k = k + 1

				if k > soulShardLimit then
					--PickupContainerItem(bagIdx, slotIdx)
					--DeleteCursorItem()
				end
			end
			]]--
			for shitItemIdx = 1, #shitItems do
				if shitItems[shitItemIdx] == itemId then
					--itemName, itemLink, itemQuality, itemLevel, itemMinLevel, itemType, itemSubType, itemStackCount, itemEquipLoc, itemTexture, sellPrice, classID, subclassID, bindType, expansionID, setID, isCraftingReagent = C_Item.GetItemInfo(itemId)
					local itemLocation = ItemLocation:CreateFromBagAndSlot(bagIdx, slotIdx);
					local itemName = C_Item.GetItemName(itemLocation)
					print("Trashed "..itemName.." (ID: "..itemId..")")
					local itemGUID = C_Item.GetItemGUID(itemLocation)
					C_Item.DeleteItem(itemGUID)
					-- We can only trash one item per click as per addon rules
					return
				end
			end
		end
	end
end

local f = CreateFrame("Button", "atashi-trash")
f:RegisterEvent("BAG_UPDATE")
f:SetScript("OnClick", OnEvent)