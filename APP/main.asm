
main_Timer0Callback:

;main.c,41 :: 		static void Timer0Callback(void)
;main.c,43 :: 		if (led1_active)
	MOVF       main_led1_active+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main_Timer0Callback0
;main.c,44 :: 		LED_Toggle(LED1_PORT, LED1_PIN);
	MOVLW      1
	MOVWF      FARG_LED_Toggle_Port+0
	MOVLW      1
	MOVWF      FARG_LED_Toggle_Pin+0
	CALL       _LED_Toggle+0
L_main_Timer0Callback0:
;main.c,45 :: 		}
L_end_Timer0Callback:
	RETURN
; end of main_Timer0Callback

main_SW1Callback:

;main.c,48 :: 		static void SW1Callback(void)
;main.c,50 :: 		LED_Toggle(LED2_PORT, LED2_PIN);
	CLRF       FARG_LED_Toggle_Port+0
	MOVLW      4
	MOVWF      FARG_LED_Toggle_Pin+0
	CALL       _LED_Toggle+0
;main.c,51 :: 		ext_counter++;
	INCF       main_ext_counter+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	MOVWF      main_ext_counter+0
;main.c,53 :: 		if (ext_counter >= 5)
	MOVLW      5
	SUBWF      main_ext_counter+0, 0
	BTFSS      STATUS+0, 0
	GOTO       L_main_SW1Callback1
;main.c,55 :: 		led1_active = 0;   /* stop LED1 blinking      */
	CLRF       main_led1_active+0
;main.c,56 :: 		LED2_On();         /* LED2 permanently ON     */
	CLRF       FARG_LED_Off_Port+0
	MOVLW      4
	MOVWF      FARG_LED_Off_Pin+0
	CALL       _LED_Off+0
;main.c,57 :: 		}
L_main_SW1Callback1:
;main.c,58 :: 		}
L_end_SW1Callback:
	RETURN
; end of main_SW1Callback

_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;main.c,61 :: 		void interrupt()
;main.c,63 :: 		TIMER0_IRQHandler();
	CALL       _TIMER0_IRQHandler+0
;main.c,64 :: 		EXT_INT0_IRQHandler();
	CALL       _EXT_INT0_IRQHandler+0
;main.c,65 :: 		}
L_end_interrupt:
L__interrupt8:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;main.c,67 :: 		void main()
;main.c,70 :: 		LED_Init(LED1_PORT, LED1_PIN);
	MOVLW      1
	MOVWF      FARG_LED_Init_Port+0
	MOVLW      1
	MOVWF      FARG_LED_Init_Pin+0
	CALL       _LED_Init+0
;main.c,71 :: 		LED_Init(LED2_PORT, LED2_PIN);
	CLRF       FARG_LED_Init_Port+0
	MOVLW      4
	MOVWF      FARG_LED_Init_Pin+0
	CALL       _LED_Init+0
;main.c,72 :: 		SWITCH_Init(SW2_PORT, SW2_PIN);
	MOVLW      1
	MOVWF      FARG_SWITCH_Init_Port+0
	MOVLW      4
	MOVWF      FARG_SWITCH_Init_Pin+0
	CALL       _SWITCH_Init+0
;main.c,75 :: 		TIMER0_Init();
	CALL       _TIMER0_Init+0
;main.c,76 :: 		TIMER0_SetCallback(Timer0Callback);
	MOVLW      main_Timer0Callback+0
	MOVWF      FARG_TIMER0_SetCallback_ptr+0
	MOVLW      hi_addr(main_Timer0Callback+0)
	MOVWF      FARG_TIMER0_SetCallback_ptr+1
	MOVLW      0
	MOVWF      FARG_TIMER0_SetCallback_ptr+2
	MOVLW      0
	CALL       _TIMER0_SetCallback+0
;main.c,77 :: 		TIMER0_EnableInterrupt();
	CALL       _TIMER0_EnableInterrupt+0
;main.c,80 :: 		EXT_INT0_Init();
	CALL       _EXT_INT0_Init+0
;main.c,81 :: 		EXT_INT0_SetCallback(SW1Callback);
	MOVLW      main_SW1Callback+0
	MOVWF      FARG_EXT_INT0_SetCallback_ptr+0
	MOVLW      hi_addr(main_SW1Callback+0)
	MOVWF      FARG_EXT_INT0_SetCallback_ptr+1
	MOVLW      0
	MOVWF      FARG_EXT_INT0_SetCallback_ptr+2
	MOVLW      0
	CALL       _EXT_INT0_SetCallback+0
;main.c,83 :: 		while (1)
L_main2:
;main.c,86 :: 		if (SWITCH_GetState(SW2_PORT, SW2_PIN) == SWITCH_PRESSED)
	MOVLW      1
	MOVWF      FARG_SWITCH_GetState_Port+0
	MOVLW      4
	MOVWF      FARG_SWITCH_GetState_Pin+0
	CALL       _SWITCH_GetState+0
	MOVF       R0+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main4
;main.c,88 :: 		TIMER0_Reset();
	CALL       _TIMER0_Reset+0
;main.c,89 :: 		}
L_main4:
;main.c,90 :: 		}
	GOTO       L_main2
;main.c,91 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
