
/*
 * Copyright (c) 2026 QNG-3D Silicon IP
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_qng_3d_core (
    input  wire [7:0] ui_in,    // Dedicated inputs (streaming wavefront/pixel byte)
    output wire [7:0] uo_out,   // Dedicated outputs (5D normal Nx or phase energy)
    input  wire [7:0] uio_in,   // IOs: Input path (mode_sel[1:0], valid_in)
    output wire [7:0] uio_out,  // IOs: Output path (valid_out, resonance_flag)
    output wire [7:0] uio_oe,   // IOs: Enable path (1=output, 0=input)
    input  wire       ena,      // always 1 when the design is powered
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    reg [7:0] p0, p1, p2;
    reg [7:0] r0, r1, r2;
    reg [7:0] result_byte;
    reg       valid_q;
    reg       resonance_q;

    assign uio_oe  = 8'b0001_1000;
    assign uio_out = {3'b000, resonance_q, valid_q, 3'b000};
    assign uo_out  = result_byte;

    wire signed [10:0] gabor_L = ($signed({1'b0, p1}) <<< 1) - $signed({1'b0, p0}) - $signed({1'b0, p2});
    wire signed [10:0] gabor_R = ($signed({1'b0, r1}) <<< 1) - $signed({1'b0, r0}) - $signed({1'b0, r2});
    wire signed [11:0] phase_sum = gabor_L + gabor_R;
    wire [15:0] phase_energy = phase_sum * phase_sum;

    wire signed [9:0] grad_x = $signed({1'b0, p0}) - $signed({1'b0, p2});
    wire signed [7:0] norm_x_sat = (grad_x > 127) ? 8'sd127 : ((grad_x < -127) ? -8'sd127 : grad_x[7:0]);

    always @(posedge clk) begin
        if (!rst_n) begin
            p0 <= 8'd0; p1 <= 8'd0; p2 <= 8'd0;
            r0 <= 8'd0; r1 <= 8'd0; r2 <= 8'd0;
            result_byte <= 8'd0;
            valid_q     <= 1'b0;
            resonance_q <= 1'b0;
        end else if (ena) begin
            if (uio_in) begin
                if (uio_in == 1'b0) begin
                    p0 <= p1; p1 <= p2; p2 <= ui_in;
                end else begin
                    r0 <= r1; r1 <= r2; r2 <= ui_in;
                end
            end
            valid_q     <= uio_in;
            resonance_q <= (phase_energy > 16'd1024);
            if (uio_in == 1'b0)
                result_byte <= norm_x_sat;
            else
                result_byte <= phase_energy[13:6];
        end
    end

    wire _unused = &{uio_in[7:3], 1'b0};

endmodule
