#line 1 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/TIMER0/TIMER0.c"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/timer0_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/../../services/std_types.h"




typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;


typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;


typedef float f32;
typedef double f64;
typedef long double f128;
#line 16 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/timer0_interface.h"
void TIMER0_Init(void);
void TIMER0_EnableInterrupt(void);
void TIMER0_Reset(void);
void TIMER0_SetCallback(void (*ptr)(void));
void TIMER0_IRQHandler(void);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/timer0_private.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/../../services/std_types.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/timer0_config.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/timer0_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/timer0/../../services/bit_math.h"
#line 6 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/TIMER0/TIMER0.c"
static void (*TIMER0_Callback)(void) =  ((void*)0) ;
static u8 ovf_count = 0;

void TIMER0_Init(void)
{

  ( ( (*((volatile u8*)0x81)) ) &= ~(1U << ( 5 )) ) ;


  ( ( (*((volatile u8*)0x81)) ) &= ~(1U << ( 3 )) ) ;


  (*((volatile u8*)0x81))  = ( (*((volatile u8*)0x81))  & 0xF8u) | ( 0x07u  & 0x07u);


  (*((volatile u8*)0x01))  = 0;


  ( ( (*((volatile u8*)0x0B)) ) &= ~(1U << ( 2 )) ) ;
}

void TIMER0_EnableInterrupt(void)
{
  ( ( (*((volatile u8*)0x0B)) ) &= ~(1U << ( 2 )) ) ;
  ( ( (*((volatile u8*)0x0B)) ) |= (1U << ( 5 )) ) ;
  ( ( (*((volatile u8*)0x0B)) ) |= (1U << ( 7 )) ) ;
}

void TIMER0_Reset(void)
{
 ovf_count = 0;
  (*((volatile u8*)0x01))  = 0;
  ( ( (*((volatile u8*)0x0B)) ) &= ~(1U << ( 2 )) ) ;
}

void TIMER0_SetCallback(void (*ptr)(void))
{
 TIMER0_Callback = ptr;
}
#line 51 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/TIMER0/TIMER0.c"
void TIMER0_IRQHandler(void)
{
 if (! ( (( (*((volatile u8*)0x0B)) ) >> ( 2 )) & 1U ) )
 return;

 ovf_count++;

 if (ovf_count <  76u )
 {
  (*((volatile u8*)0x01))  = 0;
 }
 else if (ovf_count ==  76u )
 {
  (*((volatile u8*)0x01))  =  181u ;
 }
 else
 {
 ovf_count = 0;
  (*((volatile u8*)0x01))  = 0;
 if (TIMER0_Callback !=  ((void*)0) )
 TIMER0_Callback();
 }

  ( ( (*((volatile u8*)0x0B)) ) &= ~(1U << ( 2 )) ) ;
}
