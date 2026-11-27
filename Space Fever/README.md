# Space Encounters Controls Test ROM Quick Start Guide
## Required Parts
- 2708 (or equivalent) 1k EPROM

## Required Tools
- EPROM Programmer (for programming test ROM)
- UV EPROM Eraser

## Burning the EPROM
This process varies from programmer to programmer suite. The overall process is as follows:
1. Plug in programmer and open software
2. Assuming connection is successful, select device type and find your 2708 EPROM keeping in mind the manufacturer of the ROM matters
    - Sometimes it is not obvious, however each manufacturer typically has a marking. You can find out who made the chip by searching online for "IC manufactuer symbols"
3. After chip is selected, verify that the ROM is blank
    - if the ROM is not blank use the UV eraser if it is a UV EPROM
4. Load the test ROM file *tbd*
    - CRC32: *tbd*
    - SHA-1: *tbd*
5. Program the device
6. Validate that the device was programmed correctly