Include Irvine32.inc
Include macros.inc


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;here is the data where ALL th initial preperations go!!!!
.data

msgNam db "Enter Name: ",0ah,0
msgName db "Name: ",0
msgLives db "Lives: ",0
msgLevel db "Level: ",0
msgScore db "Score: ",0
namo db 26 dup(0),0
;pause Functionalaity
msgPauseMenu db "Game Paused!",0
msgOption1 db "1.Resume",0
msgOption2 db "2.Restart Level",0
msgOption3 db "3.ScoreBoard",0
msgOption4 db "4.Rules",0
msgOption5 db "5.Exit Game",0
msgOption6 db "Sure to exit![Y/N]",0

;data for menu proc

msgMNU db "Menu: ",0ah,"1. Play Game",0ah,"2. Score Board",0ah,"3. View Game Rules",0ah,"4.Exit",0ah,"Enter Option: ",0
mnuIN  db ?
cnt dd 0ffffffffh
cmpubx dd ?

;data for ball movement proc
mblevel1 db 25	; max balls to spawn in levels
mblevel2 db 34
mblevel3 db 40
maxballs db ?           ; variable to show maximum balls present in array
maxColor db ? ;varr to store max varity of colours
clvl1 db 3
clvl2 db 5
clvl3 db 8
cbs  db  (200) dup(0)    ; array to store color of balls
xbs  db  (200) dup(0)    ; array to store x coordinates
ybs  db  (200) dup(0)    ; array to store y coordinates



;data for score management
score db ?
alive db 3
currLevel db ?

;data for shooter mecchanism

myBallc db ?
myBallx db 54,58,60,57,54,52,51,52
myBally db 11,12,14,18,19,18,14,12
mySHDir db 0

;rules

msgRules1 db "Zuma Instructions! ",0ah,"1.Objectives:",0ah
		  db "In the mystical land of Zuma, a sacred home lies at the heart of the jungle,",0ah
		  db " protected by the Guardian of Colourziana. But danger looms as an endless chain of enchanted balls snakes its way toward the sanctuary,",0ah
		  db " threatening to overrun it. Your mission is to wield the power of precision and color magic. Use your skills to aim and fire balls,",0ah
		  db " matching three or more colors to dissolve the chain and earn points. Navigate the eight directions with care,",0ah
		  db " using Up/W, Down/D, Left/A, and Right/S to position your shots. You have 3 lives to prevent the advancing chain from breaching the home.",0ah
		  db " Can you protect the sacred grounds and emerge victorious in this epic battle of strategy and reflexes? The fate of Zuma rests in your hands!",0ah,0ah
		  db "Stop the balls from Reaching :",0

msgRules2 db "Home",0ah,0
msgRules3 db 0ah,"2.Movement:",0ah,"->Use Up/W to increment direction.",0ah,"->Use Down/D to decrement direction.",0ah,"->Use Left/A to point left.",0ah,"->Use Right/S to point right.",0ah
		  db 0ah,"3.Game Controls:",0ah,"->Press Space to fire balls. Match 3 or more colors to remove them and earn points.",0ah,"->Press P to open the pause menu.",0ah,"->Press Esc to exit the game.",0ah
		db 0ah,"Directions:", 0Ah
        db "0: North", 0Ah
        db "1: North-East", 0Ah
        db "2: East", 0Ah
        db "3: South-East", 0Ah
        db "4: South", 0Ah
        db "5: South-West", 0Ah
        db "6: West", 0Ah
        db "7: North-West", 0Ah
        db 0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;Here Coges the code PART
;;;;;Code
;:::::CODE
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;:::CODE
.code


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;function to draw the frog line by line
DrawFrog Proc
;eyebrows

	mov eax, 172 ;10*16 =green background + 12=light red font
	call SetTextColor

	mov dh,13
	mov dl,55
	call Gotoxy
	mov al,'^'
	call writeChar


	mov dh,13
	mov dl,56
	call Gotoxy
	mov al,'^'
	call writeChar


	mov eax, 15
	call SetTextColor
;eyes
	mov eax, 175 ;10*16 =green background + 15=white font
	call SetTextColor

	mov dh,14
	mov dl,53
	call Gotoxy
	mov al,'.'
	call writeChar
	mov dl,54
	call Gotoxy
	call writeChar
	mov dl,55
	call Gotoxy
	mov al,'x'
	call writeChar
	mov dh,14
	mov dl,56
	call Gotoxy
	mov al,'x'
	call writeChar
	mov dl,57
	call Gotoxy
	mov al,'.'
	call writeChar
	mov dl,58
	call Gotoxy
	call writeChar

	mov eax, 15
	call SetTextColor
