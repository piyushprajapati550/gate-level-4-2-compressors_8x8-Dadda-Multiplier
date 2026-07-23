// =====================================================================
// 8x8 Dadda Multiplier built from gate-level 4:2 compressors
// Auto-generated structural netlist. Reduction schedule follows the
// classical Dadda column-compression algorithm; every reduction step
// below is a real gate-level 4:2 compressor / full adder / half adder
// instance, and the final stage is a structural ripple-carry adder.
// =====================================================================

`timescale 1ns/1ps

// ---------------------------------------------------------------------
// Primitive building blocks (gate level)
// ---------------------------------------------------------------------

module half_adder (
    input  a, b,
    output sum, cout
);
    xor g1 (sum, a, b);
    and g2 (cout, a, b);
endmodule

module full_adder (
    input  a, b, cin,
    output sum, cout
);
    wire s1, a1, a2, a3, o1;
    xor g1 (s1, a, b);
    xor g2 (sum, s1, cin);
    and g3 (a1, a, b);
    and g4 (a2, b, cin);
    and g5 (a3, a, cin);
    or  g6 (o1, a1, a2);
    or  g7 (cout, o1, a3);
endmodule

// 4:2 compressor, built from two cascaded full adders (the standard
// construction):
//   FA1(x1,x2,x3)  -> t (=x1^x2^x3),      cout = maj(x1,x2,x3)   [indep. of cin]
//   FA2(t,x4,cin)  -> sum (=t^x4^cin),    carry = maj(t,x4,cin)
// Identity: x1+x2+x3+x4+cin = sum + 2*carry + 2*cout
// i.e. BOTH carry and cout carry weight (w+1) and both must be summed into
// the next-higher column; cout is the useful property that does not depend
// on cin, which is what lets 4:2-compressor trees avoid rippling carries.
module compressor_4to2 (
    input  x1, x2, x3, x4, cin,
    output sum, carry, cout
);
    wire t, m1, m2, m3, o1, p1, p2, p3, o2;
    // FA1: x1,x2,x3 -> t, cout
    xor g1 (t, x1, x2, x3);
    and g2  (m1, x1, x2);
    and g3  (m2, x2, x3);
    and g4  (m3, x1, x3);
    or  g5  (o1, m1, m2);
    or  g6  (cout, o1, m3);
    // FA2: t,x4,cin -> sum, carry
    xor g7 (sum, t, x4, cin);
    and g8  (p1, t,  x4);
    and g9  (p2, x4, cin);
    and g10 (p3, t,  cin);
    or  g11 (o2, p1, p2);
    or  g12 (carry, o2, p3);
endmodule

// ---------------------------------------------------------------------
// 8x8 Dadda multiplier top module
// ---------------------------------------------------------------------
module dadda_multiplier_8x8 (
    input  [7:0] a,
    input  [7:0] b,
    output [15:0] p
);

  // 203 internal nets
  wire pp_0_0, pp_0_1, pp_0_2, pp_0_3, pp_0_4, pp_0_5, pp_0_6, pp_0_7;
  wire pp_1_0, pp_1_1, pp_1_2, pp_1_3, pp_1_4, pp_1_5, pp_1_6, pp_1_7;
  wire pp_2_0, pp_2_1, pp_2_2, pp_2_3, pp_2_4, pp_2_5, pp_2_6, pp_2_7;
  wire pp_3_0, pp_3_1, pp_3_2, pp_3_3, pp_3_4, pp_3_5, pp_3_6, pp_3_7;
  wire pp_4_0, pp_4_1, pp_4_2, pp_4_3, pp_4_4, pp_4_5, pp_4_6, pp_4_7;
  wire pp_5_0, pp_5_1, pp_5_2, pp_5_3, pp_5_4, pp_5_5, pp_5_6, pp_5_7;
  wire pp_6_0, pp_6_1, pp_6_2, pp_6_3, pp_6_4, pp_6_5, pp_6_6, pp_6_7;
  wire pp_7_0, pp_7_1, pp_7_2, pp_7_3, pp_7_4, pp_7_5, pp_7_6, pp_7_7;
  wire w_fa1_2_1, w_fac1_2_2, w_s1_3_4, w_c1_3_5, w_co1_3_6, w_s1_4_8, w_c1_4_9, w_co1_4_10;
  wire w_s1_5_12, w_c1_5_13, w_co1_5_14, w_s1_6_16, w_c1_6_17, w_co1_6_18, w_fa1_6_20, w_fac1_6_21;
  wire w_s1_7_23, w_c1_7_24, w_co1_7_25, w_s1_7_27, w_c1_7_28, w_co1_7_29, w_s1_8_31, w_c1_8_32;
  wire w_co1_8_33, w_fa1_8_35, w_fac1_8_36, w_s1_9_38, w_c1_9_39, w_co1_9_40, w_s1_10_42, w_c1_10_43;
  wire w_co1_10_44, w_s1_11_46, w_c1_11_47, w_co1_11_48, w_fa1_12_50, w_fac1_12_51, w_s2_4_53, w_c2_4_54;
  wire w_co2_4_55, w_s2_5_57, w_c2_5_58, w_co2_5_59, w_s2_6_61, w_c2_6_62, w_co2_6_63, w_s2_7_65;
  wire w_c2_7_66, w_co2_7_67, w_s2_8_69, w_c2_8_70, w_co2_8_71, w_s2_9_73, w_c2_9_74, w_co2_9_75;
  wire w_s2_10_77, w_c2_10_78, w_co2_10_79, w_fa2_11_81, w_fac2_11_82, w_fa2_12_84, w_fac2_12_85, w_fa2_13_87;
  wire w_fac2_13_88, w_s3_5_90, w_c3_5_91, w_co3_5_92, w_fa3_6_94, w_fac3_6_95, w_s3_7_97, w_c3_7_98;
  wire w_co3_7_99, w_s3_8_101, w_c3_8_102, w_co3_8_103, w_s3_9_105, w_c3_9_106, w_co3_9_107, w_fa3_10_109;
  wire w_fac3_10_110, w_fa3_11_112, w_fac3_11_113, w_fa4_6_115, w_fac4_6_116, w_s4_8_118, w_c4_8_119, w_co4_8_120;
  wire w_s4_9_122, w_c4_9_123, w_co4_9_124, w_fa4_10_126, w_fac4_10_127, w_fa4_12_129, w_fac4_12_130, w_fa5_7_132;
  wire w_fac5_7_133, w_fa5_9_135, w_fac5_9_136, w_fa5_10_138, w_fac5_10_139, w_fa5_11_141, w_fac5_11_142, w_fa5_13_144;
  wire w_fac5_13_145, w_fa6_14_147, w_fac6_14_148, w_cpa_c0_150, prod_bit_0, w_cpa_c1_151, prod_bit_1, w_cpa_c2_152;
  wire prod_bit_2, w_cpa_c3_153, prod_bit_3, w_cpa_c4_154, prod_bit_4, w_cpa_c5_155, prod_bit_5, w_cpa_c6_156;
  wire prod_bit_6, w_cpa_c7_157, prod_bit_7, w_cpa_c8_158, prod_bit_8, w_cpa_c9_159, prod_bit_9, w_cpa_c10_160;
  wire prod_bit_10, w_cpa_c11_161, prod_bit_11, w_cpa_c12_162, prod_bit_12, w_cpa_c13_163, prod_bit_13, w_cpa_c14_164;
  wire prod_bit_14, w_cpa_final_165, prod_bit_15;

  // ---- Stage 0: partial product generation (AND array) ----
  and u_pp_0_0 (pp_0_0, a[0], b[0]);
  and u_pp_0_1 (pp_0_1, a[0], b[1]);
  and u_pp_0_2 (pp_0_2, a[0], b[2]);
  and u_pp_0_3 (pp_0_3, a[0], b[3]);
  and u_pp_0_4 (pp_0_4, a[0], b[4]);
  and u_pp_0_5 (pp_0_5, a[0], b[5]);
  and u_pp_0_6 (pp_0_6, a[0], b[6]);
  and u_pp_0_7 (pp_0_7, a[0], b[7]);
  and u_pp_1_0 (pp_1_0, a[1], b[0]);
  and u_pp_1_1 (pp_1_1, a[1], b[1]);
  and u_pp_1_2 (pp_1_2, a[1], b[2]);
  and u_pp_1_3 (pp_1_3, a[1], b[3]);
  and u_pp_1_4 (pp_1_4, a[1], b[4]);
  and u_pp_1_5 (pp_1_5, a[1], b[5]);
  and u_pp_1_6 (pp_1_6, a[1], b[6]);
  and u_pp_1_7 (pp_1_7, a[1], b[7]);
  and u_pp_2_0 (pp_2_0, a[2], b[0]);
  and u_pp_2_1 (pp_2_1, a[2], b[1]);
  and u_pp_2_2 (pp_2_2, a[2], b[2]);
  and u_pp_2_3 (pp_2_3, a[2], b[3]);
  and u_pp_2_4 (pp_2_4, a[2], b[4]);
  and u_pp_2_5 (pp_2_5, a[2], b[5]);
  and u_pp_2_6 (pp_2_6, a[2], b[6]);
  and u_pp_2_7 (pp_2_7, a[2], b[7]);
  and u_pp_3_0 (pp_3_0, a[3], b[0]);
  and u_pp_3_1 (pp_3_1, a[3], b[1]);
  and u_pp_3_2 (pp_3_2, a[3], b[2]);
  and u_pp_3_3 (pp_3_3, a[3], b[3]);
  and u_pp_3_4 (pp_3_4, a[3], b[4]);
  and u_pp_3_5 (pp_3_5, a[3], b[5]);
  and u_pp_3_6 (pp_3_6, a[3], b[6]);
  and u_pp_3_7 (pp_3_7, a[3], b[7]);
  and u_pp_4_0 (pp_4_0, a[4], b[0]);
  and u_pp_4_1 (pp_4_1, a[4], b[1]);
  and u_pp_4_2 (pp_4_2, a[4], b[2]);
  and u_pp_4_3 (pp_4_3, a[4], b[3]);
  and u_pp_4_4 (pp_4_4, a[4], b[4]);
  and u_pp_4_5 (pp_4_5, a[4], b[5]);
  and u_pp_4_6 (pp_4_6, a[4], b[6]);
  and u_pp_4_7 (pp_4_7, a[4], b[7]);
  and u_pp_5_0 (pp_5_0, a[5], b[0]);
  and u_pp_5_1 (pp_5_1, a[5], b[1]);
  and u_pp_5_2 (pp_5_2, a[5], b[2]);
  and u_pp_5_3 (pp_5_3, a[5], b[3]);
  and u_pp_5_4 (pp_5_4, a[5], b[4]);
  and u_pp_5_5 (pp_5_5, a[5], b[5]);
  and u_pp_5_6 (pp_5_6, a[5], b[6]);
  and u_pp_5_7 (pp_5_7, a[5], b[7]);
  and u_pp_6_0 (pp_6_0, a[6], b[0]);
  and u_pp_6_1 (pp_6_1, a[6], b[1]);
  and u_pp_6_2 (pp_6_2, a[6], b[2]);
  and u_pp_6_3 (pp_6_3, a[6], b[3]);
  and u_pp_6_4 (pp_6_4, a[6], b[4]);
  and u_pp_6_5 (pp_6_5, a[6], b[5]);
  and u_pp_6_6 (pp_6_6, a[6], b[6]);
  and u_pp_6_7 (pp_6_7, a[6], b[7]);
  and u_pp_7_0 (pp_7_0, a[7], b[0]);
  and u_pp_7_1 (pp_7_1, a[7], b[1]);
  and u_pp_7_2 (pp_7_2, a[7], b[2]);
  and u_pp_7_3 (pp_7_3, a[7], b[3]);
  and u_pp_7_4 (pp_7_4, a[7], b[4]);
  and u_pp_7_5 (pp_7_5, a[7], b[5]);
  and u_pp_7_6 (pp_7_6, a[7], b[6]);
  and u_pp_7_7 (pp_7_7, a[7], b[7]);

  // ---- Dadda reduction stages using 4:2 compressors ----
  compressor_4to2 u_c42_s1_3_7 (.x1(pp_0_3), .x2(pp_1_2), .x3(pp_2_1), .x4(pp_3_0), .cin(1'b0), .sum(w_s1_3_4), .carry(w_c1_3_5), .cout(w_co1_3_6));
  compressor_4to2 u_c42_s1_4_11 (.x1(pp_0_4), .x2(pp_1_3), .x3(pp_2_2), .x4(pp_3_1), .cin(1'b0), .sum(w_s1_4_8), .carry(w_c1_4_9), .cout(w_co1_4_10));
  compressor_4to2 u_c42_s1_5_15 (.x1(pp_0_5), .x2(pp_1_4), .x3(pp_2_3), .x4(pp_3_2), .cin(1'b0), .sum(w_s1_5_12), .carry(w_c1_5_13), .cout(w_co1_5_14));
  compressor_4to2 u_c42_s1_6_19 (.x1(pp_0_6), .x2(pp_1_5), .x3(pp_2_4), .x4(pp_3_3), .cin(1'b0), .sum(w_s1_6_16), .carry(w_c1_6_17), .cout(w_co1_6_18));
  compressor_4to2 u_c42_s1_7_26 (.x1(pp_0_7), .x2(pp_1_6), .x3(pp_2_5), .x4(pp_3_4), .cin(1'b0), .sum(w_s1_7_23), .carry(w_c1_7_24), .cout(w_co1_7_25));
  compressor_4to2 u_c42_s1_7_30 (.x1(pp_4_3), .x2(pp_5_2), .x3(pp_6_1), .x4(pp_7_0), .cin(1'b0), .sum(w_s1_7_27), .carry(w_c1_7_28), .cout(w_co1_7_29));
  compressor_4to2 u_c42_s1_8_34 (.x1(pp_1_7), .x2(pp_2_6), .x3(pp_3_5), .x4(pp_4_4), .cin(1'b0), .sum(w_s1_8_31), .carry(w_c1_8_32), .cout(w_co1_8_33));
  compressor_4to2 u_c42_s1_9_41 (.x1(pp_2_7), .x2(pp_3_6), .x3(pp_4_5), .x4(pp_5_4), .cin(1'b0), .sum(w_s1_9_38), .carry(w_c1_9_39), .cout(w_co1_9_40));
  compressor_4to2 u_c42_s1_10_45 (.x1(pp_3_7), .x2(pp_4_6), .x3(pp_5_5), .x4(pp_6_4), .cin(1'b0), .sum(w_s1_10_42), .carry(w_c1_10_43), .cout(w_co1_10_44));
  compressor_4to2 u_c42_s1_11_49 (.x1(pp_4_7), .x2(pp_5_6), .x3(pp_6_5), .x4(pp_7_4), .cin(1'b0), .sum(w_s1_11_46), .carry(w_c1_11_47), .cout(w_co1_11_48));
  compressor_4to2 u_c42_s2_4_56 (.x1(w_c1_3_5), .x2(w_co1_3_6), .x3(w_s1_4_8), .x4(pp_4_0), .cin(1'b0), .sum(w_s2_4_53), .carry(w_c2_4_54), .cout(w_co2_4_55));
  compressor_4to2 u_c42_s2_5_60 (.x1(w_c1_4_9), .x2(w_co1_4_10), .x3(w_s1_5_12), .x4(pp_4_1), .cin(1'b0), .sum(w_s2_5_57), .carry(w_c2_5_58), .cout(w_co2_5_59));
  compressor_4to2 u_c42_s2_6_64 (.x1(w_c1_5_13), .x2(w_co1_5_14), .x3(w_s1_6_16), .x4(w_fa1_6_20), .cin(1'b0), .sum(w_s2_6_61), .carry(w_c2_6_62), .cout(w_co2_6_63));
  compressor_4to2 u_c42_s2_7_68 (.x1(w_c1_6_17), .x2(w_co1_6_18), .x3(w_fac1_6_21), .x4(w_s1_7_23), .cin(1'b0), .sum(w_s2_7_65), .carry(w_c2_7_66), .cout(w_co2_7_67));
  compressor_4to2 u_c42_s2_8_72 (.x1(w_c1_7_24), .x2(w_co1_7_25), .x3(w_c1_7_28), .x4(w_co1_7_29), .cin(1'b0), .sum(w_s2_8_69), .carry(w_c2_8_70), .cout(w_co2_8_71));
  compressor_4to2 u_c42_s2_9_76 (.x1(w_c1_8_32), .x2(w_co1_8_33), .x3(w_fac1_8_36), .x4(w_s1_9_38), .cin(1'b0), .sum(w_s2_9_73), .carry(w_c2_9_74), .cout(w_co2_9_75));
  compressor_4to2 u_c42_s2_10_80 (.x1(w_c1_9_39), .x2(w_co1_9_40), .x3(w_s1_10_42), .x4(pp_7_3), .cin(1'b0), .sum(w_s2_10_77), .carry(w_c2_10_78), .cout(w_co2_10_79));
  compressor_4to2 u_c42_s3_5_93 (.x1(w_c2_4_54), .x2(w_co2_4_55), .x3(w_s2_5_57), .x4(pp_5_0), .cin(1'b0), .sum(w_s3_5_90), .carry(w_c3_5_91), .cout(w_co3_5_92));
  compressor_4to2 u_c42_s3_7_100 (.x1(w_c2_6_62), .x2(w_co2_6_63), .x3(w_s2_7_65), .x4(w_s1_7_27), .cin(1'b0), .sum(w_s3_7_97), .carry(w_c3_7_98), .cout(w_co3_7_99));
  compressor_4to2 u_c42_s3_8_104 (.x1(w_c2_7_66), .x2(w_co2_7_67), .x3(w_s2_8_69), .x4(w_s1_8_31), .cin(1'b0), .sum(w_s3_8_101), .carry(w_c3_8_102), .cout(w_co3_8_103));
  compressor_4to2 u_c42_s3_9_108 (.x1(w_c2_8_70), .x2(w_co2_8_71), .x3(w_s2_9_73), .x4(pp_6_3), .cin(1'b0), .sum(w_s3_9_105), .carry(w_c3_9_106), .cout(w_co3_9_107));
  compressor_4to2 u_c42_s4_8_121 (.x1(w_c3_7_98), .x2(w_co3_7_99), .x3(w_s3_8_101), .x4(w_fa1_8_35), .cin(1'b0), .sum(w_s4_8_118), .carry(w_c4_8_119), .cout(w_co4_8_120));
  compressor_4to2 u_c42_s4_9_125 (.x1(w_c3_8_102), .x2(w_co3_8_103), .x3(w_s3_9_105), .x4(pp_7_2), .cin(1'b0), .sum(w_s4_9_122), .carry(w_c4_9_123), .cout(w_co4_9_124));

  // ---- 3:2 compressors (full adders) for remainder-3 columns ----
  full_adder u_fa_s1_2_3 (.a(pp_0_2), .b(pp_1_1), .cin(pp_2_0), .sum(w_fa1_2_1), .cout(w_fac1_2_2));
  full_adder u_fa_s1_6_22 (.a(pp_4_2), .b(pp_5_1), .cin(pp_6_0), .sum(w_fa1_6_20), .cout(w_fac1_6_21));
  full_adder u_fa_s1_8_37 (.a(pp_5_3), .b(pp_6_2), .cin(pp_7_1), .sum(w_fa1_8_35), .cout(w_fac1_8_36));
  full_adder u_fa_s1_12_52 (.a(pp_5_7), .b(pp_6_6), .cin(pp_7_5), .sum(w_fa1_12_50), .cout(w_fac1_12_51));
  full_adder u_fa_s2_11_83 (.a(w_c1_10_43), .b(w_co1_10_44), .cin(w_s1_11_46), .sum(w_fa2_11_81), .cout(w_fac2_11_82));
  full_adder u_fa_s2_12_86 (.a(w_c1_11_47), .b(w_co1_11_48), .cin(w_fa1_12_50), .sum(w_fa2_12_84), .cout(w_fac2_12_85));
  full_adder u_fa_s2_13_89 (.a(w_fac1_12_51), .b(pp_6_7), .cin(pp_7_6), .sum(w_fa2_13_87), .cout(w_fac2_13_88));
  full_adder u_fa_s3_6_96 (.a(w_c2_5_58), .b(w_co2_5_59), .cin(w_s2_6_61), .sum(w_fa3_6_94), .cout(w_fac3_6_95));
  full_adder u_fa_s3_10_111 (.a(w_c2_9_74), .b(w_co2_9_75), .cin(w_s2_10_77), .sum(w_fa3_10_109), .cout(w_fac3_10_110));
  full_adder u_fa_s3_11_114 (.a(w_c2_10_78), .b(w_co2_10_79), .cin(w_fa2_11_81), .sum(w_fa3_11_112), .cout(w_fac3_11_113));
  full_adder u_fa_s4_6_117 (.a(w_c3_5_91), .b(w_co3_5_92), .cin(w_fa3_6_94), .sum(w_fa4_6_115), .cout(w_fac4_6_116));
  full_adder u_fa_s4_10_128 (.a(w_c3_9_106), .b(w_co3_9_107), .cin(w_fa3_10_109), .sum(w_fa4_10_126), .cout(w_fac4_10_127));
  full_adder u_fa_s4_12_131 (.a(w_fac3_11_113), .b(w_fac2_11_82), .cin(w_fa2_12_84), .sum(w_fa4_12_129), .cout(w_fac4_12_130));
  full_adder u_fa_s5_7_134 (.a(w_fac4_6_116), .b(w_fac3_6_95), .cin(w_s3_7_97), .sum(w_fa5_7_132), .cout(w_fac5_7_133));
  full_adder u_fa_s5_9_137 (.a(w_c4_8_119), .b(w_co4_8_120), .cin(w_s4_9_122), .sum(w_fa5_9_135), .cout(w_fac5_9_136));
  full_adder u_fa_s5_10_140 (.a(w_c4_9_123), .b(w_co4_9_124), .cin(w_fa4_10_126), .sum(w_fa5_10_138), .cout(w_fac5_10_139));
  full_adder u_fa_s5_11_143 (.a(w_fac4_10_127), .b(w_fac3_10_110), .cin(w_fa3_11_112), .sum(w_fa5_11_141), .cout(w_fac5_11_142));
  full_adder u_fa_s5_13_146 (.a(w_fac4_12_130), .b(w_fac2_12_85), .cin(w_fa2_13_87), .sum(w_fa5_13_144), .cout(w_fac5_13_145));
  full_adder u_fa_s6_14_149 (.a(w_fac5_13_145), .b(w_fac2_13_88), .cin(pp_7_7), .sum(w_fa6_14_147), .cout(w_fac6_14_148));

  // ---- Final stage: ripple-carry adder merging the last two rows ----
  full_adder u_cpa_0 (.a(pp_0_0), .b(1'b0), .cin(1'b0), .sum(prod_bit_0), .cout(w_cpa_c0_150));
  full_adder u_cpa_1 (.a(pp_0_1), .b(pp_1_0), .cin(w_cpa_c0_150), .sum(prod_bit_1), .cout(w_cpa_c1_151));
  full_adder u_cpa_2 (.a(w_fa1_2_1), .b(1'b0), .cin(w_cpa_c1_151), .sum(prod_bit_2), .cout(w_cpa_c2_152));
  full_adder u_cpa_3 (.a(w_fac1_2_2), .b(w_s1_3_4), .cin(w_cpa_c2_152), .sum(prod_bit_3), .cout(w_cpa_c3_153));
  full_adder u_cpa_4 (.a(w_s2_4_53), .b(1'b0), .cin(w_cpa_c3_153), .sum(prod_bit_4), .cout(w_cpa_c4_154));
  full_adder u_cpa_5 (.a(w_s3_5_90), .b(1'b0), .cin(w_cpa_c4_154), .sum(prod_bit_5), .cout(w_cpa_c5_155));
  full_adder u_cpa_6 (.a(w_fa4_6_115), .b(1'b0), .cin(w_cpa_c5_155), .sum(prod_bit_6), .cout(w_cpa_c6_156));
  full_adder u_cpa_7 (.a(w_fa5_7_132), .b(1'b0), .cin(w_cpa_c6_156), .sum(prod_bit_7), .cout(w_cpa_c7_157));
  full_adder u_cpa_8 (.a(w_fac5_7_133), .b(w_s4_8_118), .cin(w_cpa_c7_157), .sum(prod_bit_8), .cout(w_cpa_c8_158));
  full_adder u_cpa_9 (.a(w_fa5_9_135), .b(1'b0), .cin(w_cpa_c8_158), .sum(prod_bit_9), .cout(w_cpa_c9_159));
  full_adder u_cpa_10 (.a(w_fac5_9_136), .b(w_fa5_10_138), .cin(w_cpa_c9_159), .sum(prod_bit_10), .cout(w_cpa_c10_160));
  full_adder u_cpa_11 (.a(w_fac5_10_139), .b(w_fa5_11_141), .cin(w_cpa_c10_160), .sum(prod_bit_11), .cout(w_cpa_c11_161));
  full_adder u_cpa_12 (.a(w_fac5_11_142), .b(w_fa4_12_129), .cin(w_cpa_c11_161), .sum(prod_bit_12), .cout(w_cpa_c12_162));
  full_adder u_cpa_13 (.a(w_fa5_13_144), .b(1'b0), .cin(w_cpa_c12_162), .sum(prod_bit_13), .cout(w_cpa_c13_163));
  full_adder u_cpa_14 (.a(w_fa6_14_147), .b(1'b0), .cin(w_cpa_c13_163), .sum(prod_bit_14), .cout(w_cpa_c14_164));
  full_adder u_cpa_15 (.a(w_fac6_14_148), .b(1'b0), .cin(w_cpa_c14_164), .sum(prod_bit_15), .cout(w_cpa_final_165));

  assign p = {prod_bit_15, prod_bit_14, prod_bit_13, prod_bit_12, prod_bit_11, prod_bit_10, prod_bit_9, prod_bit_8, prod_bit_7, prod_bit_6, prod_bit_5, prod_bit_4, prod_bit_3, prod_bit_2, prod_bit_1, prod_bit_0};

endmodule
