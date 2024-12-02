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
ADD R0, R0, R0 # 0x028
# L1 miss, L2 miss (all caches invalid)
# L1 Set 1 now contains 0x28 0x2C
# L2 Set 2 now contains 0x20 0x24 0x28 0x2C
# Mem count = 1
# L1 hit = 0
# L1 miss = 1
# L2 hit = 0
# L2 miss = 1
ADD R0, R0, R0 # 0x02C
# L1 hit
# L1 Set 1 now contains 0x28 0x2C
# L2 Set 2 now contains 0x20 0x24 0x28 0x2C
# Mem count = 2
# L1 hit = 1
# L1 miss = 1
# L2 hit = 0
# L2 miss = 1
ADD R0, R0, R0 # 0x030
# L1 miss, L2 miss
# L1 Set 2 now contains 0x30 0x34
# L2 Set 3 now contains 0x30 0x34 0x38 0x3C
# Mem count = 3
# L1 hit = 1
# L1 miss = 2
# L2 hit = 0
# L2 miss = 2
ADD R0, R0, R0 # 0x034
# L1 hit
# L1 Set 2 now contains 0x30 0x34
# L2 Set 3 now contains 0x30 0x34 0x38 0x3C
# Mem count = 4
# L1 hit = 2
# L1 miss = 2
# L2 hit = 0
# L2 miss = 2
ADD R0, R0, R0 # 0x038
# L1 miss, L2 hit
# L1 Set 3 now contains 0x38 0x3C
# L2 Set 3 now contains 0x30 0x34 0x38 0x3C
# Mem count = 5
# L1 hit = 2
# L1 miss = 3
# L2 hit = 1
# L2 miss = 2

# For testing, include the impact of the below 3 instructions
# 0x03C
# L1 hit
# L1 Set 3 now contains 0x38 0x3C
# L2 Set 3 now contains 0x30 0x34 0x38 0x3C
# Mem count = 6
# L1 hit = 3
# L1 miss = 3
# L2 hit = 1
# L2 miss = 2

# 0x040
# L1 miss, L2 miss
# L1 Set 4 now contains 0x40 0x44
# L2 Set 3 now contains 0x40 0x44 0x48 0x4C
# Mem count = 7
# L1 hit = 3
# L1 miss = 4
# L2 hit = 1
# L2 miss = 3

# 0x044
# L1 hit
# L1 Set 4 now contains 0x40 0x44
# L2 Set 3 now contains 0x40 0x44 0x48 0x4C
# Mem count = 8
# L1 hit = 4
# L1 miss = 4
# L2 hit = 1
# L2 miss = 3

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
# Reserving R8-R12 for these register addresses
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
MOV R7, R4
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
# R12 = CONTROLLER_CONFIG_ADDR
MOV R12, R4
# Get performance data and place in R0-R5
LDR R0, [R7]    # MEM_ACCESS_COUNTER_ADDR
LDR R1, [R8]    # L1_HIT_COUNTER_ADDR
LDR R2, [R9]    # L1_MISS_COUNTER_ADDR
LDR R3, [R10]   # L2_HIT_COUNTER_ADDR
LDR R4, [R11]   # L2_MISS_COUNTER_ADDR
LDR R5, [R12]   # CONTROLLER_CONFIG_ADDR
# END TEST PROGRAM

END:
