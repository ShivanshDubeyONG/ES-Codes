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
