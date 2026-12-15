# INVALIDATE CACHES, RESET COUNTERS AND ENABLE COUNTERS
MOV R0, 000000000000 # 0x00
MOV R1, 000000001011 # 0x04
MOV R2, 000000000001 # 0x08
MOV R3, 000000010100 # 0x0C
# R4 holds 0x800
ADD R4, R0, R2 LSL R1 # 0x10
# R4 holds 0x814
ADD R12, R4, R3 # 0x14
MOV R0, 000000000011 # 0x18
# ENABLE COUNTERS
STR R0, [R12] # 0x1C
# Add non-memory instructions due to pipeline latency 
# causing delay in memory access
MOV R0, 000000000000 # 0x20
MOV R0, 000000000000 # 0x24
# NOW COUNTERS HAVE BEEN ENABLED

# BEGIN TEST PROGRAM
# Do not use R12, reserved for controller config reg address
# This is to avoid needing to use more instructions to disable the counters
# and setup the address to access it (can result in more hits/misses)
#######################################################################

# Begins at addr 0x028
# All caches are initially invalid
MOV R0, 000010010001
MOV R1, 000010110001
MOV R2, 000010010101
MOV R6, 000000010000 # stride 
ADD R0, R1, R2
ADD R1, R0, R2
ADD R2, R2, R2
MOV R3, 000000000001
MOV R2, 000000001010
MOV R0, 000000000000
ADD R3, R0, R3 LSL R2
# R3 holds 0x400
# Sequential memory writes
# Stride = 0x10
MOV R4, 000000000000
ADD R4, R4, R3
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
STR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6

# Sequential memory reads
# Stride = 0x8
MOV R4, 000000000000
ADD R4, R4, R3
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6
LDR R1, [R4]
ADD R1, R1, R6
ADD R4, R4, R6

#######################################################################
# END TEST PROGRAM
# DISABLE COUNTERS, NOTE: R6 should be setup BEFORE the test program
STR R6, [R12]
MOV R0, 000000000000
MOV R0, 000000000000
# NOTE: The caches are not disabled until the memory request is completed
# This means that the caches hits/misses can be off by +/- 3 due to these
# pipeline latency of the above 3 instructions

# Setup cache performance register addresses
# Reserving R7-R13 for these register addresses
MOV R0, 000000000000
MOV R1, 000000001011
MOV R2, 000000000001
MOV R3, 000000000100
ADD R4, R0, R2 LSL R1
# R4 holds 0x800
# R7 = MEM_ACCESS_COUNTER_ADDR
MOV R7, R4
ADD R4, R4, R3
# R8 = L1_HIT_COUNTER_ADDR
MOV R8, R4
ADD R4, R4, R3
# R9 = L1_MISS_COUNTER_ADDR
MOV R9, R4
ADD R4, R4, R3
# R10 = L2_HIT_COUNTER_ADDR
MOV R10, R4
ADD R4, R4, R3
# R11 = L2_MISS_COUNTER_ADDR
MOV R11, R4
ADD R4, R4, R3
# R4 holds 0x814 (controller config register, already in R12)
ADD R4, R4, R3
# R13 = CYCLE_COUNTER_ADDR
MOV R13, R4
# Get performance data and place in R0-R5
LDR R0, [R7]    # MEM_ACCESS_COUNTER_ADDR
LDR R1, [R8]    # L1_HIT_COUNTER_ADDR
LDR R2, [R9]    # L1_MISS_COUNTER_ADDR
LDR R3, [R10]   # L2_HIT_COUNTER_ADDR
LDR R4, [R11]   # L2_MISS_COUNTER_ADDR
LDR R5, [R13]   # CYCLE_COUNTER_ADDR
# END TEST PROGRAM

END:
