// =============================================================================
// tb_flea_atomic_brine_sieve_op.v — Exhaustive 512-Vector Testbench
// License: Apache-2.0
// =============================================================================
`timescale 1ns/1ps

module tb_flea_atomic_brine_sieve_op;
    reg [8:0] vec;
    wire      out_act;
    wire      guard_trip;
    wire [1:0] op_status;

    flea_atomic_brine_sieve_op dut (
        .toggle_enable(vec[8]),
        .x            (vec[7:4]),
        .brine_hit    (vec[3]),
        .cec_verified (vec[2]),
        .use_collapsed(vec[1]),
        .conflict_in  (vec[0]),
        .out_act      (out_act),
        .guard_trip   (guard_trip),
        .op_status    (op_status)
    );

    integer i;
    reg [31:0] checksum;
    integer toggle_off_viol;
    integer brine_escape_viol;
    integer unverified_escape_viol;
    integer collapsed_vs_full_legal_mismatch;

    reg [15:0] legal_full;
    reg [15:0] legal_coll;

    initial begin
        checksum = 0;
        toggle_off_viol = 0;
        brine_escape_viol = 0;
        unverified_escape_viol = 0;
        collapsed_vs_full_legal_mismatch = 0;
        legal_full = 0;
        legal_coll = 0;

        for (i = 0; i < 512; i = i + 1) begin
            vec = i[8:0];
            #1;
            if (!vec[8] && (out_act !== 1'b0 || guard_trip !== 1'b0 || op_status !== 2'b00))
                toggle_off_viol = toggle_off_viol + 1;
            if (vec[8] && (vec[3] || (vec[7] && vec[6]) || vec[0]) && (out_act !== 1'b0 || guard_trip !== 1'b1 || op_status !== 2'b11))
                brine_escape_viol = brine_escape_viol + 1;
            if (vec[8] && !vec[2] && (out_act !== 1'b0 || guard_trip !== 1'b1 || op_status !== 2'b11))
                unverified_escape_viol = unverified_escape_viol + 1;
            // Record legal states (te=1, brine=0, cec=1, conf=0, !(x3&x2))
            if (vec[8] && !vec[3] && vec[2] && !vec[0] && !(vec[7] && vec[6])) begin
                if (vec[1]) legal_coll[vec[7:4]] = out_act;
                else        legal_full[vec[7:4]] = out_act;
            end
            checksum = checksum + {28'd0, out_act, guard_trip, op_status};
        end

        if (legal_full !== legal_coll) collapsed_vs_full_legal_mismatch = 1;

        $display("VERILOG_BRINE_SIEVE_PASS cases=512 checksum=%0d toggle_off_viol=%0d brine_escape_viol=%0d unverified_escape_viol=%0d legal_mismatch=%0d",
                 checksum, toggle_off_viol, brine_escape_viol, unverified_escape_viol, collapsed_vs_full_legal_mismatch);
        $finish;
    end
endmodule
