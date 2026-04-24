@echo off
REM Notes Manager - Build and Run Script for Windows
REM This script compiles and runs the Notes Manager application

setlocal enabledelayedexpansion

echo.
echo ========================================
echo   Notes Manager - Build Script
echo ========================================
echo.

REM Set paths
set DRIVER_JAR=lib\sqlite-jdbc-3.44.0.0.jar
set SLF4J_API=lib\slf4j-api-1.7.36.jar
set SLF4J_SIMPLE=lib\slf4j-simple-1.7.36.jar
set BUILD_DIR=build
set SRC_DIR=src\main\java
set CLASSPATH=%BUILD_DIR%;%DRIVER_JAR%;%SLF4J_API%;%SLF4J_SIMPLE%

REM Check if JDBC driver exists
if not exist "%DRIVER_JAR%" (
    echo.
    echo ERROR: SQLite JDBC driver not found at %DRIVER_JAR%
    echo.
    echo Please download it first:
    echo   1. Create lib directory: mkdir lib
    echo   2. Download from: https://github.com/xerial/sqlite-jdbc/releases
    echo   3. Place sqlite-jdbc-3.44.0.0.jar in lib folder
    echo.
    pause
    exit /b 1
)

REM Create build directory
if not exist "%BUILD_DIR%" (
    echo Creating build directory...
    mkdir "%BUILD_DIR%"
)

REM Compile
echo.
echo Compiling Java files...
echo.

javac -cp "%DRIVER_JAR%;%SLF4J_API%;%SLF4J_SIMPLE%" -d "%BUILD_DIR%" ^
    "%SRC_DIR%\com\notesmanager\NotesApp.java" ^
    "%SRC_DIR%\com\notesmanager\model\Note.java" ^
    "%SRC_DIR%\com\notesmanager\database\DatabaseManager.java" ^
    "%SRC_DIR%\com\notesmanager\gui\MainFrame.java" ^
    "%SRC_DIR%\com\notesmanager\gui\AddNotePanel.java" ^
    "%SRC_DIR%\com\notesmanager\gui\EditNotePanel.java" ^
    "%SRC_DIR%\com\notesmanager\gui\ViewNotesPanel.java"

if errorlevel 1 (
    echo.
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)

echo.
echo Compilation successful!
echo.
echo ========================================
echo   Starting Notes Manager Application
echo ========================================
echo.

REM Run
java -cp "%CLASSPATH%" com.notesmanager.NotesApp

endlocal
