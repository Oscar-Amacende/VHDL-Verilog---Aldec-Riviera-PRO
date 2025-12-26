LIBRARY IEEE;
     USE IEEE.std_logic_1164.ALL;
 
     ENTITY triestado IS
       PORT(op, entrada: IN std_logic;
            salida: OUT std_logic);
     END triestado;
 
     ARCHITECTURE synth OF triestado IS
     BEGIN
       PROCESS(entrada,op)
       BEGIN
         IF op='1' THEN 
           salida <= entrada;
         ELSE 
           salida <= 'Z';
         END IF;
       END PROCESS;
     END ARCHITECTURE synth;
