`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2026 02:16:28 PM
// Design Name: 
// Module Name: perl_mux_io
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

  // peri_gpio_mux
module gpio_mux (
    input wire [1:0] sel,      
    input wire tx0,                // UARTO Tx
    input wire rx0,                // UARTO Rx
    input wire pwm1,               // PWM
    input wire other_signal,
    output reg gpio_pin            // GPIO 
);

    always @(*) begin
        case (sel)
            2'b00: gpio_pin = tx0;               // UARTO Tx      
            2'b01: gpio_pin = rx0;               // UARTO Rx
            2'b10: gpio_pin = pwm1;              // PWM
            2'b11: gpio_pin = other_signal;
            default: gpio_pin = 1'bz;            // High-Z
        endcase
    end
endmodule
