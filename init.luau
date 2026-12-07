local CollectionService = game:GetService("CollectionService")

local TAG = "AutoGridLayout"

local camera = workspace.CurrentCamera

local AutoGridLayout = {}

local function updateGridLayout(gridLayout: UIGridLayout)
	local container = gridLayout.Parent
	local absoluteSize = container.AbsoluteSize

	local aspectRation = gridLayout:GetAttribute("AspectRation") or 1
	local columns = gridLayout:GetAttribute("Columns") or 7
	local padding = gridLayout:GetAttribute("Padding") or 10

	local viewportSize = camera.ViewportSize
	padding = padding * (viewportSize.X / 1920)

	local cellWidth = (absoluteSize.X - (columns - 1) * padding) / columns
	local cellHeight = cellWidth / aspectRation

	gridLayout.CellSize = UDim2.fromOffset(cellWidth, cellHeight)
	gridLayout.CellPadding = UDim2.fromOffset(padding, padding)
end

local function updateAll()
	for _, gridLayout in pairs(CollectionService:GetTagged(TAG)) do
		updateGridLayout(gridLayout)
	end
end

function AutoGridLayout:init()
	updateAll()
	CollectionService:GetInstanceAddedSignal(TAG):Connect(updateGridLayout)
	camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateAll)

	for _, gridLayout in CollectionService:GetTagged(TAG) do
		gridLayout.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			updateGridLayout(gridLayout)
		end)
	end
end

return AutoGridLayout
