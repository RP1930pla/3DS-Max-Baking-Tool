## Desolation Baking Tool
This a 3DS Max tool written in Maxscript to command Arnold to render and pack Curvature, Ambient Occlusion and Emission indirect lighting into a single texture to use on your Unity shaders.

## Installation
 - Download latest release, copy the **DesolationBakingTool** folder inside *C:\Program Files\Autodesk\3ds Max 2022\scripts* 
 - Press "M" to open the Slate Material Editor
 - Right Click on the Material/Map Browser panel
 - Click on "Open Material Library..."
 - Go to the place where you downloaded the tool, go to **Additional Passes and open BakingMaterials.mat**

<img width="1229" height="606" alt="3DS Max Installation Folder" src="https://github.com/user-attachments/assets/9d346d27-1200-42aa-97e6-27d7077d403a" />
<img width="1099" height="593" alt="MatLib" src="https://github.com/user-attachments/assets/15615dca-da9b-42e6-9dba-9bcd9b17edf0" />
<img width="581" height="646" alt="AddPasses" src="https://github.com/user-attachments/assets/5c68a886-b30a-4b99-9843-29a8930114e9" />

## How to use the tool
 - Paint the faces that you want to emit light with Alpha value 0 and Color Black on the vertex colors.
 - Go to Desolation Baking Tool on the top bar, select your settings.
 - Click Render Maps
 - Once Arnold is finished it will open the project folder where the baked map is located

<img width="2560" height="1392" alt="Select Vertex Color" src="https://github.com/user-attachments/assets/ab9d50a1-c3fa-4bc6-8bb5-731c1e69da18" />
<img width="210" height="304" alt="Render Maps" src="https://github.com/user-attachments/assets/332d57e0-248e-46a1-8e6d-ad6ff5274b6b" />
