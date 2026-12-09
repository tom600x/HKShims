# HKShims

A parametric OpenSCAD model for generating square or rectangular shims for 3D printing. The default shim measures **22 x 22 x 2.0 mm**, with sharp corners and no hole. All dimensions are in millimetres.

## Requirements

- [OpenSCAD](https://openscad.org/downloads.html) for editing the model and exporting STL files.
- Windows to use the included batch export script.

## Files

- [shim.scad](shim.scad) - Parametric shim model.
- [export_shims.bat](export_shims.bat) - Windows script that exports several thickness variants.

## Customize the shim

Open `shim.scad` in OpenSCAD and change the parameters in the editor or Customizer:

| Parameter | Default | Description |
| --- | --- | --- |
| `shim_length` | `22` | Length along X. |
| `shim_width` | `22` | Width along Y. |
| `shim_thickness` | `2.0` | Thickness along Z. |
| `corner_radius` | `0` | Corner radius; `0` gives sharp corners. The model limits the radius to fit the outline. |
| `hole_diameter` | `0` | Diameter of a central through-hole; `0` disables it. |
| `center_part` | `true` | Center the outline on the XY origin. Set to `false` to place its lower-left bounding corner at X=0, Y=0. |

The base is at Z=0 in either placement mode. Use positive length, width, and thickness values, and keep any hole small enough to leave material around it.

Render the model with **F6**, then choose **File > Export > Export as STL**.

## Batch export on Windows

1. Edit `export_shims.bat` and set `OPENSCAD` to your installed `openscad.com` path. Use the console executable (`.com`), not `openscad.exe`.
2. Open PowerShell in this repository's folder and run:

   ```powershell
   .\export_shims.bat
   ```

3. Find the exported STL files in the current folder. Existing files with the same names are overwritten.

The script uses relative paths, so run it from the folder containing `shim.scad`. Edit or add export commands to generate other sizes.

### Current export presets

The script currently contains filename/thickness mismatches. The `-D shim_thickness` value controls the geometry, not the output filename:

| Output file | Thickness with the current model defaults |
| --- | --- |
| `shim_22x22x2.0.stl` | 2.0 mm (model default; no override) |
| `shim_22x22x1.7.stl` | 1.6 mm |
| `shim_22x22x1.9.stl` | 1.8 mm |
| `shim_22x22x2.1.stl` | 2.0 mm |
| `shim_22x22x2.2.stl` | 2.2 mm |

Align the filenames and override values before relying on the names to identify printed parts. All presets inherit length, width, and other options from `shim.scad`.

## Export a custom size

For example, export a 22 x 22 x 1.8 mm shim from PowerShell, replacing the executable path with your installation:

```powershell
& "C:\Program Files\OpenSCAD\openscad.com" -o shim_22x22x1.8.stl -D shim_length=22 -D shim_width=22 -D shim_thickness=1.8 shim.scad
```

Additional `-D` arguments can override other model parameters, such as `-D corner_radius=2` or `-D hole_diameter=5`.

## Open source and license

HKShims is open source and licensed under the [MIT License](https://opensource.org/license/mit). You may use, copy, modify, distribute, and sell the software, provided you retain the copyright and permission notices. The software is provided "as is", without warranty.