;body
	mov eax, 174 ;10*16 =green background + 14=yellow font
	call SetTextColor

	mov dh,15
	mov dl,53
	call Gotoxy
	mov al,'*'
	call writeChar
	mov dl,54
	call Gotoxy
	mov al,'+'
	call writeChar
	mov dl,55
	call Gotoxy
	mov al,'+'
	call writeChar
	mov dl,56
	call Gotoxy
	mov al,'+'
	call writeChar
	mov dl,57
	call Gotoxy
	mov al,'+'
	call writeChar
	mov dl,58
	call Gotoxy
	mov al,'*'
	call writeChar
	mov eax, 15
	call SetTextColor
;lower body
	mov eax, 174 ;10*16 =green background + 14=yellow font
	call SetTextColor
mov dh, 16
	mov dl,53
	call Gotoxy
	mov al,'.'
	call writeChar
	mov dl,54
	call Gotoxy
	mov al,'^'
	call writeChar
	mov dl,55
	call Gotoxy
	call writeChar
	mov dl,56
	call Gotoxy
	call writeChar
	mov dl,57
	call Gotoxy
	call writeChar
		mov dl,58
	call Gotoxy
	mov al,'.'
	call writeChar

	mov eax, 15
	call SetTextColor
;leggs
	mov eax, 174 ;10*16 =green background + 14=yellow font
	call SetTextColor

	mov dh,17
	mov dl,54
	call Gotoxy
	mov al,'|'
	call writeChar
	mov dl,57
	call Gotoxy
	mov al,'|'
	call writeChar

	mov eax, 15
	call SetTextColor

ret
DrawFrog ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;this function will Initiallize the initial dimension for ballls not to be displayed yet
ballInitialize Proc

	cmp currLevel,1
	je INIL1

	cmp currLevel,2
	je INIL2

	cmp currLevel,3
	je INIL3

	INIL1:
		mov al, mblevel1
		mov maxballs, al
		mov al, clvl1
		mov maxColor, al
		jmp BISS
	INIL2:
		mov al, mblevel2
		mov maxballs, al
		mov al, clvl2
		mov maxColor, al
		jmp BISS
	INIL3:
		mov al, mblevel3
		mov maxballs, al
		mov al, clvl3
		mov maxColor, al
		jmp BISS
BISS:


	movzx ebx, maxballs
	dec ebx
	mov cl,0
	BI1:
		cmp ebx,0
		jl BIE

		mov ybs[ebx],5
		mov xbs[ebx],cl

		movzx eax, maxColor
		call RandomRange ; gives 0 ---- maxColor-1
		inc eax
		mov cbs[ebx], al

		dec ebx
		sub cl,3
		jmp BI1



	
	BIE:

ret
ballInitialize ENDP



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;THis function takes a color symbol in al from cbs array and returns the color code in n al
GetsympBallColor Proc
	cmp al,0
	je GSPCE

	cmp al,1	;red
	je GSPCR
	cmp al,2	;green
	je GSPCG
	cmp al,3	;yellow
	je GSPCY
	cmp al,4	;Blue
	je GSPCB
	cmp al,5	;Magneta
	je GSPCLGR
	cmp al,6	;Brown
	je GSPCBr
	cmp al,7	;Light Green
	je GSPCLG
	cmp al,8	;White
	je GSPCW
	Jmp GSPCE
	
	GSPCR:
		mov al,68 ;color code*17
		jmp GSPCE
	GSPCG:
		mov al,34
		jmp GSPCE
	GSPCY:
		mov al,238
		jmp GSPCE
	GSPCB:
		mov al,17
		jmp GSPCE
	GSPCLGR:
		mov al,85
		jmp GSPCE
	GSPCBr:
		mov al,102
		jmp GSPCE
	GSPCLG:
		mov al, 170
		jmp GSPCE
	GSPCW:
		mov al,255
		jmp GSPCE

	GSPCE:
ret
GetsympBallColor ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;function to show the ball while being shoot
ShowProjectile Proc
		
	mov eax,0
	mov al, myBallc
	call GetsympBallColor
	call SetTextColor
	mov al, 'b'
	call Gotoxy
	call WriteChar
		inc dh
		call Gotoxy
		call WriteChar
		inc dl
		call Gotoxy
		call WriteChar
		dec dh
		call Gotoxy
		call WriteChar
		mov eax,15
		call SetTextColor
		dec dl

ret
ShowProjectile Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;TO count the numbers of matching color balls in the locality of ebx with color in al and gives count in dl
CountSameColor Proc
	mov dl,1 ;to include the current ball
	mov ecx,ebx
	inc ebx
	;tocheck same color balls in forwrd
	CSCL1:
		cmp bl , maxballs
		je CSCE1
		
		cmp cbs[ebx],al
		jne CSCE1

		inc dl
		inc ebx
		jmp CSCL1

	CSCE1:
		mov ebx,ecx
		dec ebx
	;tocheck same color balls in backward
	CSCL2:
		cmp ebx , 0
		jl CSCE2
		
		cmp cbs[ebx],al
		jne CSCE2

		inc dl
		dec ebx
		jmp CSCL2

	CSCE2:
		mov ebx,ecx


