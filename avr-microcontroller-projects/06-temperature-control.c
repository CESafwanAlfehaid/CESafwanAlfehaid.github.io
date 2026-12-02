#define F_CPU 16000000UL

#include <avr/io.h>
#include <stdio.h>
#include <stdlib.h>
#include <util/delay.h>

#define LCD_RS PC0
#define LCD_RW PC1
#define LCD_E PC2

void LCD_Cmd(uint8_t cmd)
{
       PORTB = cmd;

       PORTC &= ~(1 << LCD_RS);
       PORTC &= ~(1 << LCD_RW);

       PORTC |= (1 << LCD_E);
       _delay_ms(2);
       PORTC &= ~(1 << LCD_E);

       _delay_ms(2);
}

void LCD_Write(uint8_t data)
{
       PORTB = data;

       PORTC |= (1 << LCD_RS);
       PORTC &= ~(1 << LCD_RW);

       PORTC |= (1 << LCD_E);
       _delay_ms(2);
       PORTC &= ~(1 << LCD_E);

       _delay_ms(2);
}

void LCD_Init(void)
{
       _delay_ms(50);

       LCD_Cmd(0x38);
       LCD_Cmd(0x0C);
       LCD_Cmd(0x06);
       LCD_Cmd(0x01);

       _delay_ms(5);
}

void LCD_String(char *str)
{
       while (*str)
       {
              LCD_Write(*str++);
       }
}

void LCD_SetCursor(uint8_t row, uint8_t col)
{
       uint8_t address;

       if (row == 0)
       address = 0x80 + col;
       else
       address = 0xC0 + col;

      LCD_Cmd(address);
}

void ADC_Init(void)
{
      ADMUX = (1 << REFS0) | 0x03;

      ADCSRA = (1 << ADEN) |
      (1 << ADPS2) |
      (1 << ADPS1) |
      (1 << ADPS0);
}

uint16_t ADC_Read(void)
{
       ADCSRA |= (1 << ADSC);

      while (ADCSRA & (1 << ADSC));

      return ADC;
}

float Read_Temperature(void)
{
        uint16_t adc_value;
        float voltage;
        float temperature;

      adc_value = ADC_Read();

      voltage = adc_value * (5000.0 / 1023.0);

      temperature = voltage / 10.0;

      return temperature;
}

int main(void)
{
       DDRB = 0xFF;
       DDRC = 0xFF;

      DDRD &= ~((1 << PD2) | (1 << PD3));

      PORTD |= (1 << PD2) | (1 << PD3);

DDRD |= (1 << PD6) | (1 << PD7);

PORTD &= ~((1 << PD6) | (1 << PD7));

LCD_Init();
ADC_Init();

float temperature;
float setpoint = 20.0;

uint8_t fan = 0;
uint8_t heater = 0;

char line[17];
char tempStr[8];
char setStr[8];

while (1)
{
       temperature = Read_Temperature();

       if (!(PIND & (1 << PD2)))
       {
               setpoint++;

               if (setpoint > 40)
               setpoint = 40;

               _delay_ms(250);
       }

       if (!(PIND & (1 << PD3)))
       {
               setpoint--;

               if (setpoint < 10)
               setpoint = 10;

               _delay_ms(250);
       }

       if (temperature > (setpoint + 2))
       {
               fan = 1;
               heater = 0;

        }
        else if (temperature < (setpoint - 2))
        {
                 heater = 1;
                 fan = 0;
        }

        if (fan)
        PORTD |= (1 << PD6);
        else
        PORTD &= ~(1 << PD6);

        if (heater)
        PORTD |= (1 << PD7);
        else
        PORTD &= ~(1 << PD7);

        dtostrf(temperature, 4, 1, tempStr);
        dtostrf(setpoint, 4, 1, setStr);

        LCD_Cmd(0x01);

        LCD_SetCursor(0, 0);
        sprintf(line, "T:%sC S:%s", tempStr, setStr);
        LCD_String(line);

        LCD_SetCursor(1, 0);
        sprintf(line, "Fan:%s Heat:%s",
        fan ? "ON " : "OFF",
        heater ? "ON" : "OFF");

        LCD_String(line);

        _delay_ms(300);
    }
}
