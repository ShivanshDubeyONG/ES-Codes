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
