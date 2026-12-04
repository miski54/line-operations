; The comments in this file are for those who are interested in how this program works.
; Feel free to change the keybinds however you like in your local file.

keyCombo := []

Loop Read, ".\key-combinations.txt", "UTF-8" {
    if (A_Index < 4) {
        continue
    }
    if (A_Index > 11) {
        break
    }
    
    pos := InStr(A_LoopReadLine,  " ")
    rawPart := pos ? SubStr(A_LoopReadLine, 1, pos - 1) : A_LoopReadLine
    comboPart := Trim(rawPart, " `t`r")
    if (comboPart != "")
        keyCombo.Push(comboPart)
}

if (keyCombo.Length >= 8) {
    Hotkey(keyCombo[1], newLineDown)
    Hotkey(keyCombo[2], newLineUp)
    Hotkey(keyCombo[3], copyLine)
    Hotkey(keyCombo[4], cutLine)
    Hotkey(keyCombo[5], deleteLine)
    Hotkey(keyCombo[6], homeKey)
    Hotkey(keyCombo[7], endKey)
    Hotkey(keyCombo[8], exitKey)
}

newLineDown(*) { ; Adds a new blank line below the current line
    Send "{End}{Enter}"
}

newLineUp(*) { ; Adds a new blank line above the current line
    Send "{Home}{Enter}{Up}"
}

copyLine(*) { ; Copy current line
    Send "{Home}+{End}^c{End}"
}

cutLine(*) { ; Cut current line
    Send "{Home}+{End}^x"
}

deleteLine(*) { ; Delete current line
    Send "{Home}+{End}{Backspace}"
}

homeKey(*) { ; Press Home key
    Send "{Home}"
}

endKey(*) { ; Press End key
    Send "{End}"
}

exitKey(*) { ; Exit app
    ExitApp
}