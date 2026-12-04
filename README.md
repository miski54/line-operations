# Line Operations Script

Line Operations Script is an AutoHotKey script that adds these features:
- Add a new blank line under the current line
- Add a new blank line above the current line
- Remove a blank line under the current line
- Remove a blank line above the current line
- Copy current line
- Cut current line
- Delete current line
- go to the begining of current line (for those who don't have the Home key on their keyboard)
- go to the end of current line (for those who don't have the End key on their keyboard)

![til](./showcase.gif)

## Why are these options useful?
These options can be done without this script, but with this script you can be faster and more productive than before.

## Example of being faster and more productive
To add a new blank like below the current line normaly, you would have to press the <kbd>End</kbd> and <kbd>Enter</kbd> keys, but with this script, you only have to press <kbd>CTRL+Enter</kbd>, which is way faster than the normal way.

## All default key combinations
These are all the default key combinations built into the program:
- <kbd>Ctrl+Enter</kbd> to add a new blank line below the current line
- <kbd>Ctrl+Shift+Enter</kbd> to add a new blank line above the current line
- <kbd>Win+Shift+Enter</kbd> to remove a line below the current line
- <kbd>Ctrl+Win+Enter</kbd> to remove a line above the current line
- <kbd>Alt+-</kbd> to copy current line
- <kbd>Alt+.</kbd> to cut current line
- <kbd>Alt+,</kbd> to delete current line
- <kbd>Ctrl+Alt+H</kbd> to go to the begining of current line (press the Home key)
- <kbd>Ctrl+Alt+A</kbd> to go to the end of current line (press the End key)
- <kbd>Ctrl+Shift+Alt+Enter</kbd> Exit the script

## Change the key combinations
Open the [key-combinations.txt](key-combinations.txt) file and change them to your liking. If you do not know how certain keys are represented in AutoHotkey, you can look them up on this [website](https://www.autohotkey.com/docs/v1/KeyList.htm).

## Add the Line Operations Script in your startup apps.
You can add the script in your startup apps automatically or maunally.

### Automatically
Run the [startup-app.bat](startup-app.bat) file and you are done. You can also chose to run the script immideatelly to start using the new line options. 

### Manually
To manually add the script your startup app:
- Press <kbd>Win+R</kbd>
- Type `shell:startup` and press enter
- In the folder that poped up, put the [line-operations-script.exe](line-operations-script.exe) or [line-operations-script.ahk](line-operations-script.ahk) (if you have AutoHotKey installed) and the [key-combinations.txt](key-combinations.txt) files.

## Future updates
Curently, I have to study a lot for my exams, but more updates will come soon.
