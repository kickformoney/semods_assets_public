$modDir = "D:\GitHub\projects\semods_assets_public\Blocks\Assets"

function CreateLinks($fileList)
{
	$quote = '"'

	foreach ($file in $fileList)
	{
    		$cmd = "mklink " + $quote + $assetDir + "\" + $file.Name + $quote + " " + $quote + $file.FullName + $quote
    		cmd /c $cmd
	}	
}

$exclude = @("*Test*", "*Copy*")
$fileList = gci -Recurse -Path $modDir -filter *.blend -exclude $exclude
$assetDir = "C:\Blender\Assets\Meshes"
CreateLinks($fileList)

$fileList = gci -Recurse -Path $modDir -filter *.tiff
$assetDir = "C:\Blender\Assets\Textures\Models\Cubes"
CreateLinks($fileList)