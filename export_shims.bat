@echo off
REM ============================================================
REM  Export shim STLs from shim.scad with OpenSCAD (Windows)
REM  Put this file in the same folder as shim.scad, then
REM  double-click it or run it from Command Prompt.
REM ============================================================

REM Path to openscad.com (the console version - use .com, not .exe)
set OPENSCAD="C:\Tom\openscad-2021.01\openscad.com"

REM --- Default 22 x 22 x 2.0 mm ---
%OPENSCAD% -o shim_22x22x2.0.stl shim.scad

REM --- Other thicknesses (edit or add lines as needed) ---
%OPENSCAD% -o shim_22x22x1.6.stl -D shim_thickness=1.6 shim.scad
%OPENSCAD% -o shim_22x22x1.8.stl -D shim_thickness=1.8 shim.scad
%OPENSCAD% -o shim_22x22x2.0.stl -D shim_thickness=2.0 shim.scad
%OPENSCAD% -o shim_22x22x2.2.stl -D shim_thickness=2.2 shim.scad

echo.
echo Done. STL files are in %CD%
pause
