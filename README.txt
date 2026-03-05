# Folder Genre Prefixer

A small PowerShell utility that automatically adds a genre prefix to folder names based on filenames inside them.

The script recursively scans folders, finds files containing a special marker (Ω), extracts the genre from the filename, and renames the folder by adding a prefix.

Example format:

Genre ➢ FolderName

---

## Example

Before:

Rock Album
Jazz Collection

File inside folder:
Track01 Ω Rock.mp3

After running the script:

Rock ➢ Album
Jazz ➢ Collection

---

## How It Works

The script:

1. Recursively scans directories.
2. Searches for files containing the symbol `Ω`.
3. Extracts the text after `Ω` from the filename.
4. Uses it as a genre prefix.
5. Renames the folder if it doesn't already contain the prefix arrow (`➢`).

---

## Files

add_genre_prefix_recursive.ps1  
Main PowerShell script that processes folders.

run.bat  
Helper script that sets the execution policy and launches the PowerShell script.

---

## Requirements

- Windows
- PowerShell

---

## Usage

1. Place the scripts inside a folder.
2. Put this folder inside the directory you want to process.
3. Run:

run.bat

The script will automatically scan the parent directory and rename folders.

---

## Notes

The script supports Unicode characters and works correctly with Cyrillic filenames.