ret
CountSameColor Endp

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Function to chechk if the colors are matching and then rearrange the array
RemoveSameColor Proc
	mov ebx,ecx ;to move the index of inserted ball in ebx
	mov al,myballc
	;;now to check if more than 3 balls are at that locallity
	mov dl,0
	call CountSameColor

	cmp dl,3
	jl RSCE

	add score,dl
	RSCL1:
		cmp bl , maxballs
		je RSCE1
		
		cmp cbs[ebx],al
		jne RSCE1

		mov cbs[ebx],0
		inc ebx
		jmp RSCL1

	RSCE1:
		mov ebx,ecx
		dec ebx
	RSCL2:
		cmp ebx , 0
		jl RSCE2
		
		cmp cbs[ebx],al
		jne RSCE2

		mov cbs[ebx],0
		dec ebx
		jmp RSCL2

	RSCE2:
		mov cbs[ecx],0
	RSCE:
ret
RemoveSameColor ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Function to insert my ball into the array

InsertMyBALL PROC
	
	movzx ecx,maxballs
	inc maxballs

	LIMB:			;loop to move all the front balls to front by 1
		cmp ecx,ebx
		je EIMB

		mov al,cbs[ecx-1]
		mov cbs[ecx],al

		mov al,xbs[ecx-1]
		mov xbs[ecx],al

		mov al,ybs[ecx-1]
		mov ybs[ecx],al

		dec ecx
		jmp LIMB

	EIMB:
		call BALLM
		mov al,myBallc
		mov cbs[ecx], al
		mov xbs[ecx],dl
		mov ybs[ecx],dh
		call RemoveSameColor

ret
InsertMyBALL ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Function to check which ball movement function is to be called
BallM Proc
	cmp currlevel,1
	je L1b
	cmp currlevel,2
	je L2b
	cmp currlevel,3
	je L3b

	jmp Leb

	L1b:
		call BALLMlvl1
		jmp Leb
	L2b:
		call BALLMlvl2
		jmp Leb
	L3b:
		call BALLMlvl3
		jmp Leb

	Leb:

ret
BallM ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Function to check if to insert my ball into the array
chkInsertMyBALL PROC			;the my ball coordinates are being passed as dl,dh
	movzx ebx, maxballs
	dec ebx

	LCIMB:
		cmp ebx,0
		jl ECIMB	;to check if not found in array the insertion point

		cmp xbs[ebx],dl
		jne CCIMB	;to check if not found in current ebx the insertion point

		cmp ybs[ebx],dh
		jne CCIMB	;to check if not found in current ebx the insertion point

		cmp cbs[ebx],0
		je CCIMB

		call InsertMyBALL
		jmp ECIMB
	CCIMB:
		dec ebx
		jmp LCIMB

	ECIMB:
ret
chkInsertMyBall ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;function to move the my ball to shoot

ProjectileFUNC1 proc
	movzx ebx, mySHDir
	mov dl, myBallx[ebx]
	mov dh, myBally[ebx]
	
	cmp mySHDir,0
	je Dir0
	cmp mySHDir,1
	je Dir1
	cmp mySHDir,2
	je Dir2
	cmp mySHDir,3
	je Dir3
	cmp mySHDir,4
	je Dir4
	cmp mySHDir,5
	je Dir5
	cmp mySHDir,6
	je Dir6
	cmp mySHDir,7
	je Dir7

	jmp ENdDIr

	Dir0:    ;; to move my ball from [54,11] to [54,5]
		cmp dh,5
		jle ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		sub dh,3
		jmp Dir0



	Dir1:		;; to move my ball from [58,12] to [78,5]
		dec dh
		add dl,2
		DDD1:
		cmp dh,5
		jle ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		add dl,6
		sub dh,2
		jmp DDD1


	Dir2:		;; to move my ball from [60,14] to [99,14]
		add dl,3
		DDD2:
		cmp dl,99
		jge ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		add dl,6
		jmp DDD2


	Dir3:		;; to move my ball from [57,18] to [81,26]
		cmp dh,26
		jge ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		add dl,6
		add dh,2
		jmp Dir3


	Dir4:		;; to move my ball from [54,11] to [54,26]
		add dh,4
		DDD4:
		cmp dh,26
		jge ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		add dh,3
		jmp DDD4

	Dir5:		;; to move my ball from [52,18] to [27,26]

		sub dl,1
		DDD5:
		cmp dh,26
		jge ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		sub dl,6
		add dh,2
		jmp DDD5


	Dir6:		;; to move my ball from [51,14] to [15,14]
		cmp dl,15
		jle ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		sub dl,6
		jmp Dir6

	Dir7:		;; to move my ball from [52,12] to [30,5]
		dec dh
		sub dl,1
		DDD7:
		cmp dh,5
		jle ENdDIr
		call ShowProjectile
		mov eax, 50
		call Delay
		sub dl,6
		sub dh,2
		jmp DDD7


	ENdDIr:


	Ekie:

