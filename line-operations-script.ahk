; The comments in this file are for those who are interested in how this program works.
; Feel free to change the keybinds however you like in your local file.

^Enter:: { ; Adds a new blank line below the current line
    Send "{End}"
    Send "{Enter}"
}

^+Enter:: { ; Adds a new blank line above the current line
    Send "{Home}"
    Send "{Enter}"
    Send "{Up}"
}

!-:: { ; Copy current line
    Send "{Home}"
    Send "+{End}"
    Send "+{Left}"
    Send "^{c}"
    Send "{End}"
}

!.:: { ; Cut current line
    Send "{Home}"
    Send "+{End}"
    Send "+{Left}"
    Send "^{x}"
}

!,:: { ; Delete current line
    Send "{Home}"
    Send "+{End}"
    Send "{Backspace}"
}

!^H:: { ; Shortcut for pressing the Home key
    Send "{Home}"
}

!^A:: { ; Shortcut for pressing the End key
    Send "{End}"
}

^+!Enter::ExitApp
