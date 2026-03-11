
_MOTOR_Init:

;MOTOR.c,7 :: 		void MOTOR_Init(void)
;MOTOR.c,10 :: 		GPIO_SetPinDirection(MOTOR_IN1_PORT, MOTOR_IN1_PIN, GPIO_OUTPUT);
	MOVLW      2
	MOVWF      FARG_GPIO_SetPinDirection_Port+0
	CLRF       FARG_GPIO_SetPinDirection_Pin+0
	CLRF       FARG_GPIO_SetPinDirection_Direction+0
	CALL       _GPIO_SetPinDirection+0
;MOTOR.c,11 :: 		GPIO_SetPinDirection(MOTOR_IN2_PORT, MOTOR_IN2_PIN, GPIO_OUTPUT);
	MOVLW      2
	MOVWF      FARG_GPIO_SetPinDirection_Port+0
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinDirection_Pin+0
	CLRF       FARG_GPIO_SetPinDirection_Direction+0
	CALL       _GPIO_SetPinDirection+0
;MOTOR.c,12 :: 		GPIO_SetPinValue(MOTOR_IN1_PORT, MOTOR_IN1_PIN, GPIO_HIGH);
	MOVLW      2
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	CLRF       FARG_GPIO_SetPinValue_Pin+0
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
;MOTOR.c,13 :: 		GPIO_SetPinValue(MOTOR_IN2_PORT, MOTOR_IN2_PIN, GPIO_LOW);
	MOVLW      2
	MOVWF      FARG_GPIO_SetPinValue_Port+0
	MOVLW      1
	MOVWF      FARG_GPIO_SetPinValue_Pin+0
	CLRF       FARG_GPIO_SetPinValue_Value+0
	CALL       _GPIO_SetPinValue+0
;MOTOR.c,16 :: 		PWM_Init();
	CALL       _PWM_Init+0
;MOTOR.c,17 :: 		}
L_end_MOTOR_Init:
	RETURN
; end of _MOTOR_Init

_MOTOR_SetSpeed:

;MOTOR.c,19 :: 		void MOTOR_SetSpeed(u8 duty_percent)
;MOTOR.c,21 :: 		PWM_SetDutyCycle(duty_percent);
	MOVF       FARG_MOTOR_SetSpeed_duty_percent+0, 0
	MOVWF      FARG_PWM_SetDutyCycle_percent+0
	CALL       _PWM_SetDutyCycle+0
;MOTOR.c,22 :: 		}
L_end_MOTOR_SetSpeed:
	RETURN
; end of _MOTOR_SetSpeed
