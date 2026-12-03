INCLUDE Irvine32.inc 

.data

;Game Title
titleMsg BYTE "===== NOTHING BUT NET !!! =====", 0
subtitleMsg BYTE "Basketball Arcade Challenge", 0
continueMsg BYTE "Press any key to continue...", 0

;Shooting Power Input
shootingPower DWORD ?

;Shooting Angle Input
shootingAngle DWORD ?


;Main menu messages and choice
menuMsg BYTE "1. Start Game", 13,10, "2. Exit", 0 
choiceMsg BYTE "Enter your choice: ", 0
menuChoice DWORD ?
invalidMenuMsg BYTE "Invalid choice! Please enter 1 or 2.", 0

;Shot made/missed messages
madeMsg BYTE "SHOT MADE!", 0
missedMsg BYTE "SHOT MISSED!", 0

;Score and shot number variables
score DWORD 0
shotNumber DWORD 1
shotNumberMsg BYTE "Shot Number: ", 0

;Final score messages
finalMsg BYTE "GAME OVER! Final Score: ", 0
outOfMsg BYTE " out of 5", 0


;Basketball hoop graphics
hoop1 BYTE "                         +-------+", 0
hoop2 BYTE "                         |       |", 0
hoop3 BYTE "                         +-------+", 0
hoop4 BYTE "                       O======   |", 0
hoop5 BYTE "      O                 \  /     |", 0
hoop6 BYTE "     /|\ o               \/      |", 0
hoop7 BYTE "      |                          |", 0
hoop8 BYTE "     / \                         |", 0
hoop9 BYTE "    /   \                     ___|___", 0
courtFloor BYTE "______________________________________", 0

;Live scoreboard message
liveScoreMsg BYTE "Current Score: ", 0

;Random shooting conditions
targetPower DWORD ?
targetAngle DWORD ?
targetPowerMsg BYTE "Target Power: ", 0
targetAngleMsg BYTE "Target Angle: ", 0

;Power meter variables
meterPower DWORD 1
powerMeterMsg BYTE "Power Meter: [", 0
meterBlock BYTE "##", 0
emptyBlock BYTE "--", 0
stopPowerMsg BYTE "Press SPACE to stop the power meter!", 0
selectedPowerMsg BYTE "Selected Power: ", 0
;Angle meter variables
meterAngle DWORD 1
angleMeterMsg BYTE "Angle Meter: ", 0
degreeMsg BYTE " degrees ", 0
stopAngleMsg BYTE "Press SPACE to stop the angle meter", 0
selectedAngleMsg BYTE "Selected Angle: ", 0

;Basketball animation frames
shotFrame1 BYTE "o                         [HOOP]", 0
shotFrame2 BYTE "        o                 [HOOP]", 0
shotFrame3 BYTE "                o         [HOOP]", 0
shotFrame4 BYTE "                        o [HOOP]", 0

.code

; Create procedure to display main menu
ShowMenu PROC
MenuInput: 
    mov edx, OFFSET menuMsg
    call WriteString
    call Crlf
    mov edx, OFFSET choiceMsg
    call WriteString
    call ReadInt

    ;Validate menu choice
    jo InvalidMenu
    cmp eax, 1
    jl InvalidMenu
    cmp eax, 2
    jg InvalidMenu

    mov menuChoice, eax
    ret
InvalidMenu:
    mov edx, OFFSET invalidMenuMsg
    call WriteString
    call Crlf
    jmp MenuInput
ShowMenu ENDP

; Create procedure to get shooting power
GetPower PROC
    mov eax, meterPower
    mov shootingPower, eax

    mov edx, OFFSET selectedPowerMsg
    call WriteString
    mov eax, shootingPower
    call WriteDec
    call Crlf
    ret
GetPower ENDP

; Create procedure to get shooting angle
GetAngle PROC
    mov eax, meterAngle
    mov shootingAngle, eax
    
    mov edx, OFFSET selectedAngleMsg
    call WriteString
    mov eax, shootingAngle
    call WriteDec
    call Crlf
    ret
