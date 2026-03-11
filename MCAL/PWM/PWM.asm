
_PWM_Init:

;PWM.c,6 :: 		void PWM_Init(void)
;PWM.c,9 :: 		PR2 = PWM_PR2_VALUE;
	MOVLW      99
	MOVWF      146
;PWM.c,12 :: 		CCPR1L  = PWM_INIT_DUTY_PCT;
	MOVLW      25
	MOVWF      21
;PWM.c,13 :: 		CCP1CON = (CCP1CON & 0xCFu);              /* clear bits 5:4 (DC1B1:DC1B0)  */
	MOVLW      207
	ANDWF      23, 1
;PWM.c,16 :: 		CLR_BIT(TRISC, TRISC_CCP1PIN);
	MOVLW      251
	ANDWF      135, 1
;PWM.c,19 :: 		T2CON = (1u << T2CON_TMR2ON) | (PWM_PRESCALER & 0x03u);
	MOVLW      5
	MOVWF      18
;PWM.c,22 :: 		CCP1CON = (CCP1CON & 0xF0u) | CCP1_PWM_MODE;
	MOVLW      240
	ANDWF      23, 0
	MOVWF      R0+0
	MOVLW      12
	IORWF      R0+0, 0
	MOVWF      23
;PWM.c,23 :: 		}
L_end_PWM_Init:
	RETURN
; end of _PWM_Init

_PWM_SetDutyCycle:

;PWM.c,25 :: 		void PWM_SetDutyCycle(u8 percent)
;PWM.c,31 :: 		CCPR1L  = percent;
	MOVF       FARG_PWM_SetDutyCycle_percent+0, 0
	MOVWF      21
;PWM.c,32 :: 		CCP1CON = (CCP1CON & 0xCFu) | CCP1_PWM_MODE;    /* clear DC LSBs, keep mode */
	MOVLW      207
	ANDWF      23, 0
	MOVWF      R0+0
	MOVLW      12
	IORWF      R0+0, 0
	MOVWF      23
;PWM.c,33 :: 		}
L_end_PWM_SetDutyCycle:
	RETURN
; end of _PWM_SetDutyCycle
