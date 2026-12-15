**DIGITAL STOPWATCH MM:SS – VHDL**

**ABOUT THE PROJECT:**

This project implements a digital stopwatch in VHDL, 
displaying minutes and seconds in the MM:SS format.

It was developed for the Altera DE0-Nano FPGA board, 
using the UFPE/DES expansion board to provide pushbuttons and four 7-segment displays.

The stopwatch supports automatic counting and manual time adjustment, 
with button debouncing and display multiplexing.

**FEATURES:**

- Automatic time counting from 00:00 to 59:59.
- Automatic reset to 00:00 after reaching 59:59.
- Manual adjustment of seconds and minutes.
- Pushbutton debouncing to prevent unwanted repeated inputs.
- Multiplexing of four 7-segment displays.
- Separate clock signals for timekeeping and display scanning.

**HARDWARE REQUIREMENTS:**

- Altera DE0-Nano FPGA development board.
- UFPE/DES expansion board.
- Four 7-segment displays.
- Two pushbuttons for manual time adjustment.
- 50 MHz onboard clock.

**INPUT AND OUTPUT CONFIGURATION:**

The project uses the following signals from the expansion board:

Signal      | Function
----------- | ----------
CLOCK_50    | Main 50 MHz clock input.
ehkey(7)    |  Selects the operating mode.
ehkey(8)    | Manually increments seconds.
ehkey(9)    | Manually increments minutes.
dig7seg     | Selects the active 7-segment display.
d7seg       | Sends the signals required to display a digit.

**OPERATING NODES:**

The operating mode is selected using ehkey(7):

- ehkey(7) = '0' – Automatic Mode: The stopwatch increments automatically at one-second intervals.
- ehkey(7) = '1' – Manual Adjustment Mode: Automatic counting is paused, allowing the user to adjust seconds and minutes using the corresponding pushbuttons.

Each button press is processed once after the debounce filter detects a stable input.

**PROJECT STRUCTURE:**

The project is organized into six VHDL source files:

File               | Description
-----------------  | -----------
teste0.vhdl        | Top-level module responsible for connecting all project components.
Cont_1sec.vhdl     |  Clock divider used to generate the 1 Hz time base and the 400 Hz display scanning signal.
counter.vhdl       | Main stopwatch counter, responsible for timekeeping and manual adjustment.
Debounce.vhdl      | Pushbutton filtering module used to prevent mechanical bouncing.
Multiplex.vhdl     | Selects which of the four displays is active and routes the corresponding BCD digit.
Display_value.vhdl | Converts BCD values into seven-segment display patterns.

**SYSTEM ARCHITECTURE:**

The design is divided into independent modules connected through the top-level entity teste0.

***1. Clock Divider – Cont_1sec.vhdl***

The cont_1seg module divides the 50 MHz board clock to generate two signals:

- 1 Hz: Used as the time base for automatic stopwatch counting.
- 400 Hz: Used to control the display multiplexing process.

The output signal toggles when the internal counter reaches the target value determined by the selected frequency.

***2. Main Counter – counter.vhdl***

The counter module stores and controls the four stopwatch digits:

- Minutes tens.
- Minutes units.
- Seconds tens.
- Seconds units.

It handles automatic counting, manual adjustment, and the carry between digit positions.

The stopwatch counts from 00:00 to 59:59 and then returns to 00:00.

***3. Pushbutton Debouncing – Debounce.vhdl***

The debounce module filters the physical pushbutton inputs to prevent mechanical bouncing from generating multiple unintended increments.

It uses consecutive input samples and a counter to determine when the button signal has remained stable for the required period.

***4. Display Multiplexing – Multiplex.vhdl***

The Multiplexador module uses a 2-bit selector to cycle through the four displays.

The selector advances on each falling edge of the 400 Hz scanning signal.

This results in:

- 400 display-selection changes per second.
- 100 refresh cycles per second for each display.

Only one display is enabled at a time. The rapid switching makes all four digits appear simultaneously illuminated to the human eye.

***5. Seven-Segment Conversion – Display_value.vhdl***

The Valores_Display module receives a 4-bit BCD value and converts it into the corresponding seven-segment output pattern.

It supports decimal digits from 0 to 9, providing the appropriate signals to display each number.

**ACADEMIC CONTEXT:**

This project was developed as part of the Digital Systems course, applying concepts such as clock division, synchronous counters, edge detection, pushbutton debouncing, BCD representation, seven-segment decoding, and hardware description using VHDL.
