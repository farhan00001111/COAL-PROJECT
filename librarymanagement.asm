.MODEL SMALL
.STACK 100H
.DATA

M1 DB '============ WELCOME TO FAHADs LIBRARY ============$'
M2 DB 10,13,'FROM WHICH DEPARTMENT YOU WANT BOOK: $'
;DEPARTMENTS
M3 DB 10,13,'1.IT $' 
M4 DB 10,13,'2.COMPUTER SICENCES $ '
M55 DB 10,13,'3.ARTIFICIAL INTELLIGENCE $'
M5 DB 10,13,'4.FINANCE$  '
M6 DB 10,13,'5.ISLAMIC $ '


M8 DB 10,13,10,13,'======== IT DEPARTMENT BOOK OFFERS ========$'
  
;IT                       
M9B DB 10,13,'        -------- BOOKS NAME --------$'
M9 DB 10,13,'1.Information Systems Today $' 
M10 DB 10,13,'2.Information Technology LaW $'
M11 DB 10,13,'3.Scientific Research in Information Systems $'
M12 DB 10,13,'4.Information Technology Security Fundamentals $'
M13 DB 10,13,'5.Ethics for the Information Age $'
M14 DB 10,13,'6.Facility Management Technology $'
M15 DB 10,13,'7.Information Rules $'
M16 DB 10,13,'8.Digital Transformation $'
M17 DB 10,13,'9.The Great Convergence $' 
M17B DB 10,13,'SELECT: $'  

MT DB 10,13,'BOOK HAS BEEN ISSUED $' 
MS DB 10,13,'SORRY-- ENTER VALID $'
M18 DB 10,13, '1.DO YOU WANT MORE BOOKS? $'
M19 DB 10,13,'2.EXIT $' 

M26 DB 10,13,'        CS --  BOOKS OFFERS $'
M20 DB 10,13,'1.Introduction to Computer Science  $'
M21 DB 10,13,'2.The Elements of Computing Systems $'
M22 DB 10,13,'3.The Pragmatic ProgrammeR $'
M23 DB 10,13,'4.Structure and Interpretation of Computer Programs $'
M24 DB 10,13,'5. Modern Operating Systems $'
M25 DB 10,13,'6. Introduction to Algorithms $'
M27 DB 10,13,32,'TOTAL NO. OF BOOKS: $' 

M34 DB 10,13,32,'        AI -- BOOKS OFFERS $'
M28 DB 10,13,'1.Superintelligence. $'
M29 DB 10,13,'2.Artificial Intelligence: A Modern Approach. $'
M30 DB 10,13,'3.Artificial Intelligence Engines $'
M31 DB 10,13,'4.Machine Learning For Absolute Beginners $'
M32 DB 10,13,'5.Make Your Own Neural Network $'
M33 DB 10,13,'6.Artificial Intelligence For Dummies. $'
M35 DB 10,13,'UH CANNOT TAKE MORE THAN 3 BOOKS $'

M40 DB 10,13,'        FINANCE -- BOOKS OFFERS $'   
M41 DB 10,13,'1. Rich Dad Poor Dad  $'
M42 DB 10,13,'2. Money $'
M43 DB 10,13,'3. The Barefoot Investor $'
M44 DB 10,13,'4. The One-Page Financial Plan $'
M45 DB 10,13,'5. The Intelligent Investor $'
M46 DB 10,13,'6. The Little Book That Beats The Market $'

M47 DB 10,13,'        ISLAMIC -- BOOKS OFFERS $'
M48 DB 10,13,' 1. WHY JIHAD $'
M49 DB 10,13,' 2. ISLAM IN SAUDIA ARABIA $'
M50 DB 10,13,' 3. LOST ISLMAIC HISTORY $'
M51 DB 10,13,' 4. A Short History of Islamic Thought $'
M52 DB 10,13,' 5. FIELDS OF BLOOD $'
M53 DB 10,13,' 6. The United States of War $' 
M54 DB 10,13,'TOTAL NUMBER OF BOOKS ISSUED: $' 
V1 DB "0"
    
.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX 
    
    LEA DX,M1
    MOV AH,9
    INT 21H 
     
   MENU:
    MOV CL,V1
     CMP CL,"2"
     JG THREE
     
      
     LEA DX,M2
    MOV AH,9
    INT 21H
   
    LEA DX,M3
    MOV AH,9
    INT 21H
    
    LEA DX,M4
    MOV AH,9
    INT 21H
    
    LEA DX,M55
    MOV AH,9
    INT 21H
                        
    LEA DX,M5
    MOV AH,9
    INT 21H
    
    LEA DX,M6
    MOV AH,9
    INT 21H
    
; LEA DX,M7
;    MOV AH,9
;    INT 21H

    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H
    
    LEA DX,M17B
    MOV AH,9
    INT 21H
    
  
    
     MOV AH,1
    INT 21H
    MOV BL,AL 
    
    
    CMP BL,"1"
    JE IT
    
    CMP BL,"2"
    JE COMP   
         
    CMP BL,"3"
    JE ART 
    
    
    CMP BL,"4"
    JE FINANCE    
     
     
    CMP BL,"5"
    JE ISLAMIC
    
