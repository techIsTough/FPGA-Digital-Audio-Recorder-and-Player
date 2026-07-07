# FPGA Audio Message Recorder and Player

This project outlines the hardware design, logic configuration, and assembly firmware required to implement an audio recorder and player system on a physical FPGA board. The core application leverages a soft microcontroller architecture to coordinate high-speed external hardware components, manage system state machines, and provide an interactive serial debugging terminal interface.

## System Architecture

The core architecture is partitioned into explicit hardware control blocks and an embedded microprocessing subsystem to ensure clean separation of concerns and low-latency audio processing.

* **Main Controller Subsystem:** Uses a Xilinx PicoBlaze soft processor core to handle high-level menu navigation, state transitions, user input processing, and peripheral hardware flags. The processor logic is driven by customized assembly code (`program.psm`) containing instructions for menu selection, state checking, and audio operations.
* **Audio Audio CODEC Interface:** Controls serial communications with the on-board hardware audio CODEC chip. This interface ensures precise timing for capturing line-in/microphone audio signals and sending digital streaming outputs back to the speaker lines.
* **External Storage Interface:** Manages the communication protocols required to read and write digitized streaming audio packets directly to external board storage memory (such as DDR2 RAM).
* **Hardware User Interface (UI):** Interfaces physical board elements (push buttons, toggle switches, and LED indicator arrays) to control audio play, pause, volume, reset lines, and system state monitors.
* **Serial Communications Terminal:** Sets up an asynchronous RS-232 serial connection to link the FPGA hardware to an external computer monitor terminal (e.g., PuTTY), enabling full menu tracking and system status display.

## System Features and Functionality

* **Audio Lifecycle Management:** Full system capability to record live microphone input, playback existing recordings from storage blocks, pause running operational loops, and clear audio records from memory regions.
* **Hardware Volume Modification:** Direct interface connecting on-board hardware toggle switches to real-time audio sample scale adjustments, allowing immediate physical volume control.
* **State Machine Coordination:** Synchronized communication between hardware components and the soft-core processor to handle real-world board edge cases, prevent memory corruption, and ensure proper sequential timing.

## Project Construction and Tools

### Design Implementation
* **Hardware Description Language:** Verilog HDL (`audio_recorder_top.v`, `audio_effects.v`) to define structural modules, signal pathways, and custom finite state machines.
* **Processor Configuration:** Assembly firmware (`program.psm`) compiled into ROM initialization components to dictate PicoBlaze controller instructions.
* **Pin Assignments:** User Constraint Files (`final_project.ucf`) to map logical Verilog ports directly onto physical FPGA pin traces.

### Compilation and Testing Environment
The project architecture was developed, synthesized, and debugged using native hardware testing tools:
* **Synthesis Software:** Xilinx ISE Design Suite (IMPACT and toolchains) running on native Linux kernels to avoid translation interface errors.
* **Hardware Connection Verification:** Real-time board evaluation verifying input-output propagation delays and resolving signal corruption anomalies on system reset paths.
