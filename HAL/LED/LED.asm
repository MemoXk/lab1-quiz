
_LED_Init:

;LED.c,5 :: 		void LED_Init(u8 Port, u8 Pin)
;LED.c,7 :: 		GPIO_SetPinDirection(Port, Pin, GPIO_OUTPUT);
	MOVF       FARG_LED_Init_Port+0, 0
	MOVWF      FARG_GPIO_SetPinDirection_Port+0
	MOVF       FARG_LED_Init_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinDirection_Pin+0
	CLRF       FARG_GPIO_SetPinDirection_Direction+0
	CALL       _GPIO_SetPinDirection+0
;LED.c,8 :: 		}
L_end_LED_Init:
	RETURN
; end of _LED_Init

_LED_On:

;LED.c,10 :: 		void LED_On(u8 Port, u8 Pin)
;LED.c,12 :: 		GPIO_SetPinValue(Port, Pin, GPIO_HIGH);
	MOVF       FARG_LED_On_Port+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	MOVF       FARG_LED_On_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Pin+0
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
;LED.c,13 :: 		}
L_end_LED_On:
	RETURN
; end of _LED_On

_LED_Off:

;LED.c,15 :: 		void LED_Off(u8 Port, u8 Pin)
;LED.c,17 :: 		GPIO_SetPinValue(Port, Pin, GPIO_LOW);
	MOVF       FARG_LED_Off_Port+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	MOVF       FARG_LED_Off_Pin+0, 0
	MOVWF      FARG_GPIO_SetPinValue_Pin+0
	CLRF       FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
;LED.c,18 :: 		}
L_end_LED_Off:
	RETURN
; end of _LED_Off

_LED_Toggle:

;LED.c,25 :: 		void LED_Toggle(u8 Port, u8 Pin)
;LED.c,27 :: 		switch(Port)
	GOTO       L_LED_Toggle0
;LED.c,29 :: 		case GPIO_PORTA: PORTA ^= (1u << Pin); break;
L_LED_Toggle2:
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__LED_Toggle12:
	BTFSC      STATUS+0, 2
	GOTO       L__LED_Toggle13
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__LED_Toggle12
L__LED_Toggle13:
	MOVF       R0+0, 0
	XORWF      5, 1
	GOTO       L_LED_Toggle1
;LED.c,30 :: 		case GPIO_PORTB: PORTB ^= (1u << Pin); break;
L_LED_Toggle3:
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__LED_Toggle14:
	BTFSC      STATUS+0, 2
	GOTO       L__LED_Toggle15
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__LED_Toggle14
L__LED_Toggle15:
	MOVF       R0+0, 0
	XORWF      6, 1
	GOTO       L_LED_Toggle1
;LED.c,31 :: 		case GPIO_PORTC: PORTC ^= (1u << Pin); break;
L_LED_Toggle4:
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__LED_Toggle16:
	BTFSC      STATUS+0, 2
	GOTO       L__LED_Toggle17
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__LED_Toggle16
L__LED_Toggle17:
	MOVF       R0+0, 0
	XORWF      7, 1
	GOTO       L_LED_Toggle1
;LED.c,32 :: 		case GPIO_PORTD: PORTD ^= (1u << Pin); break;
L_LED_Toggle5:
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__LED_Toggle18:
	BTFSC      STATUS+0, 2
	GOTO       L__LED_Toggle19
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__LED_Toggle18
L__LED_Toggle19:
	MOVF       R0+0, 0
	XORWF      8, 1
	GOTO       L_LED_Toggle1
;LED.c,33 :: 		case GPIO_PORTE: PORTE ^= (1u << Pin); break;
L_LED_Toggle6:
	MOVF       FARG_LED_Toggle_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__LED_Toggle20:
	BTFSC      STATUS+0, 2
	GOTO       L__LED_Toggle21
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__LED_Toggle20
L__LED_Toggle21:
	MOVF       R0+0, 0
	XORWF      9, 1
	GOTO       L_LED_Toggle1
;LED.c,34 :: 		default: break;
L_LED_Toggle7:
	GOTO       L_LED_Toggle1
;LED.c,35 :: 		}
L_LED_Toggle0:
	MOVF       FARG_LED_Toggle_Port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_LED_Toggle2
	MOVF       FARG_LED_Toggle_Port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_LED_Toggle3
	MOVF       FARG_LED_Toggle_Port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_LED_Toggle4
	MOVF       FARG_LED_Toggle_Port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_LED_Toggle5
	MOVF       FARG_LED_Toggle_Port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_LED_Toggle6
	GOTO       L_LED_Toggle7
L_LED_Toggle1:
;LED.c,36 :: 		}
L_end_LED_Toggle:
	RETURN
; end of _LED_Toggle
