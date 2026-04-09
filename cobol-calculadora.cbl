      ******************************************************************
      * Author:
      * Date:
      * Purpose:
      * Tectonics: cobc
      ******************************************************************
       *>----------------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CALCULADORA.
       AUTHOR. JP.
       DATE-WRITTEN 20260409.
       *>----------------------------------------------------------------------
       ENVIRONMENT DIVISION.
           CONFIGURATION SECTION.
               SPECIAL-NAMES.
                   DECIMAL-POINT IS COMMA.
       *>----------------------------------------------------------------------
       DATA DIVISION.
       FILE SECTION.

       WORKING-STORAGE SECTION.
       01 TABELA.
           05 A PIC S9(9)V9(2) VALUE ZEROS.
           05 B PIC S9(9)V9(2) VALUE ZEROS.
           05 RESULTADO PIC S9(9)V9(2) VALUE ZEROS.
           05 SAIR PIC X(1) VALUE SPACES.
           05 SIMBOLO PIC X(1) VALUE SPACES.
       *>----------------------------------------------------------------------
       PROCEDURE DIVISION.
       INSERIRA.
           DISPLAY "Insira um numero: "
           ACCEPT A.
           DISPLAY " ".
           GO TO TIPOCONTA.
       *>----------------------------------------------------------------------
       TIPOCONTA.
           DISPLAY "Insira + para adicao"
           DISPLAY "Insira - para subtracao"
           DISPLAY "Insira / para divisao"
           DISPLAY "Insira * para multiplicacao".
           ACCEPT SIMBOLO.
           DISPLAY " ".
           GO TO INSERIRB.
       *>----------------------------------------------------------------------
       INSERIRB.
           DISPLAY "Insira outro numero: "
           ACCEPT B.
           DISPLAY " ".
           GO TO CONTA.
       *>----------------------------------------------------------------------
       CONTA.
           IF SIMBOLO = "*"
               COMPUTE RESULTADO = A * B
               DISPLAY "Resulta e" RESULTADO
           ELSE
               IF SIMBOLO = "+"
                   COMPUTE RESULTADO = A + B
                   DISPLAY "Resulta e" RESULTADO
               ELSE
                   IF SIMBOLO = "-"
                       COMPUTE RESULTADO = A - B
                       DISPLAY "Resulta e" RESULTADO
                   ELSE
                       IF SIMBOLO = "/"
                           COMPUTE RESULTADO = A / B
                           DISPLAY "Resulta e" RESULTADO
                       ELSE
                           DISPLAY "Tipo de conta nao existente."
                       END-IF
                  END-IF
             END-IF
           END-IF.
       *>----------------------------------------------------------------------
       LOOP.
           DISPLAY "Deseja fazer outra conta?(s ou n)".
           ACCEPT SIMBOLO.
           IF SIMBOLO = "s" OR SIMBOLO = "S"
               GO TO INSERIRA
           ELSE
               IF SIMBOLO = "n" OR SIMBOLO = "N"
                   STOP RUN
                   ELSE
                      DISPLAY "Caracter nao reconhecido"
                      GO TO LOOP
               END-IF
           END-IF.

       END PROGRAM CALCULADORA.
       *>----------------------------------------------------------------------