ret
ProjectileFUNC1  ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; here goes the lines to shoot the ball
ShootBall Proc

	;code for shooting and other checks with ball arrays

	call ProjectileFUNC1
	call chkInsertMyBall
	;updating myball color
		movzx eax, maxColor
		call RandomRange ; gives 0 -- maxColor-1
		inc eax
		mov myBallc, al

ret
ShootBall ENDP





;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;here goes the Input Handling
HandINPT Proc
	
	mov  eax,50          ; sleep, to allow OS to time slice
    call Delay           ; (otherwise, some key presses are lost)
	mov eax,0
    call ReadKey         ; look for keyboard input
	jz HIE


	
    ; Check for ESC (ASCII 1Bh)
    cmp al, 1Bh
    je EscKey
	cmp al,'P'
	je EscKey
    ; Check for Spacebar (ASCII 20h)
    cmp al, 20h
    je SpaceKey

    ; Check for WASD keys (ASCII codes)
    cmp al, 'W'
    je UpArrowKey
    cmp al, 'A'
    je LeftArrowKey
    cmp al, 'S'
    je DownArrowKey
    cmp al, 'D'
    je RightArrowKey

	cmp al, 'w'
    je UpArrowKey
    cmp al, 'a'
    je LeftArrowKey
    cmp al, 's'
    je DownArrowKey
    cmp al, 'd'
    je RightArrowKey

    ; Check for arrow keys (Scan codes in AH)
    cmp ah, 48h              ; Up arrow
    je UpArrowKey
    cmp ah, 50h              ; Down arrow
    je DownArrowKey
    cmp ah, 4Bh              ; Left arrow
    je LeftArrowKey
    cmp ah, 4Dh              ; Right arrow
    je RightArrowKey

	jmp HIE
	EscKey:
		call PauseMenu
		jmp HIE
	SpaceKey:
		call ShootBall
		jmp HIE
	UpArrowKey:
		mov al, mySHDir
		dec al
		jmp HIC
	DownArrowKey:
		mov al, mySHDir
		inc al
		jmp HIC
	LeftArrowKey:
		mov al, 6
		jmp HIC
	RightArrowKey:
		mov al, 2
		jmp HIC
	HIC:
		mov mySHDir,al
		cmp al,8
		jl HIC2
		mov al,0
		mov mySHDir,al
		jmp HIE
	HIC2:
		cmp al,0
		jge HIE
		mov al,7
		mov mySHDir,al
	HIE:
ret
HandINPT ENDP



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; to display the ball to be shooted
ShowMyBall Proc
	movzx ebx, mySHDir
	mov eax,0
	mov al, myBallc
	call GetsympBallColor
	call SetTextColor
	mov al, 'b'
	mov dl, myBallx[ebx]
	mov dh, myBally[ebx]
	call Gotoxy
		call WriteChar
		inc dh
		call Gotoxy
		call WriteChar
		inc dl
		call Gotoxy
		call WriteChar
		dec dh
		call Gotoxy
		call WriteChar
		mov eax,15
		call SetTextColor


ret
ShowMyBall ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;This function displays all the balls to their coordintes in arrays along wtih specified color
DisplayBAlls Proc
	movzx ebx, maxballs
	dec ebx

	DBL1:
		cmp ebx,0
		jl DBE12

		cmp cbs[ebx],0
		je DBC1

		cmp xbs[ebx],0
		jle DBC1

		mov eax,0
		mov al, cbs[ebx]
		call GetsympBallColor
		call SetTextColor
		mov al, 'b'
		mov dl, xbs[ebx]
		mov dh, ybs[ebx]
		call Gotoxy
		call WriteChar
		inc dh
		call Gotoxy
		call WriteChar
		inc dl
		call Gotoxy
		call WriteChar
		dec dh
		call Gotoxy
		call WriteChar
		mov eax,15
		call SetTextColor

	DBC1:
		dec ebx
		jmp DBL1
	DBE12:
