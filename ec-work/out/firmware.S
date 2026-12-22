.text: base 4096
lim fp 61440
lim g30 61440
lim g29 1024
lim g28 1
lim g27 0
lim g26 2147483648
lim g25 18812
jal ecFn9
ecDone:
jmp 0
ecFn0:
lim l4 4
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 65536
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
mov l2 g30
lby l0 l2
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
ecL0:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecFn1:
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
ecL2:
lim l0 65537
mov l2 l0
lby l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 0
pop l1
sum g29 g29 g28
jeq ecL4 l1 l0
ecL5:
mov l0 g27
jmp ecL6
ecL4:
mov l0 g28
ecL6:
jeq ecL3 l0 g27
jmp ecL2
ecL3:
lim l0 65536
mov l2 l0
lby l0 l2
lim l4 255
and l0 l0 l4
mov g31 l0
jmp ecL1
ecL1:
pop ra
sum g29 g29 g28
ret
ecFn2:
lim l4 4
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
ecL8:
mov l2 g30
lln l0 l2
mov l2 l0
lby l0 l2
jeq ecL9 l0 g27
mov l2 g30
lln l0 l2
mov l3 l0
mov l1 l0
lim l0 1
jal ecUAdd
sln l2 l0
mov l0 l3
mov l2 l0
lby l0 l2
lim l4 255
and l0 l0 l4
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
jal ecFn0
jmp ecL8
ecL9:
ecL7:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecFn3:
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 131072
mov l2 l0
lln l0 l2
mov g31 l0
jmp ecL10
ecL10:
pop ra
sum g29 g29 g28
ret
ecFn4:
lim l4 16
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
lim l2 4
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 256
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL17 l4 g27
and l4 l1 g26
jeq ecL14 l4 g27
jmp ecL15
ecL17:
jgt ecL14 l1 l0
ecL15:
mov l0 g27
jmp ecL16
ecL14:
mov l0 g28
ecL16:
jeq ecL12 l0 g27
lim l0 256
lim l2 12
sum l2 g30 l2
sln l2 l0
jmp ecL13
ecL12:
lim l2 4
sum l2 g30 l2
lln l0 l2
lim l2 12
sum l2 g30 l2
sln l2 l0
ecL13:
lim l0 0
lim l2 8
sum l2 g30 l2
sln l2 l0
ecL18:
lim l2 8
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL23 l4 g27
and l4 l1 g26
jne ecL20 l4 g27
jmp ecL21
ecL23:
jlt ecL20 l1 l0
ecL21:
mov l0 g27
jmp ecL22
ecL20:
mov l0 g28
ecL22:
jeq ecL19 l0 g27
lim l0 4026925056
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
lim l4 1
shl l0 l0 l4
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
lim l4 1
shl l0 l0 l4
jal ecUAdd
mov l2 l0
lwd l0 l2
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
lim l2 8
sum l2 g30 l2
lln l0 l2
mov l3 l0
sum l0 l0 g28
sln l2 l0
mov l0 l3
jmp ecL18
ecL19:
ecL11:
pop ra
sum g29 g29 g28
lim l4 16
sum g30 g30 l4
ret
ecFn5:
lim l4 12
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 131072
mov l2 l0
lln l0 l2
lim l2 4
sum l2 g30 l2
sln l2 l0
lim l2 4
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 8
sum l2 g30 l2
sln l2 l0
ecL25:
lim l0 131072
mov l2 l0
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL30 l4 g27
and l4 l1 g26
jeq ecL27 l4 g27
jmp ecL28
ecL30:
jlt ecL27 l1 l0
ecL28:
mov l0 g27
jmp ecL29
ecL27:
mov l0 g28
ecL29:
jeq ecL26 l0 g27
jmp ecL25
ecL26:
ecL24:
pop ra
sum g29 g29 g28
lim l4 12
sum g30 g30 l4
ret
ecFn6:
lim l4 44
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
lim l2 16
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 12
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 8
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 4
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l2 4
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL37 l4 g27
and l4 l1 g26
jeq ecL34 l4 g27
jmp ecL35
ecL37:
jeq ecL34 l1 l0
jgt ecL34 l1 l0
ecL35:
mov l0 g27
jmp ecL36
ecL34:
mov l0 g28
ecL36:
jne ecL38 l0 g27
lim l2 8
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 240
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL43 l4 g27
and l4 l1 g26
jeq ecL40 l4 g27
jmp ecL41
ecL43:
jeq ecL40 l1 l0
jgt ecL40 l1 l0
ecL41:
mov l0 g27
jmp ecL42
ecL40:
mov l0 g28
ecL42:
jne ecL38 l0 g27
mov l0 g27
jmp ecL39
ecL38:
mov l0 g28
ecL39:
jeq ecL32 l0 g27
lim l0 0
mov g31 l0
jmp ecL31
ecL32:
lim l2 12
sum l2 g30 l2
lwd l0 l2
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l2 16
sum l2 g30 l2
lwd l0 l2
lim l2 32
sum l2 g30 l2
sln l2 l0
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL49 l4 g27
and l4 l1 g26
jne ecL46 l4 g27
jmp ecL47
ecL49:
jgt ecL46 l1 l0
ecL47:
mov l0 g27
jmp ecL48
ecL46:
mov l0 g28
ecL48:
jeq ecL44 l0 g27
lim l0 320
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 28
sum l2 g30 l2
sln l2 l0
ecL44:
lim l2 32
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 240
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL55 l4 g27
and l4 l1 g26
jne ecL52 l4 g27
jmp ecL53
ecL55:
jgt ecL52 l1 l0
ecL53:
mov l0 g27
jmp ecL54
ecL52:
mov l0 g28
ecL54:
jeq ecL50 l0 g27
lim l0 240
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL50:
lim l0 4026793984
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
jal ecUAdd
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 36
sum l2 g30 l2
sln l2 l0
mov l2 g30
lln l0 l2
lim l2 40
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 24
sum l2 g30 l2
sln l2 l0
ecL56:
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 32
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL61 l4 g27
and l4 l1 g26
jeq ecL58 l4 g27
jmp ecL59
ecL61:
jlt ecL58 l1 l0
ecL59:
mov l0 g27
jmp ecL60
ecL58:
mov l0 g28
ecL60:
jeq ecL57 l0 g27
lim l0 0
lim l2 20
sum l2 g30 l2
sln l2 l0
ecL62:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 28
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL67 l4 g27
and l4 l1 g26
jeq ecL64 l4 g27
jmp ecL65
ecL67:
jlt ecL64 l1 l0
ecL65:
mov l0 g27
jmp ecL66
ecL64:
mov l0 g28
ecL66:
jeq ecL63 l0 g27
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 20
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
lim l2 40
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 20
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
lby l0 l2
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l2 20
sum l2 g30 l2
lln l0 l2
mov l3 l0
mov l1 l0
mov l0 g28
jal ecUAdd
sln l2 l0
mov l0 l3
jmp ecL62
ecL63:
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 36
sum l2 g30 l2
sln l2 l0
lim l2 40
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 12
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 40
sum l2 g30 l2
sln l2 l0
lim l2 24
sum l2 g30 l2
lln l0 l2
mov l3 l0
mov l1 l0
mov l0 g28
jal ecUAdd
sln l2 l0
mov l0 l3
jmp ecL56
ecL57:
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 32
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUMul
mov g31 l0
jmp ecL31
ecL31:
pop ra
sum g29 g29 g28
lim l4 44
sum g30 g30 l4
ret
ecFn7:
lim l4 40
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
pop l0
sum g29 g29 g28
lim l2 16
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 12
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 8
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
lim l2 4
sum l2 g30 l2
sln l2 l0
pop l0
sum g29 g29 g28
mov l2 g30
sln l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l2 4
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL74 l4 g27
and l4 l1 g26
jeq ecL71 l4 g27
jmp ecL72
ecL74:
jeq ecL71 l1 l0
jgt ecL71 l1 l0
ecL72:
mov l0 g27
jmp ecL73
ecL71:
mov l0 g28
ecL73:
jne ecL75 l0 g27
lim l2 8
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 240
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL80 l4 g27
and l4 l1 g26
jeq ecL77 l4 g27
jmp ecL78
ecL80:
jeq ecL77 l1 l0
jgt ecL77 l1 l0
ecL78:
mov l0 g27
jmp ecL79
ecL77:
mov l0 g28
ecL79:
jne ecL75 l0 g27
mov l0 g27
jmp ecL76
ecL75:
mov l0 g28
ecL76:
jeq ecL69 l0 g27
lim l0 0
mov g31 l0
jmp ecL68
ecL69:
lim l2 12
sum l2 g30 l2
lwd l0 l2
lim l2 28
sum l2 g30 l2
sln l2 l0
lim l2 16
sum l2 g30 l2
lwd l0 l2
lim l2 32
sum l2 g30 l2
sln l2 l0
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL86 l4 g27
and l4 l1 g26
jne ecL83 l4 g27
jmp ecL84
ecL86:
jgt ecL83 l1 l0
ecL84:
mov l0 g27
jmp ecL85
ecL83:
mov l0 g28
ecL85:
jeq ecL81 l0 g27
lim l0 320
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 28
sum l2 g30 l2
sln l2 l0
ecL81:
lim l2 32
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 240
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL92 l4 g27
and l4 l1 g26
jne ecL89 l4 g27
jmp ecL90
ecL92:
jgt ecL89 l1 l0
ecL90:
mov l0 g27
jmp ecL91
ecL89:
mov l0 g28
ecL91:
jeq ecL87 l0 g27
lim l0 240
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
sub l0 l1 l0
lim l2 32
sum l2 g30 l2
sln l2 l0
ecL87:
lim l0 4026793984
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 8
sum l2 g30 l2
lwd l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
mul l0 l1 l0
pop l1
sum g29 g29 g28
jal ecUAdd
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 4
sum l2 g30 l2
lwd l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 36
sum l2 g30 l2
sln l2 l0
lim l0 0
lim l2 24
sum l2 g30 l2
sln l2 l0
ecL93:
lim l2 24
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 32
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL98 l4 g27
and l4 l1 g26
jeq ecL95 l4 g27
jmp ecL96
ecL98:
jlt ecL95 l1 l0
ecL96:
mov l0 g27
jmp ecL97
ecL95:
mov l0 g28
ecL97:
jeq ecL94 l0 g27
lim l0 0
lim l2 20
sum l2 g30 l2
sln l2 l0
ecL99:
lim l2 20
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 28
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
xor l4 l1 l0
and l4 l4 g26
jeq ecL104 l4 g27
and l4 l1 g26
jeq ecL101 l4 g27
jmp ecL102
ecL104:
jlt ecL101 l1 l0
ecL102:
mov l0 g27
jmp ecL103
ecL101:
mov l0 g28
ecL103:
jeq ecL100 l0 g27
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 20
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
mov l2 g30
lby l0 l2
lim l4 255
and l0 l0 l4
pop l2
sum g29 g29 g28
sby l2 l0
lim l2 20
sum l2 g30 l2
lln l0 l2
mov l3 l0
mov l1 l0
mov l0 g28
jal ecUAdd
sln l2 l0
mov l0 l3
jmp ecL99
ecL100:
lim l2 36
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 320
pop l1
sum g29 g29 g28
jal ecUAdd
lim l2 36
sum l2 g30 l2
sln l2 l0
lim l2 24
sum l2 g30 l2
lln l0 l2
mov l3 l0
mov l1 l0
mov l0 g28
jal ecUAdd
sln l2 l0
mov l0 l3
jmp ecL93
ecL94:
lim l2 28
sum l2 g30 l2
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l2 32
sum l2 g30 l2
lln l0 l2
pop l1
sum g29 g29 g28
jal ecUMul
mov g31 l0
jmp ecL68
ecL68:
pop ra
sum g29 g29 g28
lim l4 40
sum g30 g30 l4
ret
ecFn8:
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
ecL106:
lim l0 262144
mov l2 l0
lby l0 l2
jeq ecL107 l0 g27
jmp ecL106
ecL107:
ecL108:
lim l0 262144
mov l2 l0
lby l0 l2
mov l1 g27
jeq ecL110 l1 l0
ecL111:
mov l0 g27
jmp ecL112
ecL110:
mov l0 g28
ecL112:
jeq ecL109 l0 g27
jmp ecL108
ecL109:
ecL105:
pop ra
sum g29 g29 g28
ret
ecFn9:
lim l4 4
jlt ecStackFault g30 l4
sub g30 g30 l4
jlt ecStackFault g30 g25
jeq ecStackFault g29 g27
sub g29 g29 g28
psh ra
lim l0 IVT(0)
lim l1 ecFn2
sln l0 l1
lim l0 IVT(1)
lim l1 ecFn1
sln l0 l1
lim l0 IVT(2)
lim l1 ecFn0
sln l0 l1
lim l0 IVT(3)
lim l1 ecFn3
sln l0 l1
lim l0 IVT(4)
lim l1 ecFn4
sln l0 l1
lim l0 IVT(5)
lim l1 ecFn6
sln l0 l1
lim l0 IVT(6)
lim l1 ecFn7
sln l0 l1
lim l0 IVT(7)
lim l1 ecFn8
sln l0 l1
lim l0 IVT(8)
lim l1 ecFn5
sln l0 l1
lim l0 256
mov l2 g30
sln l2 l0
ecL114:
mov l2 g30
lln l0 l2
jeq ecL115 l0 g27
mov l2 g30
lln l0 l2
sub l0 l0 g28
sln l2 l0
lim l0 4026925056
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
mov l2 g30
lln l0 l2
pop l1
sum g29 g29 g28
lim l4 1
shl l0 l0 l4
jal ecUAdd
mov l2 l0
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l2
mov l2 g30
lln l0 l2
jeq ecStackFault g29 g27
sub g29 g29 g28
psh l0
lim l0 16
pop l1
sum g29 g29 g28
mul l0 l1 l0
lim l4 65535
and l0 l0 l4
pop l2
sum g29 g29 g28
swd l2 l0
jmp ecL114
ecL115:
ecL113:
pop ra
sum g29 g29 g28
lim l4 4
sum g30 g30 l4
ret
ecUAdd:
lim l4 65535
lim l5 16
and l6 l1 l4
and l7 l0 l4
shr l8 l1 l5
shr l9 l0 l5
sum l6 l6 l7
sum l8 l8 l9
shr l7 l6 l5
sum l8 l8 l7
and l6 l6 l4
shl l8 l8 l5
orr l0 l8 l6
ret
ecUMul:
mov l10 l1
mov l11 l0
mov l0 g27
ecMulLoop:
jeq ecMulDone l11 g27
and l12 l11 g28
jeq ecMulSkip l12 g27
mov l1 l10
lim l4 65535
lim l5 16
and l6 l1 l4
and l7 l0 l4
shr l8 l1 l5
shr l9 l0 l5
sum l6 l6 l7
sum l8 l8 l9
shr l7 l6 l5
sum l8 l8 l7
and l6 l6 l4
shl l8 l8 l5
orr l0 l8 l6
ecMulSkip:
shl l10 l10 g28
shr l11 l11 g28
jmp ecMulLoop
ecMulDone:
ret
ecStackFault:
jmp ecStackFault
ecIndexFault:
jmp ecIndexFault
ecMathFault:
jmp ecMathFault
