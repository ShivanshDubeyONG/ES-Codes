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