ret
DisplayBAlls ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;code to to dec max balls by 1 and move the arry to back by one
RemNUllbaLL Proc
	cmp ebx, cmpubx
	jg RNBE

	cmp cbs[ebx],0
	jne RNBE

	RNBL1:
	inc ebx
		cmp ebx,cmpubx
		je RNBE

		mov al, cbs[ebx]
		mov cbs[ebx-1],al

		mov al, xbs[ebx]
		mov xbs[ebx-1],al

		mov al, ybs[ebx]
		mov ybs[ebx-1],al

		jmp RNBL1

	RNBE:
		mov al,maxballs
		dec al
		mov maxballs,al
ret
RemNUllbaLL ENDP


; level1 procedures

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;This function moves all the balls on the path shown by path lvl 1 function one by one in the loop
BALLMlvl1 Proc
	movzx ebx, maxballs
	mov cmpubx,ebx
	mov ebx,ecx	;will increment doen to the index given in ecx
	
	BM1:
		cmp ebx,cmpubx
		je BME1

		

		mov al, xbs[ebx]
		mov ah, ybs[ebx]

		;code to check if a ball is nill if so then to dec max balls by 1 and move the arry to back by one
		cmp cbs[ebx],0
		jne PC1

		;caode to to dec max balls by 1 and move the arry to back by one
		call RemNUllbaLL
		jmp BME1
		PC1:

		cmp al,99
		jl PL1

		jmp PC2
		PL1:
			cmp ah,5
			jg PC2

			add al,3
			jmp BMC1

		PC2:
			cmp ah,26
			jl PL2
			jmp PC3
		PL2:
			cmp al, 99
			jne PC3

			add ah,3
			jmp BMC1
			
		PC3:
			cmp al,15
			jg PL3
			jmp PC4
		PL3:
			cmp ah,26
			jne PC4

			sub al,3
			jmp BMC1

		PC4:
			cmp ah,8
			jg PL4
			jmp PC5
		PL4:
			cmp al,15
			jne PC5

			sub ah,3
			jmp BMC1
		PC5:
			cmp ah,8
			je PD5
			jmp BMC1
		PD5:	;when ball has reached the end point
			mov cbs[ebx],0
			dec alive
			dec maxballs
			jmp BME1

	BMC1:
		mov xbs[ebx],  al
		mov ybs[ebx],  ah
		inc ebx
		jmp BM1

	BME1:
ret
BALLMlvl1 ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;This function moves all the balls on the path shown by path lvl 2 function one by one in the loop
BALLMlvl2 Proc
	movzx ebx, maxballs
	mov cmpubx,ebx
	mov ebx,ecx	;will increment doen to the index given in ecx
	
	BM1:
		cmp ebx,cmpubx
		je BME1

		

		mov al, xbs[ebx]
		mov ah, ybs[ebx]

		;code to check if a ball is nill if so then to dec max balls by 1 and move the arry to back by one
		cmp cbs[ebx],0
		jne PC1

		;caode to to dec max balls by 1 and move the arry to back by one
		call RemNUllbaLL
		jmp BME1
		PC1:

		cmp al,99
		jl PL1

		jmp PC3
		PL1:
			cmp ah,5
			jne PC3

			add al,3
			jmp BMC1

		PC2:
		
			cmp ah,8
			jg PL2
			jmp PC4
		PL2:
			cmp al, 99
			jne PC4

			sub ah,3
			jmp BMC1
			
		PC3:
		cmp ah,5
		jne PLl3
		mov ah,26
		mov al,12
		PLl3:
			cmp al,99
			jl PL3
			jmp PC2
		PL3:
			cmp ah,26
			jne PC2

			add al,3
			jmp BMC1

		PC4:
		cmp al,99
		jne Pll4
		mov ah,26
		mov al,15
		Pll4:
			cmp ah,8
			jg PL4
			jmp PC5
		PL4:
			cmp al,15
			jne PC5

			sub ah,3
			jmp BMC1
		PC5:
			cmp ah,8
			je PD5
			jmp BMC1
		PD5:	;when ball has reached the end point
			mov cbs[ebx],0
			dec alive
			dec maxballs
			jmp BME1

	BMC1:
		mov xbs[ebx],  al
		mov ybs[ebx],  ah
		inc ebx
		jmp BM1

	BME1:
