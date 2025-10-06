
--integer bakecount
bakecount = 0

sourceBitmap = undefined
destBitmap = undefined
emissionBitmap = undefined

CurvFile = undefined
EmissionFile = undefined
AOFile = undefined
ImageResolution = undefined
CombinedPath = undefined
FormatString = "undefined"
RenderHighPath = sysInfo.currentdir + "\scripts\DesolationBakingTool\\ArnoldHigh.rps"
RenderLowPath = sysInfo.currentdir + "\scripts\DesolationBakingTool\\ArnoldStandard.rps"

fn append_maps FileString Size UVCh Padding=
(
	ArrayObjects = getcurrentSelection()
	selectionObj = ArrayObjects[1]
	
	
	BakeToTexture.deleteAllMaps()

	-- Curvature Map Index 2
	BakeToTexture.addMapByClassID selectionObj #(0x48197a0d, 0x457af41b)
	-- Emission Map Index 3
	BakeToTexture.addMapByClassID selectionObj #(0x60af715f, 0x3343716c)
	-- AO Map Index 1
	BakeToTexture.addMapByClassID selectionObj #(0x685b703cL, 0x55a14bc7L)
	
	AO = (BakeToTexture.getMaps selectionObj)[3]
	Curvature = (BakeToTexture.getMaps selectionObj)[1]
	Emission = (BakeToTexture.getMaps selectionObj)[2]
	
	
	
	--Render Settings
	AO.fileType = FileString
	Curvature.fileType = FileString
	Emission.fileType = FileString
	
	ImageSize = Size as Integer
	
	AO.setImageSize ImageSize ImageSize
	Curvature.setImageSize ImageSize ImageSize
	Emission.setImageSize ImageSize ImageSize
	
	UVchannel = UVCh
	
	AO.uvChannel = UVCh as integer
	Curvature.uvChannel = UVCh as integer
	Emission.uvChannel = UVCh as integer
	
	AO.edgePadding = Padding as integer
	Curvature.edgePadding = Padding as integer
	Emission.edgePadding = Padding as integer
	
	AO.fileName = selectionObj.name + "_AO"
	Curvature.fileName = selectionObj.name + "_Curvature"
	Emission.fileName = selectionObj.name + "_Emission"
	
)

-- Function that loads images after render
fn loadBitmaps Size =
(
	IntSize = Size as integer
	-- C1
	sourceBitmap = openBitMap AOFile
	--C2
	destBitmap = openBitMap CurvFile gamma:1.0
	emissionBitmap = openBitMap EmissionFile gamma:1.0
	forceReloadBitmapFile sourceBitmap
	forceReloadBitmapFile destBitmap
	forceReloadBitmapFile emissionBitmap
)

--Composite function AO / CURVATURE
fn compfn c1 p1 c2 p2 = 
(
	res = c2
	res.r = c2.r
	res.g = c1.r
	res.b = 1 as float
	res.a = 1 as float
	
	res
)

fn compfnEmission c1 p1 c2 p2 = 
(
	res = c1
	res.b = c2.r
	res.a = c2.g
	
	res
)

fn compositeLayers ImgRes=
(
		ArrayObjects = getcurrentSelection()
		selectionObj = ArrayObjects[1]
		ProjectFolder = pathConfig.getCurrentProjectFolder() as string
	
		freeSceneBitmaps() 
		loadBitmaps ImgRes
		pasteBitmap sourceBitmap destBitmap [0,0] [0,0] type:#function function:compfn
		pasteBitmap destBitmap emissionBitmap [0,0] [0,0] type:#function function:compfnEmission
		
		resolution = ImgRes as integer
		CombinedBitmap = bitmap resolution resolution
		copy emissionBitmap CombinedBitmap
		CombinedBitmap.filename = ProjectFolder + "\sceneassets\images\\" + selectionObj.name + "_BakeData." + FormatString
		save CombinedBitmap
		--display emissionBitmap
)

fn changeMaterial successfulBake MapFileString=
(
	
	if successfulBake then
	(	
		selObj = $selection[1]
		if bakecount == 0 then
		(
			CurvFile = MapFileString
			print(RenderLowPath)
			--renderPresets.Load 0 RenderLowPath #{32}
		)
		if bakecount == 1 then
		(
			EmissionFile = MapFileString
			print(RenderHighPath)
			--renderPresets.Load 0 RenderHighPath #{32}
		)
		if bakecount == 2 then
		(
			--renderPresets.Load 0 RenderLowPath #{32}
			AOFile = MapFileString
			print(RenderLowPath)
			compositeLayers ImageResolution
		)
		
		bakecount += 1
		print(MapFileString)
		return true
		
		
	)else return false	
	
)

fn render_images =
(
	BakeToTexture.bake onMapBakedCallback:changeMaterial
)









try(DestroyDialog BakingMenu)catch()
rollout BakingMenu "Desolation Baking Tool" width:208 height:272
(
	label 'lbl1' "Desolation Baking Tool" pos:[16,8] width:176 height:24 align:#left
	GroupBox 'grpResForm' "Resolution and format" pos:[8,32] width:192 height:80 align:#left
	dropdownList 'ddlFormat' "Image Format" pos:[24,56] width:72 height:40 items:#("PNG", "JPG", "EXR") align:#left
	dropdownList 'ddlRes' "Resolution" pos:[112,56] width:72 height:40 items:#("512", "1024", "2048", "4096") align:#left
	GroupBox 'grpRender' "Render Settings" pos:[8,128] width:192 height:80 align:#left
	dropdownList 'ddlPadding' "Padding" pos:[128,152] width:64 height:40 items:#("0", "1", "2", "4", "8", "16", "32", "64", "128") align:#left
	spinner 'spnUV' "UV Channel" pos:[16,149] width:39 height:16 range:[1,4,1] type:#integer scale:1 align:#left
	button 'btnRender' "Render Maps" pos:[8,216] width:184 height:40 align:#left
	
	
	
	on btnRender pressed do
	(
		bakecount = 0
		
		CurvFile = undefined
		EmissionFile = undefined
		AOFile = undefined
		
		selObj = $selection[1]
		
		if selObj != undefined then
			(
				FormatString = ddlFormat.selected as string
				renderPresets.Load 0 RenderHighPath #{32}
				ImageResolution = ddlRes.selected as integer
				append_maps (ddlFormat.selected) (ddlRes.selected) (spnUV.value) (ddlPadding.selected)
				render_images()
				BakeToTexture.openOutputLocation()
			)
		else
		(
			messageBox "Select a Object first"
		)
		
		--BakeToTexture.showDialog()
		--BakeToTexture.openOutputLocation()

	)
)

CreateDialog BakingMenu















