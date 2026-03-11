
_EXT_INT0_Init:

;EXT_INT.c,8 :: 		void EXT_INT0_Init(void)
;EXT_INT.c,11 :: 		GPIO_SetPinDirection(GPIO_PORTB, GPIO_PIN0, GPIO_INPUT);
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinDirection_Port+0
	CLRF       FARG_GPIO_SetPinDirection_Pin+0
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinDirection_Direction+0
	CALL       _GPIO_SetPinDirection+0
;EXT_INT.c,14 :: 		CLR_BIT(OPTION_REG, OPTION_INTEDG);
	MOVLW      191
	ANDWF      129, 1
;EXT_INT.c,17 :: 		CLR_BIT(INTCON, INTCON_INTF);
	MOVLW      253
	ANDWF      11, 1
;EXT_INT.c,20 :: 		SET_BIT(INTCON, INTCON_INTE);
	BSF        11, 4
;EXT_INT.c,21 :: 		SET_BIT(INTCON, INTCON_GIE);
	BSF        11, 7
;EXT_INT.c,22 :: 		}
L_end_EXT_INT0_Init:
	RETURN
; end of _EXT_INT0_Init

_EXT_INT0_Enable:

;EXT_INT.c,24 :: 		void EXT_INT0_Enable(void)
;EXT_INT.c,26 :: 		SET_BIT(INTCON, INTCON_INTE);
	BSF        11, 4
;EXT_INT.c,27 :: 		SET_BIT(INTCON, INTCON_GIE);
	BSF        11, 7
;EXT_INT.c,28 :: 		}
L_end_EXT_INT0_Enable:
	RETURN
; end of _EXT_INT0_Enable

_EXT_INT0_Disable:

;EXT_INT.c,30 :: 		void EXT_INT0_Disable(void)
;EXT_INT.c,32 :: 		CLR_BIT(INTCON, INTCON_INTE);
	MOVLW      239
	ANDWF      11, 1
;EXT_INT.c,33 :: 		}
L_end_EXT_INT0_Disable:
	RETURN
; end of _EXT_INT0_Disable

_EXT_INT0_SetEdge:

;EXT_INT.c,35 :: 		void EXT_INT0_SetEdge(u8 edge_type)
;EXT_INT.c,37 :: 		if (edge_type == EXT_INT_RISING_EDGE)
	MOVF       FARG_EXT_INT0_SetEdge_edge_type+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_EXT_INT0_SetEdge0
;EXT_INT.c,38 :: 		SET_BIT(OPTION_REG, OPTION_INTEDG);
	BSF        129, 6
	GOTO       L_EXT_INT0_SetEdge1
L_EXT_INT0_SetEdge0:
;EXT_INT.c,40 :: 		CLR_BIT(OPTION_REG, OPTION_INTEDG);
	MOVLW      191
	ANDWF      129, 1
L_EXT_INT0_SetEdge1:
;EXT_INT.c,41 :: 		}
L_end_EXT_INT0_SetEdge:
	RETURN
; end of _EXT_INT0_SetEdge

_EXT_INT0_SetCallback:

;EXT_INT.c,43 :: 		void EXT_INT0_SetCallback(void (*ptr)(void))
;EXT_INT.c,45 :: 		EXT_INT0_Callback = ptr;
	MOVF       FARG_EXT_INT0_SetCallback_ptr+0, 0
	MOVWF      EXT_INT_EXT_INT0_Callback+0
	MOVF       FARG_EXT_INT0_SetCallback_ptr+1, 0
	MOVWF      EXT_INT_EXT_INT0_Callback+1
	MOVF       FARG_EXT_INT0_SetCallback_ptr+2, 0
	MOVWF      EXT_INT_EXT_INT0_Callback+2
	MOVF       FARG_EXT_INT0_SetCallback_ptr+3, 0
;EXT_INT.c,46 :: 		}
L_end_EXT_INT0_SetCallback:
	RETURN
; end of _EXT_INT0_SetCallback

_EXT_INT0_IRQHandler:

;EXT_INT.c,50 :: 		void EXT_INT0_IRQHandler(void)
;EXT_INT.c,52 :: 		if (!GET_BIT(INTCON, INTCON_INTF))
	MOVF       11, 0
	MOVWF      R1+0
	RRF        R1+0, 1
	BCF        R1+0, 7
	BTFSC      R1+0, 0
	GOTO       L_EXT_INT0_IRQHandler2
;EXT_INT.c,53 :: 		return;                         /* not an EXT_INT0 interrupt */
	GOTO       L_end_EXT_INT0_IRQHandler
L_EXT_INT0_IRQHandler2:
;EXT_INT.c,55 :: 		if (EXT_INT0_Callback != NULL_PTR)
	MOVF       EXT_INT_EXT_INT0_Callback+0, 0
	MOVWF      R1+0
	MOVF       EXT_INT_EXT_INT0_Callback+1, 0
	MOVWF      R1+1
	MOVF       EXT_INT_EXT_INT0_Callback+2, 0
	MOVWF      R1+2
	MOVF       EXT_INT_EXT_INT0_Callback+3, 0
	MOVWF      R1+3
	MOVLW      0
	MOVWF      R0+0
	XORWF      R1+3, 0
	BTFSS      STATUS+0, 2
	GOTO       L__EXT_INT0_IRQHandler10
	MOVF       R0+0, 0
	XORWF      R1+2, 0
	BTFSS      STATUS+0, 2
	GOTO       L__EXT_INT0_IRQHandler10
	MOVF       R0+0, 0
	XORWF      R1+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__EXT_INT0_IRQHandler10
	MOVF       R1+0, 0
	XORLW      0
L__EXT_INT0_IRQHandler10:
	BTFSC      STATUS+0, 2
	GOTO       L_EXT_INT0_IRQHandler3
;EXT_INT.c,56 :: 		EXT_INT0_Callback();
	MOVF       EXT_INT_EXT_INT0_Callback+0, 0
	MOVWF      ___DoICPAddr+0
	MOVF       EXT_INT_EXT_INT0_Callback+1, 0
	MOVWF      ___DoICPAddr+1
	CALL       _____DoIFC+0
L_EXT_INT0_IRQHandler3:
;EXT_INT.c,58 :: 		CLR_BIT(INTCON, INTCON_INTF);
	MOVLW      253
	ANDWF      11, 1
;EXT_INT.c,59 :: 		}
L_end_EXT_INT0_IRQHandler:
	RETURN
; end of _EXT_INT0_IRQHandler
