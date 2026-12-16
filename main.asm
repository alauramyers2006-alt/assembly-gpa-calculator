

INCLUDE Irvine32.inc

.data
    grades DWORD 85, 92, 76, 65, 88

    totalPassed DWORD 0
    totalFailed DWORD 0
    totalPoints DWORD 0
    semesterGPA DWORD 0

    msgPassed BYTE "Courses Passed: ", 0
    msgFailed BYTE "Courses Failed: ", 0
    msgGPA BYTE "Semester GPA: ", 0

.code
main PROC

    mov ecx, 5
    mov esi, OFFSET grades

ProcessGrades:

    mov eax, [esi]

    cmp eax, 70
    jl Failed

    inc totalPassed

    cmp eax, 90
    jge GPA4

    cmp eax, 80
    jge GPA3

    add totalPoints, 2
    jmp NextGrade

GPA4:
    add totalPoints, 4
    jmp NextGrade

GPA3:
    add totalPoints, 3
    jmp NextGrade

Failed:
    inc totalFailed

NextGrade:
    add esi, TYPE grades
    loop ProcessGrades

    ; Calculate GPA
    mov eax, totalPoints
    imul eax, 100
    mov ebx, 5
    mov edx, 0
    div ebx

    mov semesterGPA, eax

    ; Display passed
    mov edx, OFFSET msgPassed
    call WriteString
    mov eax, totalPassed
    call WriteDec
    call Crlf

    ; Display failed
    mov edx, OFFSET msgFailed
    call WriteString
    mov eax, totalFailed
    call WriteDec
    call Crlf

    ; Display GPA
    mov edx, OFFSET msgGPA
    call WriteString

    mov eax, semesterGPA
    mov ebx, 100
    mov edx, 0
    div ebx

    call WriteDec

    mov eax, edx
    cmp eax, 10
    jae ShowDecimal

    mov al, '0'
    call WriteChar

ShowDecimal:
    mov eax, edx
    call WriteDec
    call Crlf

    exit

main ENDP
END main


