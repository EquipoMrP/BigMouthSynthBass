// #################################################################################################
// # << NEORV32 - Blinking LED Demo Program >>                                                     #
// # ********************************************************************************************* #
// # BSD 3-Clause License                                                                          #
// #                                                                                               #
// # Copyright (c) 2021, Stephan Nolting. All rights reserved.                                     #
// #                                                                                               #
// # Redistribution and use in source and binary forms, with or without modification, are          #
// # permitted provided that the following conditions are met:                                     #
// #                                                                                               #
// # 1. Redistributions of source code must retain the above copyright notice, this list of        #
// #    conditions and the following disclaimer.                                                   #
// #                                                                                               #
// # 2. Redistributions in binary form must reproduce the above copyright notice, this list of     #
// #    conditions and the following disclaimer in the documentation and/or other materials        #
// #    provided with the distribution.                                                            #
// #                                                                                               #
// # 3. Neither the name of the copyright holder nor the names of its contributors may be used to  #
// #    endorse or promote products derived from this software without specific prior written      #
// #    permission.                                                                                #
// #                                                                                               #
// # THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS   #
// # OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF               #
// # MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE    #
// # COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,     #
// # EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE #
// # GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED    #
// # AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING     #
// # NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED  #
// # OF THE POSSIBILITY OF SUCH DAMAGE.                                                            #
// # ********************************************************************************************* #
// # The NEORV32 Processor - https://github.com/stnolting/neorv32              (c) Stephan Nolting #
// #################################################################################################


/**********************************************************************//**
 * @file blink_led/main.c
 * @author Stephan Nolting
 * @brief Simple blinking LED demo program using the lowest 8 bits of the GPIO.output port.
 **************************************************************************/

#include <neorv32.h>


/**********************************************************************//**
 * @name User configuration
 **************************************************************************/
/**@{*/
/** UART BAUD rate */
#define BAUD_RATE 19200
/** Use the custom ASM version for blinking the LEDs defined (= uncommented) */
//#define USE_ASM_VERSION
/**@}*/


/**********************************************************************//**
 * C function to demo the keyboard
 **************************************************************************/
void newPeriph_demo(void);
char leerKeypad(void);
char translateKey(int fil, int col);


/**********************************************************************//**
 * Main function; shows an incrementing 8-bit counter on GPIO.output(7:0).
 *
 * @note This program requires the GPIO controller to be synthesized (the UART is optional).
 *
 * @return 0 if execution was successful
 **************************************************************************/
int main() {

  // init UART (primary UART = UART0; if no id number is specified the primary UART is used) at default baud rate, no parity bits, ho hw flow control
  neorv32_uart0_setup(BAUD_RATE, PARITY_NONE, FLOW_CONTROL_NONE);

  // check if GPIO unit is implemented at all
  if (neorv32_gpio_available() == 0) {
    neorv32_uart0_print("Error! No GPIO unit synthesized!\n");
    return 1; // nope, no GPIO unit synthesized
  }

  // capture all exceptions and give debug info via UART
  // this is not required, but keeps us safe
  neorv32_rte_setup();

  // say hello
  neorv32_uart0_print("New peipherial through wishborne demo program\n");


  newPeriph_demo();

  return 0;
}


/**********************************************************************//**
 * C-version of keypoad demo
 **************************************************************************/

  #define  WB_ADDR_BASE  0x90000000
  #define  ADDR_SIZE  4 //Es el valor WB_ADDR_SIZE/4
  #define  nRegistros 5

