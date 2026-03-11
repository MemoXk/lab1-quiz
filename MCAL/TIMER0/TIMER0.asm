
_TIMER0_Init:

;TIMER0.c,9 :: 		void TIMER0_Init(void)
;TIMER0.c,12 :: 		CLR_BIT(OPTION_REG, OPTION_T0CS);
	MOVLW      223
	ANDWF      129, 1
;TIMER0.c,15 :: 		CLR_BIT(OPTION_REG, OPTION_PSA);
	MOVLW      247
	ANDWF      129, 1
;TIMER0.c,18 :: 		OPTION_REG = (OPTION_REG & 0xF8u) | (TIMER0_PRESCALER & 0x07u);
	MOVLW      248
	ANDWF      129, 0
	MOVWF      R0+0
	MOVLW      7
	IORWF      R0+0, 0
	MOVWF      129
;TIMER0.c,21 :: 		TMR0 = 0;
	CLRF       1
;TIMER0.c,24 :: 		CLR_BIT(INTCON, INTCON_T0IF);
	MOVLW      251
	ANDWF      11, 1
;TIMER0.c,25 :: 		}
L_end_TIMER0_Init:
	RETURN
; end of _TIMER0_Init

_TIMER0_EnableInterrupt:

;TIMER0.c,27 :: 		void TIMER0_EnableInterrupt(void)
;TIMER0.c,29 :: 		CLR_BIT(INTCON, INTCON_T0IF);
	MOVLW      251
	ANDWF      11, 1
;TIMER0.c,30 :: 		SET_BIT(INTCON, INTCON_T0IE);
	BSF        11, 5
;TIMER0.c,31 :: 		SET_BIT(INTCON, INTCON_GIE);
	BSF        11, 7
;TIMER0.c,32 :: 		}
L_end_TIMER0_EnableInterrupt:
	RETURN
; end of _TIMER0_EnableInterrupt

_TIMER0_Reset:

;TIMER0.c,34 :: 		void TIMER0_Reset(void)
;TIMER0.c,36 :: 		ovf_count = 0;
	CLRF       TIMER0_ovf_count+0
;TIMER0.c,37 :: 		TMR0 = 0;
	CLRF       1
;TIMER0.c,38 :: 		CLR_BIT(INTCON, INTCON_T0IF);
	MOVLW      251
	ANDWF      11, 1
;TIMER0.c,39 :: 		}
L_end_TIMER0_Reset:
	RETURN
; end of _TIMER0_Reset

_TIMER0_SetCallback:

;TIMER0.c,41 :: 		void TIMER0_SetCallback(void (*ptr)(void))
;TIMER0.c,43 :: 		TIMER0_Callback = ptr;
	MOVF       FARG_TIMER0_SetCallback_ptr+0, 0
	MOVWF      TIMER0_TIMER0_Callback+0
	MOVF       FARG_TIMER0_SetCallback_ptr+1, 0
	MOVWF      TIMER0_TIMER0_Callback+1
	MOVF       FARG_TIMER0_SetCallback_ptr+2, 0
	MOVWF      TIMER0_TIMER0_Callback+2
	MOVF       FARG_TIMER0_SetCallback_ptr+3, 0
;TIMER0.c,44 :: 		}
L_end_TIMER0_SetCallback:
	RETURN
; end of _TIMER0_SetCallback

_TIMER0_IRQHandler:

;TIMER0.c,51 :: 		void TIMER0_IRQHandler(void)
;TIMER0.c,53 :: 		if (!GET_BIT(INTCON, INTCON_T0IF))
	MOVF       11, 0
	MOVWF      R1+0
	RRF        R1+0, 1
	BCF        R1+0, 7
	RRF        R1+0, 1
	BCF        R1+0, 7
	BTFSC      R1+0, 0
	GOTO       L_TIMER0_IRQHandler0
;TIMER0.c,54 :: 		return;                               /* not a Timer0 overflow */
	GOTO       L_end_TIMER0_IRQHandler
L_TIMER0_IRQHandler0:
;TIMER0.c,56 :: 		ovf_count++;
	INCF       TIMER0_ovf_count+0, 1
;TIMER0.c,58 :: 		if (ovf_count < TIMER0_OVF_FULL_COUNT)
	MOVLW      76
	SUBWF      TIMER0_ovf_count+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_TIMER0_IRQHandler1
;TIMER0.c,60 :: 		TMR0 = 0;                             /* next: full overflow   */
	CLRF       1
;TIMER0.c,61 :: 		}
	GOTO       L_TIMER0_IRQHandler2
L_TIMER0_IRQHandler1:
;TIMER0.c,62 :: 		else if (ovf_count == TIMER0_OVF_FULL_COUNT)
	MOVF       TIMER0_ovf_count+0, 0
	XORLW      76
	BTFSS      STATUS+0, 2
	GOTO       L_TIMER0_IRQHandler3
;TIMER0.c,64 :: 		TMR0 = TIMER0_PRELOAD;                /* next: partial overflow */
	MOVLW      181
	MOVWF      1
;TIMER0.c,65 :: 		}
	GOTO       L_TIMER0_IRQHandler4
L_TIMER0_IRQHandler3:
;TIMER0.c,68 :: 		ovf_count = 0;
	CLRF       TIMER0_ovf_count+0
;TIMER0.c,69 :: 		TMR0 = 0;                             /* restart cycle          */
	CLRF       1
;TIMER0.c,70 :: 		if (TIMER0_Callback != NULL_PTR)
	MOVF       TIMER0_TIMER0_Callback+0, 0
	MOVWF      R1+0
	MOVF       TIMER0_TIMER0_Callback+1, 0
	MOVWF      R1+1
	MOVF       TIMER0_TIMER0_Callback+2, 0
	MOVWF      R1+2
	MOVF       TIMER0_TIMER0_Callback+3, 0
	MOVWF      R1+3
	MOVLW      0
	MOVWF      R0+0
	XORWF      R1+3, 0
	BTFSS      STATUS+0, 2
	GOTO       L__TIMER0_IRQHandler11
	MOVF       R0+0, 0
	XORWF      R1+2, 0
	BTFSS      STATUS+0, 2
	GOTO       L__TIMER0_IRQHandler11
	MOVF       R0+0, 0
	XORWF      R1+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__TIMER0_IRQHandler11
	MOVF       R1+0, 0
	XORLW      0
L__TIMER0_IRQHandler11:
	BTFSC      STATUS+0, 2
	GOTO       L_TIMER0_IRQHandler5
;TIMER0.c,71 :: 		TIMER0_Callback();                /* ~2.5 seconds elapsed   */
	MOVF       TIMER0_TIMER0_Callback+0, 0
	MOVWF      ___DoICPAddr+0
	MOVF       TIMER0_TIMER0_Callback+1, 0
	MOVWF      ___DoICPAddr+1
	CALL       _____DoIFC+0
L_TIMER0_IRQHandler5:
;TIMER0.c,72 :: 		}
L_TIMER0_IRQHandler4:
L_TIMER0_IRQHandler2:
;TIMER0.c,74 :: 		CLR_BIT(INTCON, INTCON_T0IF);
	MOVLW      251
	ANDWF      11, 1
;TIMER0.c,75 :: 		}
L_end_TIMER0_IRQHandler:
	RETURN
; end of _TIMER0_IRQHandler