ret
BALLMlvl2 ENDP



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;This function moves all the balls on the path shown by path lvl 3 function one by one in the loop
BALLMlvl3 Proc
	movzx ebx, maxballs
	mov cmpubx,ebx
	mov ebx,ecx	;will increment doen to the index given in ecx
	
	BM1:
		cmp ebx,cmpubx
		je BME1

		

		mov al, xbs[ebx]
		mov ah, ybs[ebx]

		;code to check if a ball is nill if so then to dec max balls by 1 and move the arry to back by one
		cmp cbs[ebx],0
		jne PC1

		;caode to to dec max balls by 1 and move the arry to back by one
		call RemNUllbaLL
		jmp BME1
		PC1:

		cmp al,99
		jl PL1

		jmp PC3
		PL1:
			cmp ah,5
			jne PC3

			add al,3
			jmp BMC1

		PC2:
		
			cmp ah,8
			jg PL2
			jmp PC4
		PL2:
			cmp al, 99
			jne PC4

			cmp ah,20
			jne AB2

			mov ah,14
			AB2:
			sub ah,3
			jmp BMC1
			
		PC3:
		cmp ah,5
		jne PLl3
		mov ah,26
		mov al,12
		PLl3:
			cmp al,99
			jl PL3
			jmp PC2
		PL3:
			cmp ah,26
			jne PC2

			cmp al,45
			jne AB1

			mov al,63
			AB1:
			add al,3
			jmp BMC1

		PC4:
		cmp al,99
		jne Pll4
		mov ah,26
		mov al,15
		Pll4:
			cmp ah,8
			jg PL4
			jmp PC5
		PL4:
			cmp al,15
			jne PC5

			sub ah,3
			jmp BMC1
		PC5:
			cmp ah,8
			je PD5
			jmp BMC1
		PD5:	;when ball has reached the end point
			mov cbs[ebx],0
			dec alive
			dec maxballs
			jmp BME1

	BMC1:
		mov xbs[ebx],  al
		mov ybs[ebx],  ah
		inc ebx
		jmp BM1

	BME1:
ret
BALLMlvl3 ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; This shows end point of the path of lvl 1
DHOMELVL1 Proc
	mov dl,14
	mov dh,8
	mov eax,116
	call SetTextColor
	call Gotoxy
	mov al,'H'
	call WriteChar
	mov dl,15
	call Gotoxy
	mov al,'O'
	call WriteChar
	mov dl,16
	call Gotoxy
	mov al,'M'
	call WriteChar
	mov dl,17
	call Gotoxy
	mov al,'E'
	call WriteChar

	mov eax,15
	call  SetTextColor
ret
DHOMELVL1 ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; this shows the path of lvl 1
Path1 Proc
	
	mov dl,0
	mov al,'x'
	PTL1:
		cmp dl,99
		jg PTL2
		mov dh,5
		call Gotoxy
		call WriteChar
		add dl,3
		jmp PTL1
	PTL2:
		cmp dh, 26
		jg PTL3
		mov dl,99
		call Gotoxy
		call WriteChar
		add dh,3
		jmp PTL2


	PTL3:
		cmp dl,15
		jl PTL4
		mov dh,26
		call Gotoxy
		call WriteChar
		sub dl,3
		jmp PTL3

	PTL4:
		cmp dh, 11
		jl PTL5
		mov dl,15
		call Gotoxy
		call WriteChar
		sub dh,3
		jmp PTL4

	PTL5:
ret
Path1 ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; this shows the path of lvl 2
Path2 Proc
	
	mov dl,0
	mov al,'>'
	PTL1:
		cmp dl,99
		jg PTL3
		mov dh,5
		call Gotoxy
		call WriteChar
		add dl,3
		jmp PTL1
	PTL2:
	mov dh,23
	mov al,'^'
	PTL22:
		cmp dh, 5
		jle PTL4
		mov dl,99
		call Gotoxy
		call WriteChar
		sub dh,3
		jmp PTL22


	PTL3:
	mov dl,15
	PTL33:
		cmp dl,99
		jg PTL2
		mov dh,26
		call Gotoxy
		call WriteChar
		add dl,3
		jmp PTL33

	PTL4:
	mov dh,23
	mov dl,15
	mov al,'^'
	PTL44:
		cmp dh, 11
		jl PTL5
		mov dl,15
		call Gotoxy
		call WriteChar
		sub dh,3
		jmp PTL44

	PTL5:
ret
Path2 ENDP



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; this shows the path of lvl 3
Path3 Proc
	
	mov dl,0
	mov al,'>'
	PTL1:
		cmp dl,99
		jg PTL3
		mov dh,5
		call Gotoxy
		call WriteChar
		add dl,3
		jmp PTL1
	PTL2:
	mov dh,23
	mov al,'^'
	PTL22:
		cmp dh, 5
		jle PTL4
		mov dl,99


		cmp dh,17
		jne L2
		mov dh,11
		L2:
		call Gotoxy
		call WriteChar
		sub dh,3
		jmp PTL22


	PTL3:
	mov dl,15
	PTL33:
		cmp dl,99
		jg PTL2
		mov dh,26

		cmp dl,48
		jne L1
		mov dl,66
		L1:

		call Gotoxy
		call WriteChar
		add dl,3
		jmp PTL33

	PTL4:
	mov dh,23
	mov dl,15
	mov al,'^'
	PTL44:
		cmp dh, 11
		jl PTL5
		mov dl,15
		call Gotoxy
		call WriteChar
		sub dh,3
		jmp PTL44

	PTL5:
