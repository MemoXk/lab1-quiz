#line 1 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/HAL/LED/LED.c"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/led/led_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/led/../../services/std_types.h"




typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;


typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;


typedef float f32;
typedef double f64;
typedef long double f128;
#line 10 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/led/led_interface.h"
void LED_Init(u8 Port, u8 Pin);
void LED_On(u8 Port, u8 Pin);
void LED_Off(u8 Port, u8 Pin);
void LED_Toggle(u8 Port, u8 Pin);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/led/../../mcal/gpio/gpio_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/led/../../mcal/gpio/../../services/std_types.h"
#line 31 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/led/../../mcal/gpio/gpio_interface.h"
void GPIO_SetPinDirection(u8 Port, u8 Pin, u8 Direction);
void GPIO_SetPinValue(u8 Port, u8 Pin, u8 Value);
u8 GPIO_GetPinValue(u8 Port, u8 Pin);
void GPIO_Init(void);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/hal/led/../../mcal/gpio/gpio_private.h"
#line 5 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/HAL/LED/LED.c"
void LED_Init(u8 Port, u8 Pin)
{
 GPIO_SetPinDirection(Port, Pin,  0 );
}

void LED_On(u8 Port, u8 Pin)
{
 GPIO_SetPinValue(Port, Pin,  1 );
}

void LED_Off(u8 Port, u8 Pin)
{
 GPIO_SetPinValue(Port, Pin,  0 );
}
#line 25 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/HAL/LED/LED.c"
void LED_Toggle(u8 Port, u8 Pin)
{
 switch(Port)
 {
 case  0 :  (*((volatile u8*)0x05))  ^= (1u << Pin); break;
 case  1 :  (*((volatile u8*)0x06))  ^= (1u << Pin); break;
 case  2 :  (*((volatile u8*)0x07))  ^= (1u << Pin); break;
 case  3 :  (*((volatile u8*)0x08))  ^= (1u << Pin); break;
 case  4 :  (*((volatile u8*)0x09))  ^= (1u << Pin); break;
 default: break;
 }
}
