@echo off
rem This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
rem PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

rem cd %~p0..\..\..\..\..\..
rem cd
rem cd %~p0
rem cd

echo Pascalli Script Initialization (c) 1995-2025 North Bohemian Computing Factory

cd %~p0..\..\..\..\..\..\out\build\clang-release-win\bin\Release
set "PASExe=%CD%\pascalli.exe"
echo PASExe=%PASExe%
cd %~p0

cd %~p0..\..\..\..\..\..\out\ir
set "IRDir=%CD%"
echo IRDir=%IRDir%
cd %~p0

cd %~p0..\..\..\..\..\..\languages\pascalli\tests\legacy\sources
set "PASSrcDir=%CD%"
echo PASSrcDir=%PASSrcDir%
cd %~p0

cd %~p0..\..\..\..\..\..\languages\pascalli\tests\legacy\scripts\windows
set "PASScrptDir=%CD%"
echo PASScrptDir=%PASScrptDir%
cd %~p0

echo Initialization done.