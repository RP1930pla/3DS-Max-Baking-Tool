------------------------------------------------------------
-- Map Channel to Color
------------------------------------------------------------

plugin CommonBakeMap CommonMap_EmissionBleed
classID: #(0x60af715f, 0x3343716c)
name: "Emission Bleed"
toolTip: "Bakes Emission Bleed as the Desolation Shaders want"
useGamma: true
backgroundColor: [0,0,0]
(
)

plugin CommonBakeMapOperator EmissionBleed
classID: #(0x76c37e39, 0x2b8c47e2)
commonMapClassID: CommonMap_EmissionBleed.classid
rendererClassID: #(2980329694L, 2688902778L) --arnold.classid
bakeElementClassID: #(1236154164L, 1693992786L) --Arnold_RGBA.classid

(
    on requireSceneChange do
    (
        return true
    )
    local initalMaterial = undefined
    on preBake bakeElem do
    (
        initialMaterial = mtl = bttmap.sceneObject.material


        --Will be correct once installed on the general scripts folder of the installation
        materialPath = getFileNamePath(getThisScriptFilename()) + "BakingMaterials.mat"
        print(materialPath)
        --materialPath = "C:\Users\Raul\Desktop\BakingTool\materiallibraries\BakingMaterials.mat"
        BakingLibrary = loadTempMaterialLibrary materialPath

        bttmap.sceneObject.material = BakingLibrary[2]

    )

    on postBake do
    (

        bttmap.sceneObject.material = initialMaterial 
        
    )    
)

plugin CommonBakeMapOperator ScanlineCurvature
classID: #(0x2434dfdb, 0x666fbb3d)
commonMapClassID: CommonMap_Curvature.classid
rendererClassID: #(1, 0) --Scanline.classid
bakeElementClassID: #(1177994923, -560576801) --Map Override

(
    on requireSceneChange do
    (
        return true
    )

    on preBake bakeElem do
    (


    )


    on postBake do
    (


    )    
)