;    CMP BL,"6"
;    JE
    
    JMP EXIT
    
    
    
     IT:
    
    
    LEA DX,M8    ;IT STARTS
    MOV AH,9
    INT 21H
    
    LEA DX,M9B    ;item 1
    MOV AH,9
    INT 21H
   
    LEA DX,M9    ;item 1
    MOV AH,9
    INT 21H 
    
    
    LEA DX,M10  ;item 2
    MOV AH,9
    INT 21H
    
    LEA DX,M11
    MOV AH,9          ;3nd
    INT 21H 
    
    LEA DX,M12
    MOV AH,9           ;4rd
    INT 21H
    
    
    LEA DX,M13         ;5th
    MOV AH,9
    INT 21H
    
    
    LEA DX,M14     ;6th
    MOV AH,9
    INT 21H
            
    
    LEA DX,M15
    MOV AH,9           ;7th
    INT 21H
            
            
    LEA DX,M16        ;8th
    MOV AH,9
    INT 21H 
    
    LEA DX,M17         ;9th
    MOV AH,9
    INT 21H 
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H
    
    LEA DX,M17B         
    MOV AH,9
    INT 21H    
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,"0"
    JG ONE 
    JL TWO
    
    ONE:
    INC V1
    
     MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H
    
     LEA DX,M54         
    MOV AH,9
    INT 21H 
    
    MOV AH,2
    MOV DL,V1
    INT 21H
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H
    
    LEA DX,MT         
    MOV AH,9
    INT 21H 
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H 
    
    LEA DX,M18         
    MOV AH,9
    INT 21H 
    
    LEA DX,M19
    MOV AH,9
    INT 21H   
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H
    
    LEA DX,M17B         
    MOV AH,9
    INT 21H
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,"1"
    JE MENU 
    JNE EXIT
    
     
    
    TWO:
    LEA DX,MS         
    MOV AH,9
    INT 21H
    
    JMP EXIT
    
                   ;COMPUTER SCIENCES
      
    COMP:    
    LEA DX,M26         
    MOV AH,9
    INT 21H
     
    LEA DX,M20         
    MOV AH,9
    INT 21H 
    
    LEA DX,M21         
    MOV AH,9
    INT 21H
    
    LEA DX,M22         
    MOV AH,9
    INT 21H
    
    LEA DX,M23         
    MOV AH,9
    INT 21H
    
    LEA DX,M24         
    MOV AH,9
    INT 21H
    
    LEA DX,M25         
    MOV AH,9
    INT 21H
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H
    
    LEA DX,M17B         
    MOV AH,9
    INT 21H
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,"0"
    JG ONE
    JL TWO
         ;ARTIFICIAL INTEELIGENCE
    
    ART:
    
    LEA DX,M34         
    MOV AH,9
    INT 21H 
    
    LEA DX,M28         
    MOV AH,9
    INT 21H
    
    LEA DX,M29         
    MOV AH,9
    INT 21H
    
    LEA DX,M30        
    MOV AH,9
    INT 21H
    
    LEA DX,M31        
    MOV AH,9
    INT 21H
    
    LEA DX,M32        
    MOV AH,9
    INT 21H 
    
    LEA DX,M33        
    MOV AH,9
    INT 21H
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H  
    
     LEA DX,M17B         
    MOV AH,9
    INT 21H
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,"0"
    JG ONE
    JL TWO   
              ;FINANCE
     FINANCE:
        LEA DX,M40         
    MOV AH,9
    INT 21H 
    
    LEA DX,M41         
    MOV AH,9
    INT 21H
    
    LEA DX,M42         
    MOV AH,9
    INT 21H
    
    LEA DX,M43        
    MOV AH,9
    INT 21H
    
    LEA DX,M44        
    MOV AH,9
    INT 21H
    
    LEA DX,M45        
    MOV AH,9
    INT 21H 
    
    LEA DX,M46       
    MOV AH,9
    INT 21H   
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H
    
     LEA DX,M17B         
    MOV AH,9
    INT 21H
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,"0"
    JG ONE
    JL TWO               
                       
                       ;ISLAMIC
    
    ISLAMIC:     
    
    LEA DX,M47         
    MOV AH,9
    INT 21H 
    
    LEA DX,M48         
    MOV AH,9
    INT 21H
    
    LEA DX,M49         
    MOV AH,9
    INT 21H
    
    LEA DX,M50        
    MOV AH,9
    INT 21H
    
    LEA DX,M51       
    MOV AH,9
    INT 21H
    
    LEA DX,M52       
    MOV AH,9
    INT 21H 
    
    LEA DX,M53       
    MOV AH,9
    INT 21H 
    
    MOV AH,2
    MOV DL,10
    INT 21H
    
    MOV AH,2
    MOV DL,13
    INT 21H 
    
     LEA DX,M17B         
    MOV AH,9
    INT 21H
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,"0"
    JG ONE
    JL TWO
    
                               ;MORE THAN 3 BOOKS
                              
    THREE:      
    
    LEA DX,M35        
    MOV AH,9
    INT 21H 
    JMP EXIT1
    
    

  EXIT:
  
  LEA DX,M27        
    MOV AH,9
    INT 21H
  
  MOV AH,2
  MOV DL,V1
  INT  21H 
  
  EXIT1:
    
    MOV AH,4CH
    INT 21H
    MAIN ENDP
END MAIN