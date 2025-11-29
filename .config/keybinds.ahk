#SingleInstance Force
#Requires AutoHotkey v2.0+

gwm_cmd(cmd) {
    Run "glazewm command " cmd, , "Hide"
}

; Win + Shift + Alt + X
; dodgy
#HotIf GetKeyState("Shift", "P") && GetKeyState("Alt", "P")
F13 & 1::gwm_cmd("move --workspace 5")
F13 & 2::gwm_cmd("move --workspace 6")
F13 & 3::gwm_cmd("move --workspace 7")
F13 & 4::gwm_cmd("move --workspace 8")
#HotIf

; Win + Shift + Ctrl + X
; dodgy
#HotIf GetKeyState("Shift", "P") && GetKeyState("Ctrl", "P")
F13 & 1::gwm_cmd("move --workspace 9")
F13 & 2::gwm_cmd("move --workspace 10")
F13 & 3::gwm_cmd("move --workspace 11")
F13 & 4::gwm_cmd("move --workspace 12")
#HotIf

; Win + Alt + X
#HotIf GetKeyState("Alt", "P")
F13 & 1::gwm_cmd("focus --workspace 5")
F13 & 2::gwm_cmd("focus --workspace 6")
F13 & 3::gwm_cmd("focus --workspace 7")
F13 & 4::gwm_cmd("focus --workspace 8")

F13 & r::gwm_cmd("wm-reload-config")
F13 & Space::gwm_cmd("toggle-floating --centered")
F13 & p::gwm_cmd("wm-toggle-pause")
#HotIf

; Win + Ctrl + X
#HotIf GetKeyState("Ctrl", "P")
F13 & 1::gwm_cmd("focus --workspace 9")
F13 & 2::gwm_cmd("focus --workspace 10")
F13 & 3::gwm_cmd("focus --workspace 11")
F13 & 4::gwm_cmd("focus --workspace 12")

F13 & r::gwm_cmd("wm-redraw")
#HotIf

; Win + Shift + X
#HotIf GetKeyState("Shift", "P")
F13 & 1::gwm_cmd("move --workspace 1")
F13 & 2::gwm_cmd("move --workspace 2")
F13 & 3::gwm_cmd("move --workspace 3")
F13 & 4::gwm_cmd("move --workspace 4")

F13 & Left::gwm_cmd("move --direction left")
F13 & Right::gwm_cmd("move --direction right")
F13 & Up::gwm_cmd("move --direction up")
F13 & Down::gwm_cmd("move --direction down")

F13 & q::gwm_cmd("close")
F13 & e::gwm_cmd("wm-exit")

F13 & r::gwm_cmd("wm-enable-binding-mode --name resize")
#HotIf

; Win + X
F13 & 1::gwm_cmd("focus --workspace 1")
F13 & 2::gwm_cmd("focus --workspace 2")
F13 & 3::gwm_cmd("focus --workspace 3")
F13 & 4::gwm_cmd("focus --workspace 4")

F13 & Enter::gwm_cmd("shell-exec wezterm-gui.exe")
F13 & m::gwm_cmd("toggle-minimized")
F13 & f::gwm_cmd("toggle-fullscreen")
F13 & t::gwm_cmd("toggle-tiling")
F13 & Space::gwm_cmd("wm-cycle-focus")
F13 & v::gwm_cmd("toggle-tiling-direction")

F13 & Left::gwm_cmd("focus --direction left")
F13 & Right::gwm_cmd("focus --direction right")
F13 & Up::gwm_cmd("focus --direction up")
F13 & Down::gwm_cmd("focus --direction down")

F13 & s::gwm_cmd("focus --next-active-workspace")
F13 & a::gwm_cmd("focus --prev-active-workspace")
F13 & e::gwm_cmd("shell-exec C:\Users\mtlsnk\AppData\Local\Voidstar\FilePilot\FPilot.exe")
F13 & r::gwm_cmd("shell-exec explorer.exe `"Shell:::{2559a1f3-21d7-11d4-bdaf-00c04f60b9f0}`"")


F13 & l:: {
    Run("C:\Program Files\PowerShell\7\pwsh.exe C:\Users\MtlSnk\.config\lockworkstation.ps1",,"Hide",)
}

F13:: {
    Run("C:\Program Files\PowerShell\7\pwsh.exe -WindowStyle Hidden C:\Users\MtlSnk\.config\openstartmenu.ps1",,"Hide",)
}