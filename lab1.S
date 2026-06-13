.syntax unified
.cpu cortex-m4
.thumb

.global lab1

.equ A, 10
.equ B, 5
.equ C, 3

lab1:

    movs r0, #A
    movs r1, #B
    movs r2, #C

    subs r3, r0, r1

    cmp r3, #0
    blt negative

positive:
    adds r0, r0, r1

    movs r4, #0

pos_loop:
    cmp r0, r2
    blt done

    subs r0, r0, r2
    adds r4, r4, #1
    b pos_loop

negative:
    mov r0, r3

    movs r4, #0

neg_loop:
    cmp r0, r2
    blt done

    subs r0, r0, r2
    adds r4, r4, #1
    b neg_loop

done:
    mov r0, r4

    bx lr
