# Space Engineers Modding Assets

A collection of Blender assets and resources created for Space Engineers modding projects

These assets are made available for unrestricted use, including personal and commercial projects. See [LICENSE.md](LICENSE.md) for licensing terms

## Blender Asset Setup

Some projects in this repository are configured to use external assets through Blender's asset directories

Rather than maintaining duplicate copies of files, symbolic links are used to reference the original assets in their respective project directories

A PowerShell script (`CreateAssetLinks.ps1`) is included to assist in this process

### Directory Configuration

The script uses the following directories by default:

| Purpose | Directory |
|---|---|
| Source assets | `D:\GitHub\projects\semods_assets_public\Blocks\Assets` |
| Blender meshes | `C:\Blender\Assets\Meshes` |
| Blender model textures | `C:\Blender\Assets\Textures\Models\Cubes` |

You may need to modify these paths to match your own installation and project directory

### Setting Up Asset Links

1. Make sure Blender is installed and that the destination asset directories exist
2. Open `CreateAssetLinks.ps1` in a text editor
3. Update `$modDir` to point to the appropriate source `Assets` directory
4. Update `$assetDir` for each destination directory
5. Open PowerShell and navigate to the directory containing the script
6. Run the script:

   ```powershell
   .\CreateAssetLinks.ps1
   ```

The script recursively searches the source directory and creates symbolic links for:

- **Blender meshes (`.blend`):** Linked into the Blender Meshes directory
- **Textures (`.tiff`):** Linked into the Blender model textures directory

Blender files containing `Test` or `Copy` in their filenames are excluded from the mesh links

### Windows Permissions

Creating symbolic links may require an elevated PowerShell session (Run as Administrator)

### Using the Assets in Blender

Once the links have been created, the linked files are accessible through Blender

To configure the mesh directory as an Asset Library:

1. Open Blender
2. Navigate to **Edit → Preferences → File Paths → Asset Libraries**
3. Add the Blender mesh directory (for example, `C:\Blender\Assets\Meshes`)

The linked `.blend` files can then be accessed through Blender's Asset Browser, provided they contain appropriately marked and saved assets

The script only creates filesystem links. It does not automatically mark objects, collections, or materials as assets within Blender

### Important Notes

- The symbolic links point to the original files in the project directory
- Keep the source files in place while using the linked assets
- Moving or deleting source files will break the corresponding links
- Files with duplicate names in different source directories may conflict because the script places them into a common destination directory
- Running the script repeatedly could potentially produce errors if the destination links already exist

## Disclaimer

I am no longer actively creating mods for Space Engineers.  These assets are provided as-is, with no expectation of ongoing maintenance, updates, troubleshooting, or technical support

You are welcome to use and modify these assets as you see fit, but support for their use or integration into your own projects should not be expected