void newPeriph_demo(void) {

  neorv32_gpio_port_set(1); // Set to the start de gpio output

  char tecla=0;
  int regSel=0;
  int salida=0;
  char i=0; //Para contadores

  while(1){
    
    tecla = leerKeypad();
    if(tecla!=0){ //Cuando leemos una tecla....
      //Si recibimos entre 0 y 9, almacenamos en el registro seleccionado
      if('0'<=tecla && tecla<='9'){
        neorv32_uart0_printf("Num %c recibido, almacenando en %i...\n",tecla,regSel);
        neorv32_cpu_store_unsigned_word( (WB_ADDR_BASE+(regSel*ADDR_SIZE)) ,(uint8_t)(tecla-'0'));
      }
      //Si recibimos F leemos el registro seleccionado
      if(tecla=='F'){
        neorv32_uart0_printf("Registro %i tiene...",regSel);
        salida = neorv32_cpu_load_unsigned_word( (WB_ADDR_BASE+(regSel*ADDR_SIZE)) ) ;
        neorv32_uart0_printf(" el valor %i almacenado\n",salida);
      }

      //Si recibimos E seleccionamos el siguiente registro (y volvemos atrás)
      if(tecla=='E'){
        regSel++;
        if(regSel>=nRegistros){
          regSel=0;
        }
        neorv32_uart0_printf("-- Ahora se accedera al registro %i --\n",regSel);
        neorv32_gpio_port_set( (1<<(regSel+1))-1 ); // Encendemos los LED
      }

            //Si recibimos D seleccionamos el anterior registro (y volvemos alante)
      if(tecla=='D'){
        regSel--;
        if(regSel<0){
          regSel=nRegistros-1;
        }
        neorv32_uart0_printf("-- Ahora se accedera al registro %i --\n",regSel);
        neorv32_gpio_port_set( (1<<(regSel+1))-1 ); // Encendemos los LED
      }

      // Si se recibe A, dumpeo de registro
      if(tecla=='A'){
        neorv32_uart0_printf("Letra A: REGISTER DUMP -----\n");

        for(i=0; i<nRegistros; i++){
        neorv32_uart0_printf("Registro %i tiene...",i);
        salida = neorv32_cpu_load_unsigned_word( (WB_ADDR_BASE+(i*ADDR_SIZE)) ) ;
        neorv32_uart0_printf(" el valor %i almacenado\n",salida);
        }

        neorv32_uart0_printf("-----------------------------\n",regSel);
      }

        // Si se recibe C, limpieza
      if(tecla=='C'){
        neorv32_uart0_printf("Letra C: -- Todos los registros a 0 --\n");

        for(i=0; i<nRegistros; i++){
          neorv32_cpu_store_unsigned_word( (WB_ADDR_BASE+(i*ADDR_SIZE)) ,(uint8_t)(0));
        }

      }
        // Si se recibe B, +1 en el valor alacenado
      if(tecla=='B'){
        salida = neorv32_cpu_load_unsigned_word( (WB_ADDR_BASE+(regSel*ADDR_SIZE)) ) ;
        neorv32_uart0_printf("Registro %i, con valor %i, +1 ---> ",regSel);
        neorv32_cpu_store_unsigned_word( (WB_ADDR_BASE+(regSel*ADDR_SIZE)) ,(uint8_t)(salida+1));
        neorv32_uart0_printf("%i almacenado\n",salida+1);

      }
    


    }


  }
  

}







///////////////// FUNCIONES AUXILIARES RELACIONADAS CON EL KEYPAFD ////////////////////////7
#define keypadRows 4
#define keypadCols 4

#define startKeyIn 3
#define startKeyOut 5
//Funcion para leer la tecla introducida por teclado
char leerKeypad(){
  int i=0 ,j = 0;
  static char tecla=0;
  static char lastTecla=0;

         neorv32_gpio_pin_set(0+startKeyOut);
         neorv32_gpio_pin_set(1+startKeyOut);
         neorv32_gpio_pin_set(2+startKeyOut);
         neorv32_gpio_pin_set(3+startKeyOut);


    for(i=0; i<keypadCols; i++){
         neorv32_gpio_pin_clr(i+startKeyOut);
         neorv32_cpu_delay_ms(1); // Dar tiempo para que el valor se setee
      for(j=0; j<keypadRows;j++){
        if(neorv32_gpio_pin_get(j+startKeyIn) == 0){

            tecla = translateKey(j,i);
            if(lastTecla!=tecla && tecla!=0){
              lastTecla=tecla;
              //neorv32_uart0_printf("Boton %c presionado\n",tecla);
              return tecla;
            }
          
        }
      }
         neorv32_gpio_pin_set(i+startKeyOut);
    }
    
    if(tecla==0){ //En caso de no detectarse ninguna letra esta iteracion, "soltamos" la tecla
      lastTecla=0;
    }

    tecla=0;//Reiniciamos tecla
    return 0; //Si no se ha tocado ninguna tecla, devolvemos -1
}

char translateKey(int fil, int col){
  int result = fil+col*4; 
  switch (result){
    case 15: return  '1';
    case 14: return  '4';
    case 13: return  '7';
    case 12: return  '0';
    case 11: return  '2';
    case 10: return  '5';
    case 9: return  '8';
    case 8: return  'F';
    case 7: return  '3';
    case 6: return  '6';
    case 5: return '9';
    case 4: return 'E';
    case 3: return 'A';
    case 2: return 'B';
    case 1: return 'C';
    case 0: return 'D';
    default: return '-';
  }
}