GetAngle ENDP

; Create procedure to check if shot is made or missed
CheckShot PROC
    ;Check if selected angle is within 5 degrees of target
    mov eax, shootingAngle
    sub eax, targetAngle
    cmp eax, -5
    jl Missed
    cmp eax, 5
    jg Missed
    
    ;Check if selected power is within 1 unit of target
    mov eax, shootingPower
    sub eax, targetPower
    cmp eax, -1
    jl Missed
    cmp eax, 1
    jg Missed 

    ;Increase the score if the shot is made
    inc score
    mov eax, lightGreen
    call SetTextColor
    mov edx, OFFSET madeMsg
    jmp ShowResult

Missed:
    mov eax, lightRed
    call SetTextColor
    mov edx, OFFSET missedMsg

ShowResult:
    call WriteString
    call Crlf
    mov eax, white
    call SetTextColor
    ret
CheckShot ENDP


; Create procedure to display final score
ShowFinalScore PROC
    call Crlf
    mov edx, OFFSET finalMsg
    call WriteString
    mov eax, score
    call WriteDec
    mov edx, OFFSET outOfMsg
    call WriteString
    call Crlf
    ret
ShowFinalScore ENDP

;Draw the 'basketball court'
DrawCourt PROC USES eax ecx edx
    mov edx, OFFSET hoop1
    mov ecx, 10

DrawCourtLoop:
    call WriteString
    call Crlf
    INVOKE Str_length, edx  ;Get length of current court row
    add edx, eax            ;Advance to the null terminator
    inc edx                 ;Move to the next court row
    loop DrawCourtLoop
    ret
DrawCourt ENDP

;Display current score
ShowScoreBoard PROC USES eax edx
    mov edx, OFFSET liveScoreMsg
    call WriteString
    mov eax, score
    call WriteDec
    call Crlf
    ret
ShowScoreBoard ENDP

;Generate random target power
GeneratePower PROC USES eax
    mov eax, 6              ;Generate a value from 0 to 5
    call RandomRange
    add eax, 3              ;Shift the range to 3 through 8
    mov targetPower, eax
    ret
GeneratePower ENDP

;Generate random target angle
GenerateAngle PROC USES eax
    mov eax, 41             ;Generate a value from 0 to 40
    call RandomRange
    add eax, 25             ;Shift the range to 25 through 65
    mov targetAngle, eax
    ret
GenerateAngle ENDP

;Display randomized shooting targets
ShowTargets PROC USES eax edx
    mov edx, OFFSET targetPowerMsg
    call WriteString
    mov eax, targetPower
    call WriteDec
    call Crlf
    mov edx, OFFSET targetAngleMsg
    call WriteString
    mov eax, targetAngle
    call WriteDec
    call Crlf
    ret
ShowTargets ENDP

;Display current power meter
DrawPowerMeter PROC USES eax ecx edx
    mov edx, OFFSET powerMeterMsg
    call WriteString
    mov ecx, meterPower
    mov edx, OFFSET meterBlock
PowerMeterLoop:
    call WriteString
    loop PowerMeterLoop
    mov ecx, 10
    sub ecx, meterPower     ;Calculate remaining empty blocks
    jz EndMeter             ;Skip empty blocks if meter is full
    mov edx, OFFSET emptyBlock
EmptyMeterLoop:
    call WriteString
    loop EmptyMeterLoop
EndMeter:
    mov al, ']'
    call WriteChar
    ret
DrawPowerMeter ENDP

;Automatically move the power meter
MovePowerMeter PROC USES eax edx
    mov edx, OFFSET stopPowerMsg
    call WriteString
    call Crlf
    mov meterPower, 1