ret
Path3 ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
Boundary Proc

	mov eax,10
	call SetTextColor

	mov dl,0
	mov dh,4
	mov al,'_'
	BL1:
		cmp dl,101
		je BE1

		call gotoxy
		call writeChar
		inc dl
		jmp BL1
	BE1:
		mov dl,101
		mov dh,0
		mov al,'|'
	BL2:
		cmp dh,30
		je BE2

		call gotoxy
		call writeChar
		inc dh
		jmp BL2
	BE2:
	mov eax,15
	call SetTextColor

ret 
Boundary EndP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;function to show the record of current player
WritePlayer Proc
	mov dl,2
	mov dh,1
	call Gotoxy

	;msgName db "Name: ",0
;msgLives db "Lives: ",0
;msgLevel db "Level: ",0
;msgScore db "Score: ",0

	mov edx,offset msgName
	mov ecx,sizeof msgName
	call WriteString
	mov edx,offset namo
	mov ecx,sizeof namo
	call WriteString


	mov dl,2
	mov dh,2
	call Gotoxy
	mov edx,offset msgLives
	mov ecx,sizeof msgLives
	call WriteString
	movzx eax,alive
	call WriteDec

	mov dl,50
	mov dh,2
	call Gotoxy
	mov edx,offset msgLevel
	mov ecx,sizeof msgLevel
	call WriteString
	movzx eax,currLevel
	call WriteDec


	mov dl,85
	mov dh,2
	call Gotoxy
	mov edx,offset msgScore
	mov ecx,sizeof msgScore
	call WriteString
	movzx eax,score
	call WriteDec
	
ret
WritePlayer ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;this function calls the relevent functionalities of lvl 1
lvl1 Proc
	mov al, mblevel1
	mov maxballs, al
	mov al, clvl1
	mov maxColor, al
	call ballInitialize

	;updating myball color
		movzx eax, maxColor
		call RandomRange ; gives 0 -- maxColor-1
		inc eax
		mov myBallc, al


	L1:
		cmp cnt,000005h
		jne C1
		mov cnt,0
		mov ecx,0
		call BALLMlvl1
		
		
		C1:
		
		call Clrscr
		call Path1
		call DrawFrog
		call WritePlayer
		call Boundary
		call ShowMyBall
		call DisplayBAlls
		call HandINPT
		call DHOMELVL1
		mov eax,250
		call Delay 
		
		inc cnt
		cmp maxballs,0
		je C2
		cmp alive,0
		jne L1
C2:


ret
lvl1 EndP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;this function calls the relevent functionalities of lvl 2
lvl2 Proc
	mov al, mblevel2
	mov maxballs, al
	mov al, clvl2
	mov maxColor, al
	call ballInitialize

	;updating myball color
		movzx eax, maxColor
		call RandomRange ; gives 0 -- maxColor-1
		inc eax
		mov myBallc, al


	L1:
		cmp cnt,000004h
		jne C1
		mov cnt,0
		mov ecx,0
		call BALLMlvl2
		
		
		C1:
		
		call Clrscr
		call Path2
		call DrawFrog
		call WritePlayer
		call Boundary
		call ShowMyBall
		call DisplayBAlls
		call HandINPT
		call DHOMELVL1
		mov eax,250
		call Delay 
		
		inc cnt
		cmp maxballs,0
		je C2
		cmp alive,0
		jne L1
C2:


ret
lvl2 EndP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;this function calls the relevent functionalities of lvl 3
lvl3 Proc
	mov al, mblevel3
	mov maxballs, al
	mov al, clvl3
	mov maxColor, al
	call ballInitialize

	;updating myball color
		movzx eax, maxColor
		call RandomRange ; gives 0 -- maxColor-1
		inc eax
		mov myBallc, al


	L1:
		cmp cnt,000003h
		jne C1
		mov cnt,0
		mov ecx,0
		call BALLMlvl3
		
		
		C1:
		
		call Clrscr
		call Path3
		call DrawFrog
		call WritePlayer
		call Boundary
		call ShowMyBall
		call DisplayBAlls
		call HandINPT
		call DHOMELVL1
		mov eax,250
		call Delay 
		
		inc cnt
		cmp maxballs,0
		je C2
		cmp alive,0
		jne L1
C2:
ret
lvl3 EndP



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;this function manages and calls the respective level functionalities accordingly

