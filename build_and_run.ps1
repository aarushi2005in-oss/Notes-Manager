# Notes Manager - Build and Run Script for Windows PowerShell
# This script compiles and runs the Notes Manager application

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  Notes Manager - Build Script" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Set paths
$DriverJar = "lib\sqlite-jdbc-3.44.0.0.jar"
$BuildDir = "build"
$SrcDir = "src\main\java"

# Check if JDBC driver exists
if (-not (Test-Path $DriverJar)) {
    Write-Host "`nERROR: SQLite JDBC driver not found at $DriverJar`n" -ForegroundColor Red
    Write-Host "Please download it first:" -ForegroundColor Yellow
    Write-Host "  1. Create lib directory: mkdir lib"
    Write-Host "  2. Download from: https://github.com/xerial/sqlite-jdbc/releases"
    Write-Host "  3. Place sqlite-jdbc-3.44.0.0.jar in lib folder`n"
    Read-Host "Press Enter to exit"
    exit 1
}

# Create build directory
if (-not (Test-Path $BuildDir)) {
    Write-Host "Creating build directory..." -ForegroundColor Green
    New-Item -ItemType Directory -Path $BuildDir | Out-Null
}

# Compile
Write-Host "`nCompiling Java files...`n" -ForegroundColor Green

$JavaFiles = @(
    "$SrcDir\com\notesmanager\NotesApp.java",
    "$SrcDir\com\notesmanager\model\Note.java",
    "$SrcDir\com\notesmanager\database\DatabaseManager.java",
    "$SrcDir\com\notesmanager\gui\MainFrame.java",
    "$SrcDir\com\notesmanager\gui\AddNotePanel.java",
    "$SrcDir\com\notesmanager\gui\EditNotePanel.java",
    "$SrcDir\com\notesmanager\gui\ViewNotesPanel.java"
)

javac -cp "$DriverJar" -d "$BuildDir" @JavaFiles

if ($LASTEXITCODE -ne 0) {
    Write-Host "`nERROR: Compilation failed!`n" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "`nCompilation successful!`n" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Starting Notes Manager Application" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Run
java -cp "$BuildDir;$DriverJar" com.notesmanager.NotesApp
