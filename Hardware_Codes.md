# Embedded Systems Lab — LPC1768 Hardware Programs

**Platform:** NXP LPC1768 (ARM Cortex-M3) | **IDE:** Keil µVision4 | **Header:** `<LPC17xx.h>`

> [!IMPORTANT]
> **Common Setup for every project:** Target Device = `LPC1768`, In *Options for Target > Output* check **Create HEX File**, and include header `<LPC17xx.h>`.

## Table of Contents

- [Program 1: LED Blink (Port 2)](#program-1-led-blink-port-2) ([Source Code](hardware/led/led.c))
- [Program 2: Seven-Segment Display (0-F Counter)](#program-2-seven-segment-display-0-f-counter) ([Source Code](hardware/7segment/7segment.c))
- [Program 3: Stepper Motor Rotation (Clockwise / Anticlockwise)](#program-3-stepper-motor-rotation-clockwise-anticlockwise) ([Source Code](hardware/stepper/stepper.c))
- [Program 4: Buzzer Tone Generation](#program-4-buzzer-tone-generation) ([Source Code](hardware/buzzer/buzzer.c))
- [Program 5: 4x4 Matrix Keypad Interfaced with 16x2 LCD](#program-5-4x4-matrix-keypad-interfaced-with-16x2-lcd) ([Source Code](hardware/keypad/keypad.c))

---

## Program 1: LED Blink (Port 2)

**Aim / Problem Statement:**
Write an embedded C program for LPC1768 to blink LEDs connected to Port 2
(P2.0-P2.x) with a delay of about 100 ms ON / 100 ms OFF.

> [!NOTE]
> **Project Setup:** Folder: led (project led1). No system_LPC17xx.c in this project - the code defines its own
empty SystemInit().

📁 **Source File:** [`hardware/led/led.c`](hardware/led/led.c)

```c
#include <lpc17xx.h>
void delay_ms(unsigned int ms)
{
    unsigned int i, j;
    for (i = 0; i < ms; i++)
    {
        for (j = 0; j < 20000; j++);
    }
}
int main()
{
    SystemInit();
    LPC_PINCON->PINSEL4 = 0x00000000;
    LPC_GPIO2->FIODIR = 0xFFFFFFFF;
    while (1)
    {
        LPC_GPIO2->FIOSET = 0xFFFFFFFF;
        delay_ms(100);
        LPC_GPIO2->FIOCLR = 0xFFFFFFFF;
        delay_ms(100);
    }
}
void SystemInit(void)
{
}
```

---

## Program 2: Seven-Segment Display (0-F Counter)

**Aim / Problem Statement:**
Write a program to display hexadecimal digits 0 to F on a seven-segment
display (data on P0.4-P0.11, display enables P0.19/P0.20) with a delay between digits.

> [!NOTE]
> **Project Setup:** Project has only startup_LPC17xx.s + this file. SystemInit() is defined inside the code.

📁 **Source File:** [`hardware/7segment/7segment.c`](hardware/7segment/7segment.c)

```c
#include <LPC17xx.h>
unsigned int delay, count=0, Switchcount=0,j;
unsigned int Disp[16]={0x000003f0, 0x00000060, 0x000005b0, 0x000004f0, 0x00000660,
                       0x000006d0, 0x000007d0, 0x00000070, 0x000007f0, 0x000006f0, 
                       0x00000770, 0x000007c0, 0x00000390, 0x000005e0, 0x00000790, 
                       0x00000710 };
#define ALLDISP 0x00180000
#define DATAPORT 0x00000ff0
// Add this function definition to satisfy the startup script
void SystemInit(void) 
{
    // Leave blank if you don't need custom clock/PLL configuration
}
int main (void) 
{
    LPC_PINCON->PINSEL0 = 0x00000000;
    LPC_PINCON->PINSEL1 = 0x00000000;
    LPC_GPIO0->FIODIR = 0x00180ff0;
    
    while(1) 
    {
        LPC_GPIO0->FIOSET |= ALLDISP;
        LPC_GPIO0->FIOCLR = 0x00000ff0;
        LPC_GPIO0->FIOSET = Disp[Switchcount];
        
        for(j=0;j<3;j++)
            for(delay=0;delay<30000;delay++);
            
        Switchcount++;
        if(Switchcount == 0x10) 
        {
            Switchcount = 0;
            LPC_GPIO0->FIOCLR = 0x00180ff0;
        }
    }
}
```

---

## Program 3: Stepper Motor Rotation (Clockwise / Anticlockwise)

**Aim / Problem Statement:**
Write a program to rotate a stepper motor (P2.0-P2.3) clockwise and then
anticlockwise.

> [!NOTE]
> **Project Setup:** Project = startup + stepper.c + system_LPC17xx.c. Do NOT add your own SystemInit - it
comes from system_LPC17xx.c.

📁 **Source File:** [`hardware/stepper/stepper.c`](hardware/stepper/stepper.c)

```c
#include <lpc17xx.h>
// Global Variables
unsigned long int var1, var2;
unsigned int i = 0, j = 0, k = 0;
// Function Declarations
void clock_wise(void);
void anti_clock_wise(void);
int main(void) {
    SystemInit(); // Keeps LPC1768 clock system happy
    
    // Configure Port 2 pins (P2.0 to P2.3) as GPIO
    LPC_PINCON->PINSEL4 = 0x00000000;  // //P2.0 to P2.3 GPIO
    
    // Set P2.0 to P2.3 as outputs
    LPC_GPIO2->FIODIR = 0x0000000F;    // //P2.0 to P2.3 output
    
    while(1) {
        // 50 times in Clock wise Rotation
        for (j = 0; j < 500; j++) {
            clock_wise();
        }
        
        // Delay to show anti_clock Rotation
        for (k = 0; k < 50000; k++); 
        
        // 50 times in Anti Clock wise Rotation
        for (j = 0; j < 50; j++) {
            anti_clock_wise();
        }
        
        // Delay to show clock Rotation
        for (k = 0; k < 50000; k++); 
    }
}
// Function for Clockwise Stepping
void clock_wise(void) {
    var1 = 0x00000001; // For ClockWise (Starts at P2.0)


    for (i = 0; i < 4; i++) {
        LPC_GPIO2->FIOCLR = 0x0000000F; 
        LPC_GPIO2->FIOSET = var1;       
        var1 = var1 << 1;               // For Clockwise (Shifts right to P2.1, P2.2, P2.3)
        
        // for step speed variation
        for (k = 0; k < 15000; k++);    
    }
}
// Function for Anticlockwise Stepping
void anti_clock_wise(void) {
    var1 = 0x00000008; // For Anticlockwise (Starts at P2.3)
    
    for (i = 0; i < 4; i++) {
        LPC_GPIO2->FIOCLR = 0x0000000F; 
        LPC_GPIO2->FIOSET = var1;       
        var1 = var1 >> 1;               // For Anticlockwise (Shifts left to P2.2, P2.1, P2.0)
        
        // for step speed variation
        for (k = 0; k < 15000; k++);    
    }
}
```

---

## Program 4: Buzzer Tone Generation

**Aim / Problem Statement:**
Write a program to sound a buzzer (P0.24) - 5 beeps, 500 ms on / 500 ms off.

> [!NOTE]
> **Project Setup:** Project = startup + buzzer.c + system_LPC17xx.c.

📁 **Source File:** [`hardware/buzzer/buzzer.c`](hardware/buzzer/buzzer.c)

```c
#include <lpc17xx.h> // Header file for NXP LPC1768 definitions
// Define the buzzer pin location. Change this depending on your hardware schematic.
// Example: P0.24 is used here (1 << 24)
#define BUZZER_PIN (1 << 24) 
// Function Declaration
void delay_ms(unsigned int ms);
int main(void) 
{
    unsigned int i;
    // 1. Configure the GPIO pin direction as OUTPUT
    // LPC_GPIO0 corresponds to Port 0. FIODIR is Fast GPIO Direction register.
    LPC_GPIO0->FIODIR |= BUZZER_PIN;
    // 2. Loop to generate 5 distinct beeps
    for(i = 0; i < 5; i++) 
    {
        LPC_GPIO0->FIOSET = BUZZER_PIN;  // Turn Buzzer ON (Set pin HIGH)
        delay_ms(500);                  // Keep ON for 500 milliseconds
        LPC_GPIO0->FIOCLR = BUZZER_PIN;  // Turn Buzzer OFF (Clear pin LOW)
        delay_ms(500);                  // Keep OFF for 500 milliseconds
    }
    // 3. Infinite loop to prevent the program from ending/rebooting
    while(1) 
    {
        // Buzzer stays off
    }
}


/**
 * @brief Simple software delay function
 * @param ms Number of milliseconds to delay
 * @note Calibrated roughly for a 100MHz CPU clock configuration.
 */
void delay_ms(unsigned int ms) 
{
    unsigned int x, y;
    for(x = 0; x < ms; x++) 
    {
        for(y = 0; y < 20000; y++)
        {
            // Empty loop to consume CPU cycles
            __NOP(); 
        }
    }
}
```

---

## Program 5: 4x4 Matrix Keypad Interfaced with 16x2 LCD

**Aim / Problem Statement:**
Write a program to read a 4x4 matrix keypad and display the pressed key (0-F)
on a 16x2 LCD (4-bit mode).

> [!NOTE]
> **Project Setup:** Project = startup + keypad.c + system_LPC17xx.c.

📁 **Source File:** [`hardware/keypad/keypad.c`](hardware/keypad/keypad.c)

```c
#include <LPC17xx.h>
#define RS_PIN    (1<<4)        
#define EN_PIN    (1<<5)        
#define DATA_MASK 0x000003C0    
void scan(void);
void lcd_init(void);
void lcd_com(void);
void lcd_data(void);
void lcd_puts(unsigned char *ptr);
void delay_lcd(unsigned int r);
unsigned char col, row, var, flag, key;
unsigned long int var1, temp, temp3;
unsigned long int i; 
unsigned char temp1; 
unsigned char SCAN_CODE[16] = {0x1E,0x1D,0x1B,0x17,
                               0x2E,0x2D,0x2B,0x27,
                               0x4E,0x4D,0x4B,0x47,
                               0x8E,0x8D,0x8B,0x87};
unsigned char ASCII_CODE[16] = {'0','1','2','3',
                                '4','5','6','7',
                                '8','9','A','B',
                                'C','D','E','F'};
int main(void)
{
    LPC_PINCON->PINSEL3 = 0x00000000;    
    LPC_PINCON->PINSEL0 = 0x00000000;    
    LPC_PINCON->PINSEL1 = 0x00000000;    
    
    LPC_GPIO0->FIODIR &= ~0x00078000;   
    LPC_GPIO1->FIODIR |= 0x00F00000;    
    LPC_GPIO1->FIOSET = 0x00F00000;     
    
    LPC_GPIO2->FIODIR |= (RS_PIN | EN_PIN | DATA_MASK);
    lcd_init();


    while(1)
    {
        while(1)
        {
            for(row=1; row<5; row++)
            {
                if(row == 1)      var1 = 0x00100000;
                else if(row == 2) var1 = 0x00200000;
                else if(row == 3) var1 = 0x00400000;
                else if(row == 4) var1 = 0x00800000;
            
                temp = var1;
                LPC_GPIO1->FIOSET = 0x00F00000; 
                LPC_GPIO1->FIOCLR = var1;       
                flag = 0;
                scan();
                if(flag == 1) break;
            } 
            if(flag == 1) break;
        } 
        for(i=0; i<16; i++)
        {
            if(key == SCAN_CODE[i])
            {
                key = ASCII_CODE[i];
                break;
            } 
        }
        temp1 = 0x80;
        lcd_com();
        delay_lcd(800);
        
        temp1 = key;
        lcd_data();
        
        while((LPC_GPIO0->FIOPIN & 0x00078000) != 0x00078000);
    }                                                                            
}                                                                           
void scan(void)
{
    volatile unsigned int delay_count; 


    temp3 = LPC_GPIO0->FIOPIN;    
    temp3 &= 0x00078000;
    if(temp3 != 0x00078000)
    {
        for(delay_count=0; delay_count<50000; delay_count++); 
        
        temp3 = LPC_GPIO0->FIOPIN;    
        temp3 &= 0x00078000;
        if(temp3 != 0x00078000)
        {
            flag = 1;
            temp3 >>= 15;        
            temp >>= 16;         
            key = temp3 | temp;  
        }                                                               
    }                                                                   
}                                                                       
void delay_lcd(unsigned int r) {
    volatile unsigned int x; 
    for(x=0; x<r; x++);
}
void lcd_com(void) {
    LPC_GPIO2->FIOCLR = RS_PIN; 
    
    LPC_GPIO2->FIOCLR = DATA_MASK;
    LPC_GPIO2->FIOSET = ((temp1 >> 4) & 0x0F) << 6;
    LPC_GPIO2->FIOSET = EN_PIN; delay_lcd(10); LPC_GPIO2->FIOCLR = EN_PIN;
    
    LPC_GPIO2->FIOCLR = DATA_MASK;
    LPC_GPIO2->FIOSET = (temp1 & 0x0F) << 6;
    LPC_GPIO2->FIOSET = EN_PIN; delay_lcd(10); LPC_GPIO2->FIOCLR = EN_PIN;
    
    delay_lcd(2000);
}
void lcd_data(void) {
    LPC_GPIO2->FIOSET = RS_PIN; 
    
    LPC_GPIO2->FIOCLR = DATA_MASK;
    LPC_GPIO2->FIOSET = ((temp1 >> 4) & 0x0F) << 6;
    LPC_GPIO2->FIOSET = EN_PIN; delay_lcd(10); LPC_GPIO2->FIOCLR = EN_PIN;
    
    LPC_GPIO2->FIOCLR = DATA_MASK;
    LPC_GPIO2->FIOSET = (temp1 & 0x0F) << 6;
    LPC_GPIO2->FIOSET = EN_PIN; delay_lcd(10); LPC_GPIO2->FIOCLR = EN_PIN;
    
    delay_lcd(2000);
}


void lcd_init(void) {
    delay_lcd(15000);
    temp1 = 0x02; lcd_com(); 
    temp1 = 0x28; lcd_com(); 
    temp1 = 0x0C; lcd_com(); 
    temp1 = 0x06; lcd_com(); 
    temp1 = 0x01; lcd_com(); 
}
void lcd_puts(unsigned char *ptr) {
    while(*ptr) {
        temp1 = *ptr++;
        lcd_data();
    }
}
```

---
