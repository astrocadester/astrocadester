; Simple Loop
; Brett via groups.io <bilbrey=mac.com@groups.io> 
; Thursday, April 16, 2020 3:54 PM
; 
; Subject: Re: Write a Bally BASIC Game Competition/Challange
;
; I did ponder a bit of Z-80 machine coding, and yes, it came back like
; it was yesterday. Here is a simple loop... It will loop till DE
; is zero.

   ld de,10
Loop:
    ; Insert Code here
    dec de
    ld a,d
    or e
    jp nz,Loop
