# "IL MATTO" Firmware Flashing Utility (README)

This directory contains a Windows batch script (`.bat`) designed to automate the process of flashing firmware to an ATmega644P microcontroller using `avrdude`.

## Overview

The script performs the following actions in a loop:
1.  Sets the High Fuse (hfuse) to `0x9c`.
2.  Sets the Low Fuse (lfuse) to `0xff`.
3.  Flashes the main firmware file (`atmega644pa-12mhz_2048.hex`).
4.  Verifies the `avrdude` output to confirm that the fuses are set correctly.
5.  Displays a clear "OK" or "ERROR" message.
6.  Prompts the user to flash another board or quit.

## Requirements

Before you begin, ensure you have the following:

1.  **Windows OS**: The script is a Windows batch file.
2.  **`avrdude` Installed**: The `avrdude.exe` program must be installed on your system and accessible from your system's PATH.
3.  **Firmware File**: The firmware file named `atmega644pa-12mhz_2048.hex` **must** be placed in the exact same folder as the batch script.
4.  **Programmer Hardware**: The script is hard-coded to use a programmer identified by `avrdude` as `c232hm`. You must have this specific programmer connected to your PC and the target board.

## How to Use

1.  Place your `atmega644pa-12mhz_2048.hex` file in this directory.
2.  Connect your `c232hm` programmer to your PC's USB port and to the ICSP headers of your target ATmega644P board.
3.  Ensure the target board is powered on (if required by the programmer).
4.  Double-click the batch script to run it.
5.  A console window will open. Press any key to begin the flashing process.
6.  The script will execute the `avrdude` commands.

### Success
If the flash is successful and the fuses are verified, you will see a large ASCII "OK" message:
