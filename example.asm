00007FF7AF03936C | 0FB646 08                | movzx eax,byte ptr ds:[rsi+8]           | rsi+08:"l\\ldr\\ldrinit.c"
00007FF7AF039370 | A8 01                    | test al,1                               |
00007FF7AF039372 | 75 08                    | jne osu!collector app.7FF7AF03937C      |
00007FF7AF039374 | 41:89C0                  | mov r8d,eax                             |
00007FF7AF039377 | 41:D1E8                  | shr r8d,1                               |
00007FF7AF03937A | EB 04                    | jmp osu!collector app.7FF7AF039380      |
00007FF7AF03937C | 4C:8B46 10               | mov r8,qword ptr ds:[rsi+10]            | rsi+10:"rinit.c"
00007FF7AF039380 | 0FB65C24 70              | movzx ebx,byte ptr ss:[rsp+70]          |
00007FF7AF039385 | F6C3 01                  | test bl,1                               |
00007FF7AF039388 | 75 06                    | jne osu!collector app.7FF7AF039390      |
00007FF7AF03938A | 89D9                     | mov ecx,ebx                             |
00007FF7AF03938C | D1E9                     | shr ecx,1                               |
00007FF7AF03938E | EB 05                    | jmp osu!collector app.7FF7AF039395      |
00007FF7AF039390 | 48:8B4C24 78             | mov rcx,qword ptr ss:[rsp+78]           | rcx:NtQueryInformationThread+14
00007FF7AF039395 | 49:39C8                  | cmp r8,rcx                              | rcx:NtQueryInformationThread+14
00007FF7AF039398 | 0F85 8A000000            | jne osu!collector app.7FF7AF039428      |
00007FF7AF03939E | F6C3 01                  | test bl,1                               |
00007FF7AF0393A1 | 48:8D5424 71             | lea rdx,qword ptr ss:[rsp+71]           |
00007FF7AF0393A6 | 48:8B7A 0F               | mov rdi,qword ptr ds:[rdx+F]            |
00007FF7AF0393AA | 48:0F45D7                | cmovne rdx,rdi                          |
00007FF7AF0393AE | A8 01                    | test al,1                               |
00007FF7AF0393B0 | 74 06                    | je osu!collector app.7FF7AF0393B8       |
00007FF7AF0393B2 | 48:8B4E 18               | mov rcx,qword ptr ds:[rsi+18]           | rcx:NtQueryInformationThread+14, rsi+18:"Getting the shim engine exports failed with status 0x%08lx\n"
00007FF7AF0393B6 | EB 04                    | jmp osu!collector app.7FF7AF0393BC      |
00007FF7AF0393B8 | 48:8D4E 09               | lea rcx,qword ptr ds:[rsi+9]            | rcx:NtQueryInformationThread+14, rsi+09:"\\ldr\\ldrinit.c"
00007FF7AF0393BC | E8 FFC36E04              | call osu!collector app.7FF7B37257C0     |
00007FF7AF0393C1 | 85C0                     | test eax,eax                            |
00007FF7AF0393C3 | 75 63                    | jne osu!collector app.7FF7AF039428      |
00007FF7AF0393C5 | F6C3 01                  | test bl,1                               |
00007FF7AF0393C8 | 74 08                    | je osu!collector app.7FF7AF0393D2       |
00007FF7AF0393CA | 48:89F9                  | mov rcx,rdi                             | rcx:NtQueryInformationThread+14
00007FF7AF0393CD | E8 8E3A6904              | call osu!collector app.7FF7B36CCE60     |
00007FF7AF0393D2 | 48:8B8C24 B8010000       | mov rcx,qword ptr ss:[rsp+1B8]          | rcx:NtQueryInformationThread+14
00007FF7AF0393DA | 48:31E1                  | xor rcx,rsp                             | rcx:NtQueryInformationThread+14
00007FF7AF0393DD | 48:3B0D 5C4C3C0B         | cmp rcx,qword ptr ds:[7FF7BA3FE040]     | rcx:NtQueryInformationThread+14
00007FF7AF0393E4 | 74 06                    | je osu!collector app.7FF7AF0393EC       |
00007FF7AF0393E6 | E8 F5556904              | call osu!collector app.7FF7B36CE9E0     |
00007FF7AF0393EB | CC                       | int3                                    |
00007FF7AF0393EC | 48:81C4 C0010000         | add rsp,1C0                             |
00007FF7AF0393F3 | 5B                       | pop rbx                                 | rbx:"LdrpInitializeProcess"
00007FF7AF0393F4 | 5F                       | pop rdi                                 |
00007FF7AF0393F5 | 5E                       | pop rsi                                 | rsi:"minkernel\\ldr\\ldrinit.c"
00007FF7AF0393F6 | C3                       | ret                                     |
00007FF7AF0393F7 | 48:8DB424 88000000       | lea rsi,qword ptr ss:[rsp+88]           |
00007FF7AF0393FF | 48:89F1                  | mov rcx,rsi                             | rcx:NtQueryInformationThread+14, rsi:"minkernel\\ldr\\ldrinit.c"
00007FF7AF039402 | BA 94000000              | mov edx,94                              |
00007FF7AF039407 | E8 94000000              | call osu!collector app.7FF7AF0394A0     |
00007FF7AF03940C | 48:8D8C24 98000000       | lea rcx,qword ptr ss:[rsp+98]           | rcx:NtQueryInformationThread+14
00007FF7AF039414 | 48:8D15 2C119209         | lea rdx,qword ptr ds:[7FF7B895A547]     | 00007FF7B895A547:"Unsupported hashing algorithm in ValidateIntegrityOrDie"
00007FF7AF03941B | E8 70387304              | call osu!collector app.7FF7B376CC90     |
00007FF7AF039420 | 48:89F1                  | mov rcx,rsi                             | rcx:NtQueryInformationThread+14, rsi:"minkernel\\ldr\\ldrinit.c"
00007FF7AF039423 | E8 98E3A906              | call osu!collector app.7FF7B5AD77C0     |
00007FF7AF039428 | 48:83C6 08               | add rsi,8                               | rsi:"minkernel\\ldr\\ldrinit.c"
00007FF7AF03942C | 48:8DBC24 88000000       | lea rdi,qword ptr ss:[rsp+88]           |
00007FF7AF039434 | 48:89F9                  | mov rcx,rdi                             | rcx:NtQueryInformationThread+14
00007FF7AF039437 | BA 90000000              | mov edx,90                              |
00007FF7AF03943C | E8 5F000000              | call osu!collector app.7FF7AF0394A0     |
00007FF7AF039441 | 48:8D8C24 98000000       | lea rcx,qword ptr ss:[rsp+98]           | rcx:NtQueryInformationThread+14
00007FF7AF039449 | 48:8D15 C6109209         | lea rdx,qword ptr ds:[7FF7B895A516]     | 00007FF7B895A516:"Integrity check failed for asar archive ("