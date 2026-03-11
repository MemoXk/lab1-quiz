#line 1 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/EXT_INT/EXT_INT.c"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/ext_int_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/../../services/std_types.h"




typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;


typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;


typedef float f32;
typedef double f64;
typedef long double f128;
#line 10 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/ext_int_interface.h"
void EXT_INT0_Init(void);
void EXT_INT0_Enable(void);
void EXT_INT0_Disable(void);
void EXT_INT0_SetEdge(u8 edge_type);
void EXT_INT0_SetCallback(void (*ptr)(void));
void EXT_INT0_IRQHandler(void);
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/ext_int_private.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/../../services/std_types.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/../../services/bit_math.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/../gpio/gpio_interface.h"
#line 1 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/../gpio/../../services/std_types.h"
#line 31 "c:/users/memki/onedrive/desktop/study/embedded/es_course_labs/mcal/ext_int/../gpio/gpio_interface.h"
void GPIO_SetPinDirection(u8 Port, u8 Pin, u8 Direction);
void GPIO_SetPinValue(u8 Port, u8 Pin, u8 Value);
u8 GPIO_GetPinValue(u8 Port, u8 Pin);
void GPIO_Init(void);
#line 6 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/EXT_INT/EXT_INT.c"
static void (*EXT_INT0_Callback)(void) =  ((void*)0) ;

void EXT_INT0_Init(void)
{

 GPIO_SetPinDirection( 1 ,  0 ,  1 );


  ( ( (*((volatile u8*)0x81)) ) &= ~(1U << ( 6 )) ) ;


  ( ( (*((volatile u8*)0x0B)) ) &= ~(1U << ( 1 )) ) ;


  ( ( (*((volatile u8*)0x0B)) ) |= (1U << ( 4 )) ) ;
  ( ( (*((volatile u8*)0x0B)) ) |= (1U << ( 7 )) ) ;
}

void EXT_INT0_Enable(void)
{
  ( ( (*((volatile u8*)0x0B)) ) |= (1U << ( 4 )) ) ;
  ( ( (*((volatile u8*)0x0B)) ) |= (1U << ( 7 )) ) ;
}

void EXT_INT0_Disable(void)
{
  ( ( (*((volatile u8*)0x0B)) ) &= ~(1U << ( 4 )) ) ;
}

void EXT_INT0_SetEdge(u8 edge_type)
{
 if (edge_type ==  1 )
  ( ( (*((volatile u8*)0x81)) ) |= (1U << ( 6 )) ) ;
 else
  ( ( (*((volatile u8*)0x81)) ) &= ~(1U << ( 6 )) ) ;
}

void EXT_INT0_SetCallback(void (*ptr)(void))
{
 EXT_INT0_Callback = ptr;
}
#line 50 "C:/Users/memki/OneDrive/Desktop/Study/embedded/ES_Course_Labs/MCAL/EXT_INT/EXT_INT.c"
void EXT_INT0_IRQHandler(void)
{
 if (! ( (( (*((volatile u8*)0x0B)) ) >> ( 1 )) & 1U ) )
 return;

 if (EXT_INT0_Callback !=  ((void*)0) )
 EXT_INT0_Callback();

  ( ( (*((volatile u8*)0x0B)) ) &= ~(1U << ( 1 )) ) ;
}
