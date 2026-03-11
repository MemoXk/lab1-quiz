#line 1 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/APP/main.c"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../hal/led/led_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../hal/led/../../services/std_types.h"




typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;


typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;


typedef float f32;
typedef double f64;
typedef long double f128;
#line 10 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../hal/led/led_interface.h"
void LED_Init(u8 Port, u8 Pin);
void LED_On(u8 Port, u8 Pin);
void LED_Off(u8 Port, u8 Pin);
void LED_Toggle(u8 Port, u8 Pin);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../hal/switch/switch_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../hal/switch/../../services/std_types.h"
#line 8 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../hal/switch/switch_interface.h"
void SWITCH_Init(u8 Port, u8 Pin);
u8 SWITCH_GetState(u8 Port, u8 Pin);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/timer0/timer0_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/timer0/../../services/std_types.h"
#line 16 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/timer0/timer0_interface.h"
void TIMER0_Init(void);
void TIMER0_EnableInterrupt(void);
void TIMER0_Reset(void);
void TIMER0_SetCallback(void (*ptr)(void));
void TIMER0_IRQHandler(void);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/ext_int/ext_int_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/ext_int/../../services/std_types.h"
#line 10 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/ext_int/ext_int_interface.h"
void EXT_INT0_Init(void);
void EXT_INT0_Enable(void);
void EXT_INT0_Disable(void);
void EXT_INT0_SetEdge(u8 edge_type);
void EXT_INT0_SetCallback(void (*ptr)(void));
void EXT_INT0_IRQHandler(void);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/gpio/gpio_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/gpio/../../services/std_types.h"
#line 31 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/app/../mcal/gpio/gpio_interface.h"
void GPIO_SetPinDirection(u8 Port, u8 Pin, u8 Direction);
void GPIO_SetPinValue(u8 Port, u8 Pin, u8 Value);
u8 GPIO_GetPinValue(u8 Port, u8 Pin);
void GPIO_Init(void);
#line 37 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/APP/main.c"
static volatile u8 ext_counter = 0;
static volatile u8 led1_active = 1;


static void Timer0Callback(void)
{
 if (led1_active)
 LED_Toggle( 1 ,  1 );
}


static void SW1Callback(void)
{
 LED_Toggle( 0 ,  4 );
 ext_counter++;

 if (ext_counter >= 5)
 {
 led1_active = 0;
  LED_Off( 0 , 4 ) ;
 }
}


void interrupt()
{
 TIMER0_IRQHandler();
 EXT_INT0_IRQHandler();
}

void main()
{

 LED_Init( 1 ,  1 );
 LED_Init( 0 ,  4 );
 SWITCH_Init( 1 ,  4 );


 TIMER0_Init();
 TIMER0_SetCallback(Timer0Callback);
 TIMER0_EnableInterrupt();


 EXT_INT0_Init();
 EXT_INT0_SetCallback(SW1Callback);

 while (1)
 {

 if (SWITCH_GetState( 1 ,  4 ) ==  0 )
 {
 TIMER0_Reset();
 }
 }
}
