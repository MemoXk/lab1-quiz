#line 1 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/HAL/MOTOR/MOTOR.c"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/motor_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../services/std_types.h"




typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;


typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;


typedef float f32;
typedef double f64;
typedef long double f128;
#line 12 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/motor_interface.h"
void MOTOR_Init(void);
void MOTOR_SetSpeed(u8 duty_percent);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/motor_private.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/motor_config.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../mcal/gpio/gpio_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../mcal/gpio/../../services/std_types.h"
#line 31 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../mcal/gpio/gpio_interface.h"
void GPIO_SetPinDirection(u8 Port, u8 Pin, u8 Direction);
void GPIO_SetPinValue(u8 Port, u8 Pin, u8 Value);
u8 GPIO_GetPinValue(u8 Port, u8 Pin);
void GPIO_Init(void);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../mcal/gpio/gpio_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../mcal/pwm/pwm_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../mcal/pwm/../../services/std_types.h"
#line 11 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/motor/../../mcal/pwm/pwm_interface.h"
void PWM_Init(void);
void PWM_SetDutyCycle(u8 percent);
#line 7 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/HAL/MOTOR/MOTOR.c"
void MOTOR_Init(void)
{

 GPIO_SetPinDirection( 2 ,  0 ,  0 );
 GPIO_SetPinDirection( 2 ,  1 ,  0 );
 GPIO_SetPinValue( 2 ,  0 ,  1 );
 GPIO_SetPinValue( 2 ,  1 ,  0 );


 PWM_Init();
}

void MOTOR_SetSpeed(u8 duty_percent)
{
 PWM_SetDutyCycle(duty_percent);
}