Game Proc
	call Clrscr
	mov edx, offset msgNam
	call WriteString
	
	mov edx,offset namo
	mov ecx, sizeof namo 
	call ReadString

	mov score, 0
	mov currLevel,1
	mov alive,3
	call lvl1
	
	cmp alive,0
	je GRPE
	call clrscr
		mwrite "Succesfully Cleared Level 1"
		call WritePlayer
		call crlf
		call WaitMsg
	inc currLevel

	call lvl2

	cmp alive,0
	je GRPE

		call clrscr
		mwrite "Succesfully Cleared Level 2"
		call WritePlayer
		call crlf
		call WaitMsg
	inc currLevel

	call lvl3

	cmp alive,0
	je GRPE
		call clrscr
		mwrite "Succesfully Cleared Level 3"
		call WritePlayer
		call crlf
		call WaitMsg
		ret
	GRPE:
		call clrscr
		mwrite "Level Failed ! Failed to Protect the Forest!"
		call WritePlayer
		call crlf
		call WaitMsg
ret
Game ENDP



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
ScoreBOARD Proc

call ClrScr

call WritePlayer
call crlf

call WaitMsg
call clrscr
ret
ScoreBOARD ENDP


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
Rules Proc

call Clrscr

	mov eax,15
	call SetTextColor

	mov edx,0
	call Gotoxy

	mov edx,offset msgRules1
	call WriteString
	
	mov eax,116
	call SetTextColor
	mov edx,offset msgRules2
	call WriteString

	call DrawFrog
	call WaitMsg
	mov eax,15
	call SetTextColor
	mov edx,offset msgRules3
	call WriteString
	call crlf
call WaitMsg
call clrscr
ret
Rules ENDP
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;code for pause function
PauseMenu Proc
;writing initial texts
	mov eax, 15
	call SetTextColor

	PMPS:
	call Boundary
	;Displaying output the menu
	mov dl, 102
	mov dh, 8
	call Gotoxy

	mov edx,offset msgPauseMenu
	mov ecx,sizeof msgPauseMenu
	call WriteString

	mov dl, 102
	mov dh, 9
	call Gotoxy

	mov edx,offset msgOption1
	mov ecx,sizeof msgOption1
	call WriteString

	mov dl, 102
	mov dh, 10
	call Gotoxy

	mov edx,offset msgOption2
	mov ecx,sizeof msgOption2
	call WriteString

	mov dl, 102
	mov dh, 11
	call Gotoxy

	mov edx,offset msgOption3
	mov ecx,sizeof msgOption3
	call WriteString

	mov dl, 102
	mov dh, 12
	call Gotoxy

	mov edx,offset msgOption4
	mov ecx,sizeof msgOption4
	call WriteString

	mov dl, 102
	mov dh, 13
	call Gotoxy

	mov edx,offset msgOption5
	mov ecx,sizeof msgOption5
	call WriteString

	mov dl, 102
	mov dh, 14
	call Gotoxy

	;;Taking input
	call ReadChar


    ; Check for ESC (ASCII 1Bh)
    cmp al, 1Bh
    je Option1

	cmp al, '1'
	je Option1

	cmp al, '2'
	je Option2

	cmp al, '3'
	je Option3

	cmp al, '4'
	je Option4

	cmp al, '5'
	je Option5



	jmp PMPS
	Option1:
	jmp PMPE


	Option2:
	call ballInitialize
	jmp PMPE

	Option3:
	call ScoreBOARD
	jmp PMPS

	Option4:
	call Rules
	jmp PMPS

	Option5:
	call ExitZuma
	jmp PMPS

	PMPE:
ret
PauseMenu ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;code to store the name and score and then exit the program

ExitZuma Proc
call Clrscr
mov dl,3
mov dh,3
call Gotoxy

mov edx, offset msgOption6 
mov ecx, sizeof msgOption6 
call WriteString

CALL readchar

cmp al,'Y'
je WME
cmp al,'y'
je WME
ret
WME:
call crlf
call Waitmsg

call Clrscr
exit
ExitZuma ENDP



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;The mnu is main game menu where one selects the options to play or exit or do some other stuff in the game
Menu Proc
call Clrscr
	mov edx, offset msgMNU
	call WriteString
	call ReadInt
	mov mnuIn,al

	cmp mnuIn,1
	je G1
	cmp mnuIn,2
	je G2
	cmp mnuIn,3
	je G3
	cmp mnuIn,4
	je G5

	jmp G4

	G1:
		call Game
		jmp G4
	G2:
		call ScoreBOARD
		jmp G4
	G3:
		call Rules
		jmp G4
	G4:
		call Menu
		jmp G6
	G5:
		call exitZuma
		jmp G4
	G6:
ret
Menu ENDP

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;; this is the main function where the main functionality of game is being managed
main Proc

	mWrite "Welcome To Zuma Game. A Mystical Defence to protect the forrest!"
	call crlf
	mov edx,offset msgRules1
	call WriteString
	mWrite "Home"
	call WaitMsg
	call Clrscr


	mov score,0
	call Menu


main EndP
End Main