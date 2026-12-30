local WIM = WIM;
local utils = WIM.utils;

utils.compat = {}

--------------------------------------
--     Compatibility Functions      --
--------------------------------------

function utils.compat.GetMouseTopFocus()
	-- Interface 11.0+
	if (GetMouseFoci) then
		return GetMouseFoci()[1]

		-- Legacy method
	else
		return GetMouseFocus()
	end
end


--------------------------------------
--           WIM's tooltip          --
--------------------------------------

-- WIM must not use the game's GameTooltip. Showing or hiding it from addon code
-- leaves fields on it that are tainted by WIM. When the client then reuses it
-- for something in the world, that taint can reach Blizzard's tooltip code,
-- which is refused access to secret values and errors with "attempt to index
-- local 'color' (a secret table value, while execution tainted by 'WIM')".
local tooltip;

function WIM.GetTooltip()
	if(not tooltip) then
		tooltip = CreateFrame("GameTooltip", "WIMTooltip", UIParent, "GameTooltipTemplate");
	end
	return tooltip;
end

---------------------------------------
--- Questie Compatibility Functions ---
---------------------------------------

-- returns true if the link was handled, false otherwise
function utils.compat.Questie_OnHyperlinkClick(link, button)
	if(Questie and Questie.started and IsShiftKeyDown() and ChatEdit_GetActiveWindow() and button == "LeftButton") then
		local QuestieLink = QuestieLoader:CreateModule("QuestieLink");

		local linkType, questId, _ = string.split(":", link)
        if linkType and linkType == "questie" and questId then
            Questie.Debug(Questie.DEBUG_DEVELOP, "[QuestieTooltips:OnHyperlinkClick] [From WIM] Relinking Quest Link to chat:", link)
            questId = tonumber(questId)

            local questLink = QuestieLink.GetQuestLinkStringById(questId)
            if questLink then
                ChatEdit_InsertLink(questLink)
				return true;
            end
        end
	end

	return false;
end
