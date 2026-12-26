;=======================;
;      VMUlleyball      ;
;=======================;

;=======================;
;  Prepare Application  ;
;=======================;
  .org	$00
	jmpf	start

	.org	$03
	reti	

	.org	$0b
	reti	
	
	.org	$13
	reti	

	.org	$1b
	jmpf	t1int
	
	.org	$23
	reti	

	.org	$2b
	reti	
	
	.org	$33
	reti	

	.org	$3b
	reti	

	.org	$43
	reti	

	.org	$4b
	clr1	p3int,0
	clr1	p3int,1
    reti

;nop_irq:
;	reti

	.org	$130	
t1int:
	push	ie
	clr1	ie,7
	not1	ext,0
	jmpf	t1int
	pop	ie
	reti

	.org	$1f0

Goodbye:	
	not1	ext,0
	jmpf	Goodbye

;=======================;
;	Include Libraries	;
;=======================;
.include "./lib/sfr.i"
.include "./lib/libperspective.asm"

;=======================;
;   Define Variables:   ;
;=======================;
p3_pressed              =       $4      ; 1 Byte
p3_last_input           =       $5      ; 1 Byte
Player1_X_Pos			=		$6
Player1_Y_Pos			=		$7
Player2_X_Pos			=		$8
Player2_Y_Pos			=		$9
Ball_X_Pos				=		$a
Ball_X_Pos				=		$b
Camera_X_Pos			=		$c
Camera_Y_Pos			=		$d
; Ball_X_Accel			=
Ball_Y_Accel			=

;=======================;
;       Constants       ;
;=======================;
T_BTN_SLEEP              equ     7
T_BTN_MODE               equ     6
T_BTN_B1				 equ	 5
T_BTN_A1				 equ	 4
T_BTN_RIGHT1             equ     3
T_BTN_LEFT1              equ     2
T_BTN_DOWN1              equ     1
T_BTN_UP1                equ     0


;=======================;
;VMU Application Header ;
;=======================;
; To-Do!
;.include "GameHeader.i"
; Credits/Thanks To All The Usual Suspects:	
	.org	$680
  .byte   "Thanks To:      "
  .byte   "Kresna Susila,  "
  .byte   "4 LibPerspective"
  .byte   "Walter Tetzner, "
  .byte   "  For WaterBear,"
  .byte   "Falco Girgis,   "
  .byte   " For ElysianVMU,"
  .byte   "Dmitry Grinberg,"
  .byte   "    For VMU.PDF,"
  .byte   "Marcus Comstedt,"
  .byte   "   For Tetris.S,"
  .byte   "Sebastian Mihai,"
  .byte   "4 RainingSquares"
  .byte   "Tyco, For Chao  "
  .byte   "Editor VMI File,"
  .byte   "Trent,          "
  .byte   "Speud, For  VMU "
  .byte   "Tool/DreamExplr,"
  .byte   "RetroOnyx, For  "
  .byte   "  Coder's Cable,"
  .byte   "   Cypress,     "
  .byte   "ProgrammingDude,"
  .byte   "  TheCBarpsh,   "
  .byte   "  And Many More."
  .byte   " + Probaly More "
  .byte   " To Come!       "
  .byte   "And You,        "
  .byte   "    For Playing!"
  .byte   "HBD,+M.!GBRDDRAA"
    
;=======================;
; Main program
;=======================;

start:
    ; Instantiate + Initilaize Variables, I.E. mov #1, candles_lit In The Hanukkah Menorah.
Main_Loop:
.Get_Input    
	callf Get_Input
    ld p3
.Movement_Logic ; Player Movement Logic
	; Assign Ball's Vertical Momentum During Collision Check With Player.
.Handle_Gravity ; Ball Movement Logic
	ld Bally_Y_Pos 
	add Ball_Y_Accel
.Handle_Speed_Cap
.Draw_Graphics
	P_Blit_Screen
