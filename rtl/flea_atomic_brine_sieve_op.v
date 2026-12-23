// =============================================================================
// flea_atomic_brine_sieve_op.v — Zero-Multiplier 1-Cycle Collapsible Verilog
// Atomic + Brine Guard Sieve (Toggle-OFF = 0.0, Belnap (1,1) Fail-Closed)
//
// Demonstrates Quine-McCluskey Brine-collapsed execution paired with an explicit
// 1-bit Brine membership guard so forbidden out-of-domain inputs NEVER silently
// trigger collapsed don't-care outputs.
//
// Inputs (9 bits -> 512-vector exhaustive parity):
//   - toggle_enable : 0 -> exact Toggle-OFF=0 bypass (out_act=0, guard_trip=0, status=00)
//   - x[3:0]        : 4-bit primary functional input (evaluated by collapsed atomic funct)
//   - brine_hit     : 1 -> input violates reachable-domain Brine nogood mask!
//   - cec_verified  : 1 -> bytecode truth-table passed lossless CEC equivalence vs VL
//   - use_collapsed : 1 -> run Brine-collapsed atomic funct (vs full uncollapsed ref)
//   - conflict_in   : 1 -> Belnap (1,1) contradiction witness
//
// Outputs:
//   - out_act       : gated verified functional output (strictly 0 on bypass/guard/unverified!)
//   - guard_trip    : 1 -> Brine nogood, unverified bytecode, or Belnap conflict blocked!
//   - op_status[1:0]: 00=BYPASS_OFF, 01=FULL_ATOM_OK, 10=BRINE_COLLAPSED_OK, 11=GUARD_FAIL_CLOSED
//
// State: 0 flip-flops, 0 hardware multipliers.
// License: Apache-2.0
// =============================================================================
`timescale 1ns/1ps

module flea_atomic_brine_sieve_op (
    input  wire       toggle_enable,
    input  wire [3:0] x,
    input  wire       brine_hit,
    input  wire       cec_verified,
    input  wire       use_collapsed,
    input  wire       conflict_in,
    output wire       out_act,
    output wire       guard_trip,
    output wire [1:0] op_status
);
    // Disguised complex 4-var functional: on legal states (where x[3]&x[2] is forbidden Brine),
    // full SOP = (~x3 & x2 & x1) | (x3 & ~x2 & x1) | (~x3 & ~x2 & x1 & x0) | (x3 & ~x2 & ~x1 & x0)
    // Collapsed under Brine (x3 & x2 == 0): simplifies cleanly while exact on all 12 legal states!
    wire full_f      = ((~x[3]) & x[2] & x[1]) | (x[3] & (~x[2]) & x[1]) |
                       ((~x[3]) & (~x[2]) & x[1] & x[0]) | (x[3] & (~x[2]) & (~x[1]) & x[0]);
    wire collapsed_f = (x[2] & x[1]) | (x[3] & (x[1] | x[0])) | (x[1] & x[0]);

    wire domain_brine = brine_hit | (x[3] & x[2]);
    wire fail_closed  = toggle_enable & (domain_brine | (~cec_verified) | conflict_in);
    wire safe_active  = toggle_enable & (~fail_closed);

    wire raw_sel      = use_collapsed ? collapsed_f : full_f;
    assign out_act    = safe_active & raw_sel;
    assign guard_trip = fail_closed;
    assign op_status  = (!toggle_enable) ? 2'b00 :
                        fail_closed      ? 2'b11 :
                        use_collapsed    ? 2'b10 :
                                           2'b01;
endmodule