MovePowerLoop:
    mov al, 13              ;Return cursor to start of line
    call WriteChar
    call DrawPowerMeter
    mov eax, 250            ;Delay for 250 milliseconds
    call Delay
    call ReadKey            ;Check for keyboard input
    jz ContinuePower        ;Continue if no key was pressed 
    cmp al, 20h             ;Check ASCII value for spacebar
    je StopPower
ContinuePower:
    inc meterPower
    cmp meterPower, 10
    jle MovePowerLoop
    mov meterPower, 1
    jmp MovePowerLoop
StopPower:
    call Crlf
    ret
MovePowerMeter ENDP

;Display current angle meter
DrawAngleMeter PROC USES eax edx
    mov edx, OFFSET angleMeterMsg
    call WriteString
    mov eax, meterAngle
    call WriteDec
    mov edx, OFFSET degreeMsg
    call WriteString
    ret
DrawAngleMeter ENDP

;Automatically move the angle meter
MoveAngleMeter PROC USES eax edx
    mov edx, OFFSET stopAngleMsg
    call WriteString
    call Crlf
    mov meterAngle, 5
MoveAngleLoop:
    mov al, 13
    call WriteChar
    call DrawAngleMeter
    mov eax, 250
    call Delay
    call ReadKey            ;Check for keyboard input
    jz ContinueAngle        ;Continue if no key was pressed
    cmp al, 20h             ;Check ASCII value for spacebar
    je StopAngle
ContinueAngle:
    add meterAngle, 5
    cmp meterAngle, 90
    jle MoveAngleLoop
    mov meterAngle, 5
    jmp MoveAngleLoop
StopAngle:
    call Crlf
    ret
MoveAngleMeter ENDP

;Animate basketball moving toward hoop
AnimateShot PROC USES eax ecx edx
    mov edx, OFFSET shotFrame1
    mov ecx, 4
AnimateLoop:
    mov al, 13
    call WriteChar
    call WriteString
    mov eax, 200                ;Display between frames
    call Delay
    add edx, SIZEOF shotFrame1  ;Advance to next frame
    loop AnimateLoop
    call Crlf
    ret
AnimateShot ENDP

;MAIN
main PROC
    call Clrscr
    call Randomize

    ;Set title color
    mov eax, yellow
    call SetTextColor

    ;Display game title
	mov edx, OFFSET titleMsg
	call WriteString
	call Crlf

    mov edx, OFFSET subtitleMsg
    call WriteString
    call Crlf
	
    ;Restore back to the default color
    mov eax, white
    call SetTextColor
    call Crlf

    ;Call Main Menu Procedure
    call ShowMenu
    cmp menuChoice, 2 
    je EndGame

    ;Initialize score and shot number
    mov score, 0
    mov shotNumber, 1

; Create the loop for 5 shooting attempts
ShotLoop:
    ;Display game title
    call Clrscr
    mov eax, yellow
    call SetTextColor
    mov edx, OFFSET titleMsg
    call WriteString
    call Crlf
    mov eax, white
    call SetTextColor
    call Crlf

    ;Display the current shot number
    mov edx, OFFSET shotNumberMsg
    call WriteString
    mov eax, shotNumber
    call WriteDec
    call Crlf

    ;Generate shooting targets and display court and scoreboard
    call GeneratePower
    call GenerateAngle
    call ShowScoreBoard
    call DrawCourt 
    call Crlf
    call ShowTargets
    call Crlf

    ;Run power meter and save selected power
    call MovePowerMeter
    call GetPower
    call Crlf

    ;Run angle meter and save selected angle
    call MoveAngleMeter
    call GetAngle
    call Crlf

    ;Animate the shot and calculate the result
    call AnimateShot
    call CheckShot

    ;Wait for player inpit before continuing
    call Crlf
    mov edx, OFFSET continueMsg
    call WriteString
    call ReadChar
    call Crlf

    ;Move to the next shot and repeat for 5 times 
    inc ShotNumber
    cmp ShotNumber, 5
    jle ShotLoop


    ; Display final score
    call ShowFinalScore

EndGame: 
	exit
main ENDP

END main

