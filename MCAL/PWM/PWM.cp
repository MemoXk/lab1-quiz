#line 1 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/PWM/PWM.c"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/pwm_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/../../services/std_types.h"




typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;


typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;


typedef float f32;
typedef double f64;
typedef long double f128;
#line 11 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/pwm_interface.h"
void PWM_Init(void);
void PWM_SetDutyCycle(u8 percent);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/pwm_private.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/../../services/std_types.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/pwm_config.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/pwm_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/pwm/../../services/bit_math.h"
#line 6 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/PWM/PWM.c"
void PWM_Init(void)
{

  (*((volatile u8*)0x92))  =  99u ;


  (*((volatile u8*)0x15))  =  25u ;
  (*((volatile u8*)0x17))  = ( (*((volatile u8*)0x17))  & 0xCFu);


  ( ( (*((volatile u8*)0x87)) ) &= ~(1U << ( 2 )) ) ;


  (*((volatile u8*)0x12))  = (1u <<  2 ) | ( 0x01u  & 0x03u);


  (*((volatile u8*)0x17))  = ( (*((volatile u8*)0x17))  & 0xF0u) |  0x0Cu ;
}

void PWM_SetDutyCycle(u8 percent)
{
#line 31 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/PWM/PWM.c"
  (*((volatile u8*)0x15))  = percent;
  (*((volatile u8*)0x17))  = ( (*((volatile u8*)0x17))  & 0xCFu) |  0x0Cu ;
}
