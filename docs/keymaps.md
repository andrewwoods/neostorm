# Keymaps

## Primary Keymaps

* `<leader>0` **Commit**: Opens LazyGit main window
* `<leader>1` **Project Files**: Displays all project files in a sidebar powered by Nvim-Tree
* `<leader>2` Bookmarks: Not yet implemented
* `<leader>3` **Find**: Display menu of search types
* `<leader>4` Run: Not yet implemented
* `<leader>5` Debug: Not yet implemented
* `<leader>6` Problems: Not yet implemented
* `<leader>7` **Structure**: Display class methods/properties. The LSP calls this Document Symbols
* `<leader>8` Database: Not yet implemented
* `<leader>9` **Git**: Opens LazyGit history menu

* `<leader>F` **Floating Terminal**: Toggle a terminal in a modal panel
* `<leader>R` **Restart**: Close and re-open Neovim
* `<leader>S` **Scratches**: Open Scratch files in a sidebar, powered by Nvim-Tree
* `<leader>T` **TODO**: Open TODO items in a QuickFix List.

* Add `<leader><F12>` **Terminal**: Open terminal in a bottom bar.

## Debugging

* `<leader>D` **Start Debugging**: Start a new debug session with `:DapNew`
* `<F6>` **Toggle Breakpoint**: Determine where the program execution should stop
* `<F7>` **Step Into**: Enter the function to continue program execution
* `<Option><F7>` **Step Out**: complete the current function, returning to the caller.
* `<F8>` **Step Over**: Execute the function to get its result
* `<F9>` **Resume Program**: Continue running the program normally.
* `<Option><F9>` **Quit Debugging**: Stop the program execution and debug session.

## User Experience

* `<leader>d` **Delete Forever**: Delete the value without copying to the System cliplboard
* `<leader>O` **Open by Type** Searches by symbol type and open the corresponding file
* `<leader>R` **Restart NeoStorm**
* `<leader>y` **Yank to Clipboard**: Copy the value to the System cliplboard
* `<leader>Y` **Yank to Append Clipboard**: Append the value to the System cliplboard

* `<Control>a` **Select All**: Highlight the entire buffer

* `<leader>cb` **Copy Base Filename**: Copy only the filename to the System cliplboard
* `<leader>cd` **Copy Full Directory**: Copy the full system directory to the System cliplboard
* `<leader>cf` **Copy Full Filepath**: Copy the full filepath and current line number to the System cliplboard
* `<leader>cp` **Copy Path**: Copy the relative path and current line number from the project root to the System cliplboard
* `<leader>cr` **Copy Relative Directory**: Copy the relative directory from the project root to the System cliplboard

* `+` **Increment**: Add one to the value
* `-` **Decrement**: Subtract One to the value
* `g?` **Show Help**: View keybindings for Nvim-Tree which powers Project Files and Scratches  

### Visual Mode

* `J` **Move Selection Down**: Move the selected lines down the buffer
* `K` **Move Selection Up**: Move the selected lines up the buffer

## QuickFix List

* `<leader>qo` **QuickFix Open**: Open the QuickFix List in the bottom pane
* `<leader>qq` **QuickFix Quit**: Close/Quit the QuickFix List
* `<leader>qs` **QuickFix Send**: Send Diagnostics to the QuickFix List
* `<leader>qt` **QuickFix via Telescope**: View the QuickFix List via Telescope
* `<leader>qC` **QuickFix Clear**: Remove all items from the QuickFix List
