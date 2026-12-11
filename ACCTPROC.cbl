       IDENTIFICATION DIVISION.
       PROGRAM-ID. ACCTPROC.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CUSTOMER-FOUND PIC X VALUE "N".
       LINKAGE SECTION.
       01 LK-CUSTOMER-ID        PIC X(5).
       01 LK-CUSTOMER-NAME      PIC X(30).
       01 LK-CUSTOMER-STATUS    PIC X.
       01 LK-TRANSACTION-TYPE   PIC X.
       01 LK-TRANSACTION-AMOUNT PIC 9(7)V99.
       01 LK-ACCOUNT-BALANCE    PIC 9(7)V99.
       01 LK-RESULT-CODE        PIC X.
       PROCEDURE DIVISION USING
           LK-CUSTOMER-ID
           LK-CUSTOMER-NAME
           LK-CUSTOMER-STATUS
           LK-TRANSACTION-TYPE
           LK-TRANSACTION-AMOUNT
           LK-ACCOUNT-BALANCE
           LK-RESULT-CODE.
       PROCESS-ACCOUNT.
           MOVE SPACE TO LK-RESULT-CODE
           MOVE "N" TO WS-CUSTOMER-FOUND
           CALL "CUSTINFO" USING
               LK-CUSTOMER-ID
               LK-CUSTOMER-NAME
               LK-CUSTOMER-STATUS
           IF LK-CUSTOMER-STATUS = "A"
               MOVE "Y" TO WS-CUSTOMER-FOUND
           END-IF
           IF WS-CUSTOMER-FOUND NOT = "Y"
               MOVE "C" TO LK-RESULT-CODE
           ELSE
               EVALUATE LK-TRANSACTION-TYPE
                   WHEN "D"
                       ADD LK-TRANSACTION-AMOUNT
                           TO LK-ACCOUNT-BALANCE
                       MOVE "S" TO LK-RESULT-CODE
                   WHEN "W"
                       IF LK-TRANSACTION-AMOUNT
                           <= LK-ACCOUNT-BALANCE
                           SUBTRACT LK-TRANSACTION-AMOUNT
                               FROM LK-ACCOUNT-BALANCE
                           MOVE "S" TO LK-RESULT-CODE
                       ELSE
                           MOVE "F" TO LK-RESULT-CODE
                       END-IF
                   WHEN OTHER
                       MOVE "I" TO LK-RESULT-CODE
               END-EVALUATE
           END-IF
           GOBACK.
