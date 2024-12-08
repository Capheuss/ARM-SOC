/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : T-2022.03-SP2
// Date      : Sun Dec  8 02:20:03 2024
/////////////////////////////////////////////////////////////


module CacheMemoryController_DW01_cmp6_0 ( A, B, TC, LT, GT, EQ, LE, GE, NE );
  input [31:0] A;
  input [31:0] B;
  input TC;
  output LT, GT, EQ, LE, GE, NE;
  wire   n85, n1, n2, n3, n4, n5, n6, n8, n9, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57,
         n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71,
         n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84;

  AND2X2 U1 ( .A(n31), .B(n32), .Y(n74) );
  AND2X2 U2 ( .A(n76), .B(n34), .Y(n71) );
  NOR3X1 U3 ( .A(n2), .B(n3), .C(n4), .Y(n1) );
  INVX1 U4 ( .A(n1), .Y(n61) );
  INVX8 U5 ( .A(n68), .Y(n2) );
  INVX8 U6 ( .A(n69), .Y(n3) );
  INVX1 U7 ( .A(n70), .Y(n4) );
  OR2X2 U8 ( .A(n33), .B(B[3]), .Y(n76) );
  BUFX2 U9 ( .A(n35), .Y(n5) );
  BUFX2 U10 ( .A(n36), .Y(n6) );
  OR2X2 U11 ( .A(n5), .B(n6), .Y(n85) );
  INVX1 U12 ( .A(n85), .Y(EQ) );
  AND2X2 U13 ( .A(B[4]), .B(n76), .Y(n72) );
  INVX1 U14 ( .A(n72), .Y(n8) );
  INVX1 U15 ( .A(n71), .Y(n9) );
  AND2X2 U16 ( .A(A[4]), .B(n31), .Y(n73) );
  INVX1 U17 ( .A(n73), .Y(n10) );
  INVX1 U18 ( .A(n74), .Y(n11) );
  BUFX2 U19 ( .A(n40), .Y(n12) );
  INVX1 U20 ( .A(n15), .Y(n13) );
  INVX1 U21 ( .A(n13), .Y(n14) );
  AND2X1 U22 ( .A(n53), .B(n54), .Y(n50) );
  INVX1 U23 ( .A(n50), .Y(n15) );
  INVX1 U24 ( .A(n18), .Y(n16) );
  INVX1 U25 ( .A(n16), .Y(n17) );
  AND2X1 U26 ( .A(n80), .B(n81), .Y(n77) );
  INVX1 U27 ( .A(n77), .Y(n18) );
  INVX1 U28 ( .A(n21), .Y(n19) );
  INVX1 U29 ( .A(n19), .Y(n20) );
  AND2X1 U30 ( .A(n45), .B(n46), .Y(n41) );
  INVX1 U31 ( .A(n41), .Y(n21) );
  INVX1 U32 ( .A(n24), .Y(n22) );
  INVX1 U33 ( .A(n22), .Y(n23) );
  AND2X1 U34 ( .A(n66), .B(n67), .Y(n62) );
  INVX1 U35 ( .A(n62), .Y(n24) );
  INVX1 U36 ( .A(n27), .Y(n25) );
  INVX1 U37 ( .A(n25), .Y(n26) );
  AND2X1 U38 ( .A(n43), .B(n44), .Y(n42) );
  INVX1 U39 ( .A(n42), .Y(n27) );
  INVX1 U40 ( .A(n30), .Y(n28) );
  INVX1 U41 ( .A(n28), .Y(n29) );
  AND2X1 U42 ( .A(n64), .B(n65), .Y(n63) );
  INVX1 U43 ( .A(n63), .Y(n30) );
  INVX1 U44 ( .A(n75), .Y(n31) );
  AND2X2 U45 ( .A(B[3]), .B(n33), .Y(n75) );
  INVX1 U46 ( .A(A[4]), .Y(n34) );
  INVX1 U47 ( .A(A[3]), .Y(n33) );
  INVX2 U48 ( .A(B[4]), .Y(n32) );
  NAND3X1 U49 ( .A(n37), .B(n38), .C(n39), .Y(n36) );
  NOR3X1 U50 ( .A(n12), .B(n20), .C(n26), .Y(n39) );
  XNOR2X1 U51 ( .A(B[20]), .B(A[20]), .Y(n44) );
  XNOR2X1 U52 ( .A(B[21]), .B(A[21]), .Y(n43) );
  XNOR2X1 U53 ( .A(B[18]), .B(A[18]), .Y(n46) );
  XNOR2X1 U54 ( .A(B[19]), .B(A[19]), .Y(n45) );
  NAND3X1 U55 ( .A(n47), .B(n48), .C(n49), .Y(n40) );
  XNOR2X1 U56 ( .A(B[24]), .B(A[24]), .Y(n49) );
  XNOR2X1 U57 ( .A(B[22]), .B(A[22]), .Y(n48) );
  XNOR2X1 U58 ( .A(B[23]), .B(A[23]), .Y(n47) );
  NOR3X1 U59 ( .A(n14), .B(n51), .C(n52), .Y(n38) );
  XOR2X1 U60 ( .A(B[28]), .B(A[28]), .Y(n52) );
  XOR2X1 U61 ( .A(B[27]), .B(A[27]), .Y(n51) );
  XNOR2X1 U62 ( .A(B[25]), .B(A[25]), .Y(n54) );
  XNOR2X1 U63 ( .A(B[26]), .B(A[26]), .Y(n53) );
  NOR3X1 U64 ( .A(n55), .B(n56), .C(n57), .Y(n37) );
  XOR2X1 U65 ( .A(B[30]), .B(A[30]), .Y(n57) );
  XOR2X1 U66 ( .A(B[29]), .B(A[29]), .Y(n56) );
  XOR2X1 U67 ( .A(B[31]), .B(A[31]), .Y(n55) );
  NAND3X1 U68 ( .A(n58), .B(n59), .C(n60), .Y(n35) );
  NOR3X1 U69 ( .A(n23), .B(n61), .C(n29), .Y(n60) );
  XNOR2X1 U70 ( .A(B[9]), .B(A[9]), .Y(n65) );
  XNOR2X1 U71 ( .A(B[10]), .B(A[10]), .Y(n64) );
  XNOR2X1 U72 ( .A(B[7]), .B(A[7]), .Y(n67) );
  XNOR2X1 U73 ( .A(B[8]), .B(A[8]), .Y(n66) );
  AOI22X1 U74 ( .A(n9), .B(n8), .C(n10), .D(n11), .Y(n70) );
  XNOR2X1 U75 ( .A(B[5]), .B(A[5]), .Y(n69) );
  XNOR2X1 U76 ( .A(B[6]), .B(A[6]), .Y(n68) );
  NOR3X1 U77 ( .A(n17), .B(n78), .C(n79), .Y(n59) );
  XOR2X1 U78 ( .A(B[14]), .B(A[14]), .Y(n79) );
  XOR2X1 U79 ( .A(B[13]), .B(A[13]), .Y(n78) );
  XNOR2X1 U80 ( .A(B[11]), .B(A[11]), .Y(n81) );
  XNOR2X1 U81 ( .A(B[12]), .B(A[12]), .Y(n80) );
  NOR3X1 U82 ( .A(n82), .B(n83), .C(n84), .Y(n58) );
  XOR2X1 U83 ( .A(B[16]), .B(A[16]), .Y(n84) );
  XOR2X1 U84 ( .A(B[15]), .B(A[15]), .Y(n83) );
  XOR2X1 U85 ( .A(B[17]), .B(A[17]), .Y(n82) );
endmodule


module CacheMemoryController_DW01_add_1 ( A, B, CI, SUM, CO );
  input [31:0] A;
  input [31:0] B;
  output [31:0] SUM;
  input CI;
  output CO;
  wire   \A[1] , \A[0] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54,
         n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68,
         n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82,
         n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96,
         n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108,
         n109, n110, n111, n112, n113, n114, n115, n116, n117, n118, n119,
         n120, n121, n122, n123, n124, n125, n126, n127, n128, n129, n130,
         n131, n132, n133, n134, n135, n136, n137, n138, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n148, n149, n150, n151, n152,
         n153, n154, n155, n156, n157, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n180, n181, n182, n183, n184, n185,
         n186, n187, n188, n189, n190, n191, n192, n193, n194, n195, n196,
         n197, n198, n199, n200, n201, n202, n203, n204, n205, n206, n207,
         n208, n209, n210, n211, n212, n213, n214, n215;
  assign SUM[1] = \A[1] ;
  assign \A[1]  = A[1];
  assign SUM[0] = \A[0] ;
  assign \A[0]  = A[0];

  AND2X1 U2 ( .A(n27), .B(A[20]), .Y(n146) );
  AND2X2 U3 ( .A(n11), .B(n213), .Y(n189) );
  XNOR2X1 U4 ( .A(n33), .B(n1), .Y(SUM[31]) );
  INVX8 U5 ( .A(A[31]), .Y(n1) );
  INVX1 U6 ( .A(A[5]), .Y(n88) );
  BUFX2 U7 ( .A(n176), .Y(n2) );
  INVX1 U8 ( .A(n187), .Y(n3) );
  INVX1 U9 ( .A(n128), .Y(n4) );
  INVX1 U10 ( .A(n52), .Y(n139) );
  INVX1 U11 ( .A(n15), .Y(n92) );
  AND2X1 U12 ( .A(A[5]), .B(A[4]), .Y(n11) );
  OR2X2 U13 ( .A(n176), .B(n8), .Y(n160) );
  OR2X2 U14 ( .A(n119), .B(n120), .Y(n87) );
  INVX1 U15 ( .A(n87), .Y(n5) );
  OR2X2 U16 ( .A(n92), .B(n124), .Y(n120) );
  AND2X2 U17 ( .A(n19), .B(A[30]), .Y(n115) );
  INVX1 U18 ( .A(n115), .Y(n6) );
  AND2X2 U19 ( .A(n20), .B(n146), .Y(n144) );
  INVX1 U20 ( .A(n144), .Y(n7) );
  OR2X1 U21 ( .A(n190), .B(n23), .Y(n8) );
  INVX1 U22 ( .A(A[2]), .Y(n9) );
  INVX1 U23 ( .A(n10), .Y(n173) );
  OR2X2 U24 ( .A(n2), .B(n190), .Y(n10) );
  INVX1 U25 ( .A(A[16]), .Y(n190) );
  INVX1 U26 ( .A(A[3]), .Y(n94) );
  INVX1 U27 ( .A(A[9]), .Y(n95) );
  INVX1 U28 ( .A(A[9]), .Y(n210) );
  INVX1 U29 ( .A(n114), .Y(n121) );
  INVX1 U30 ( .A(n114), .Y(n112) );
  OR2X2 U31 ( .A(n94), .B(n9), .Y(n214) );
  AND2X2 U32 ( .A(n189), .B(n31), .Y(n12) );
  INVX1 U33 ( .A(n188), .Y(n111) );
  INVX1 U34 ( .A(A[2]), .Y(n114) );
  INVX1 U35 ( .A(n116), .Y(n13) );
  INVX1 U36 ( .A(n13), .Y(n14) );
  AND2X2 U37 ( .A(n141), .B(A[24]), .Y(n128) );
  OR2X2 U38 ( .A(n137), .B(n138), .Y(n134) );
  INVX1 U39 ( .A(n139), .Y(n137) );
  INVX1 U40 ( .A(A[4]), .Y(n110) );
  INVX1 U41 ( .A(n54), .Y(n157) );
  OR2X2 U42 ( .A(n90), .B(n109), .Y(n107) );
  INVX1 U43 ( .A(A[4]), .Y(n90) );
  NOR3X1 U44 ( .A(n127), .B(n16), .C(n4), .Y(n15) );
  INVX8 U45 ( .A(A[25]), .Y(n16) );
  OR2X2 U46 ( .A(n185), .B(n186), .Y(n181) );
  INVX1 U47 ( .A(n181), .Y(n17) );
  OR2X2 U48 ( .A(n183), .B(n184), .Y(n182) );
  INVX1 U49 ( .A(n182), .Y(n18) );
  INVX1 U50 ( .A(n116), .Y(n19) );
  OR2X1 U51 ( .A(n147), .B(n30), .Y(n145) );
  INVX1 U52 ( .A(n145), .Y(n20) );
  AND2X2 U53 ( .A(n17), .B(n18), .Y(n180) );
  INVX1 U54 ( .A(n180), .Y(n21) );
  AND2X2 U55 ( .A(A[11]), .B(A[10]), .Y(n202) );
  INVX1 U56 ( .A(n202), .Y(n22) );
  BUFX2 U57 ( .A(n163), .Y(n23) );
  AND2X2 U58 ( .A(n3), .B(n12), .Y(n179) );
  INVX1 U59 ( .A(n179), .Y(n24) );
  AND2X2 U60 ( .A(A[9]), .B(A[8]), .Y(n203) );
  INVX1 U61 ( .A(n203), .Y(n25) );
  OR2X2 U62 ( .A(n21), .B(n24), .Y(n176) );
  INVX1 U63 ( .A(n2), .Y(n26) );
  INVX1 U64 ( .A(n160), .Y(n27) );
  INVX1 U65 ( .A(n160), .Y(n28) );
  AND2X2 U66 ( .A(A[26]), .B(n56), .Y(n131) );
  INVX1 U67 ( .A(n131), .Y(n29) );
  INVX1 U68 ( .A(n31), .Y(n188) );
  AND2X1 U69 ( .A(A[22]), .B(A[23]), .Y(n148) );
  INVX1 U70 ( .A(n148), .Y(n30) );
  OR2X1 U71 ( .A(n129), .B(n130), .Y(n127) );
  INVX1 U72 ( .A(n5), .Y(n116) );
  INVX1 U73 ( .A(n214), .Y(n31) );
  INVX1 U74 ( .A(n7), .Y(n141) );
  INVX1 U75 ( .A(n120), .Y(n32) );
  INVX1 U76 ( .A(n6), .Y(n33) );
  INVX1 U77 ( .A(n36), .Y(n34) );
  INVX1 U78 ( .A(n34), .Y(n35) );
  AND2X1 U79 ( .A(A[22]), .B(n59), .Y(n150) );
  INVX1 U80 ( .A(n150), .Y(n36) );
  INVX1 U81 ( .A(n39), .Y(n37) );
  INVX1 U82 ( .A(n37), .Y(n38) );
  AND2X1 U83 ( .A(A[18]), .B(n62), .Y(n165) );
  INVX1 U84 ( .A(n165), .Y(n39) );
  INVX1 U85 ( .A(n42), .Y(n40) );
  INVX1 U86 ( .A(n40), .Y(n41) );
  AND2X1 U87 ( .A(A[14]), .B(n65), .Y(n191) );
  INVX1 U88 ( .A(n191), .Y(n42) );
  INVX1 U89 ( .A(n45), .Y(n43) );
  INVX1 U90 ( .A(n43), .Y(n44) );
  AND2X1 U91 ( .A(n89), .B(n71), .Y(n99) );
  INVX1 U92 ( .A(n99), .Y(n45) );
  INVX1 U93 ( .A(n48), .Y(n46) );
  INVX1 U94 ( .A(n46), .Y(n47) );
  AND2X1 U95 ( .A(A[10]), .B(n68), .Y(n204) );
  INVX1 U96 ( .A(n204), .Y(n48) );
  BUFX2 U97 ( .A(n12), .Y(n49) );
  INVX1 U98 ( .A(n187), .Y(n50) );
  OR2X2 U99 ( .A(n22), .B(n25), .Y(n187) );
  INVX1 U100 ( .A(n53), .Y(n51) );
  INVX1 U101 ( .A(n51), .Y(n52) );
  INVX1 U102 ( .A(n128), .Y(n53) );
  INVX1 U103 ( .A(n146), .Y(n54) );
  INVX1 U104 ( .A(n57), .Y(n55) );
  INVX1 U105 ( .A(n55), .Y(n56) );
  INVX1 U106 ( .A(n134), .Y(n57) );
  INVX1 U107 ( .A(n60), .Y(n58) );
  INVX1 U108 ( .A(n58), .Y(n59) );
  OR2X1 U109 ( .A(n156), .B(n147), .Y(n153) );
  INVX1 U110 ( .A(n153), .Y(n60) );
  INVX1 U111 ( .A(n63), .Y(n61) );
  INVX1 U112 ( .A(n61), .Y(n62) );
  OR2X1 U113 ( .A(n171), .B(n172), .Y(n168) );
  INVX1 U114 ( .A(n168), .Y(n63) );
  INVX1 U115 ( .A(n66), .Y(n64) );
  INVX1 U116 ( .A(n64), .Y(n65) );
  OR2X1 U117 ( .A(n196), .B(n185), .Y(n193) );
  INVX1 U118 ( .A(n193), .Y(n66) );
  INVX1 U119 ( .A(n69), .Y(n67) );
  INVX1 U120 ( .A(n67), .Y(n68) );
  OR2X1 U121 ( .A(n210), .B(n211), .Y(n207) );
  INVX1 U122 ( .A(n207), .Y(n69) );
  INVX1 U123 ( .A(n72), .Y(n70) );
  INVX1 U124 ( .A(n70), .Y(n71) );
  OR2X1 U125 ( .A(n106), .B(n91), .Y(n102) );
  INVX1 U126 ( .A(n102), .Y(n72) );
  INVX1 U127 ( .A(n75), .Y(n73) );
  INVX1 U128 ( .A(n73), .Y(n74) );
  AND2X2 U129 ( .A(n50), .B(n86), .Y(n199) );
  INVX1 U130 ( .A(n199), .Y(n75) );
  INVX1 U131 ( .A(n78), .Y(n76) );
  INVX1 U132 ( .A(n76), .Y(n77) );
  INVX1 U133 ( .A(n107), .Y(n78) );
  INVX1 U134 ( .A(n81), .Y(n79) );
  INVX1 U135 ( .A(n79), .Y(n80) );
  OR2X2 U136 ( .A(n186), .B(n74), .Y(n197) );
  INVX1 U137 ( .A(n197), .Y(n81) );
  INVX1 U138 ( .A(n84), .Y(n82) );
  INVX1 U139 ( .A(n82), .Y(n83) );
  OR2X1 U140 ( .A(n98), .B(n212), .Y(n96) );
  INVX1 U141 ( .A(n96), .Y(n84) );
  INVX1 U142 ( .A(n49), .Y(n85) );
  INVX1 U143 ( .A(n85), .Y(n86) );
  INVX2 U144 ( .A(n121), .Y(SUM[2]) );
  INVX2 U145 ( .A(A[29]), .Y(n125) );
  INVX2 U146 ( .A(A[27]), .Y(n133) );
  INVX2 U147 ( .A(A[25]), .Y(n140) );
  INVX2 U148 ( .A(A[24]), .Y(n149) );
  INVX2 U149 ( .A(A[23]), .Y(n152) );
  INVX2 U150 ( .A(A[22]), .Y(n158) );
  INVX2 U151 ( .A(A[21]), .Y(n159) );
  INVX2 U152 ( .A(A[20]), .Y(n164) );
  INVX2 U153 ( .A(A[19]), .Y(n167) );
  INVX2 U154 ( .A(A[18]), .Y(n174) );
  INVX2 U155 ( .A(A[17]), .Y(n175) );
  INVX2 U156 ( .A(A[13]), .Y(n198) );
  INVX2 U157 ( .A(A[12]), .Y(n200) );
  INVX2 U158 ( .A(A[11]), .Y(n206) );
  INVX2 U159 ( .A(A[7]), .Y(n101) );
  INVX2 U160 ( .A(A[10]), .Y(n215) );
  INVX2 U161 ( .A(n118), .Y(n117) );
  INVX2 U162 ( .A(n124), .Y(n126) );
  INVX2 U163 ( .A(n130), .Y(n136) );
  INVX2 U164 ( .A(n183), .Y(n192) );
  INVX2 U165 ( .A(n184), .Y(n195) );
  INVX2 U166 ( .A(n98), .Y(n97) );
  INVX2 U167 ( .A(n105), .Y(n104) );
  INVX2 U168 ( .A(n91), .Y(n108) );
  INVX2 U169 ( .A(n94), .Y(n113) );
  BUFX2 U170 ( .A(A[6]), .Y(n89) );
  AND2X2 U171 ( .A(A[7]), .B(A[6]), .Y(n213) );
  BUFX2 U172 ( .A(n88), .Y(n91) );
  BUFX2 U173 ( .A(n92), .Y(n93) );
  INVX1 U174 ( .A(n89), .Y(n105) );
  INVX1 U175 ( .A(n141), .Y(n143) );
  INVX1 U176 ( .A(n28), .Y(n162) );
  INVX1 U177 ( .A(n26), .Y(n178) );
  INVX1 U178 ( .A(n32), .Y(n123) );
  XNOR2X1 U179 ( .A(n95), .B(n83), .Y(SUM[9]) );
  XOR2X1 U180 ( .A(n86), .B(n97), .Y(SUM[8]) );
  XNOR2X1 U181 ( .A(n44), .B(n100), .Y(SUM[7]) );
  INVX2 U182 ( .A(n101), .Y(n100) );
  XNOR2X1 U183 ( .A(n103), .B(n104), .Y(SUM[6]) );
  INVX2 U184 ( .A(n71), .Y(n103) );
  INVX2 U185 ( .A(n77), .Y(n106) );
  XOR2X1 U186 ( .A(n77), .B(n108), .Y(SUM[5]) );
  XNOR2X1 U187 ( .A(n110), .B(n111), .Y(SUM[4]) );
  XOR2X1 U188 ( .A(n112), .B(n113), .Y(SUM[3]) );
  XNOR2X1 U189 ( .A(n14), .B(n117), .Y(SUM[30]) );
  INVX2 U190 ( .A(A[30]), .Y(n118) );
  INVX2 U191 ( .A(A[29]), .Y(n119) );
  XNOR2X1 U192 ( .A(n122), .B(n123), .Y(SUM[29]) );
  INVX2 U193 ( .A(n125), .Y(n122) );
  XNOR2X1 U194 ( .A(n93), .B(n126), .Y(SUM[28]) );
  INVX2 U195 ( .A(A[28]), .Y(n124) );
  INVX2 U196 ( .A(A[27]), .Y(n129) );
  XNOR2X1 U197 ( .A(n29), .B(n132), .Y(SUM[27]) );
  INVX2 U198 ( .A(n133), .Y(n132) );
  XNOR2X1 U199 ( .A(n135), .B(n136), .Y(SUM[26]) );
  INVX2 U200 ( .A(A[26]), .Y(n130) );
  INVX2 U201 ( .A(n56), .Y(n135) );
  INVX2 U202 ( .A(A[25]), .Y(n138) );
  XNOR2X1 U203 ( .A(n140), .B(n139), .Y(SUM[25]) );
  XNOR2X1 U204 ( .A(n142), .B(n143), .Y(SUM[24]) );
  INVX2 U205 ( .A(n149), .Y(n142) );
  XNOR2X1 U206 ( .A(n35), .B(n151), .Y(SUM[23]) );
  INVX2 U207 ( .A(n152), .Y(n151) );
  XNOR2X1 U208 ( .A(n154), .B(n155), .Y(SUM[22]) );
  INVX2 U209 ( .A(n59), .Y(n155) );
  INVX2 U210 ( .A(A[21]), .Y(n147) );
  INVX2 U211 ( .A(n157), .Y(n156) );
  INVX2 U212 ( .A(n158), .Y(n154) );
  XNOR2X1 U213 ( .A(n159), .B(n157), .Y(SUM[21]) );
  XNOR2X1 U214 ( .A(n161), .B(n162), .Y(SUM[20]) );
  NAND3X1 U215 ( .A(A[18]), .B(A[19]), .C(A[17]), .Y(n163) );
  INVX2 U216 ( .A(n164), .Y(n161) );
  XNOR2X1 U217 ( .A(n38), .B(n166), .Y(SUM[19]) );
  INVX2 U218 ( .A(n167), .Y(n166) );
  XNOR2X1 U219 ( .A(n169), .B(n170), .Y(SUM[18]) );
  INVX2 U220 ( .A(n62), .Y(n170) );
  INVX2 U221 ( .A(A[17]), .Y(n172) );
  INVX2 U222 ( .A(n173), .Y(n171) );
  INVX2 U223 ( .A(n174), .Y(n169) );
  XNOR2X1 U224 ( .A(n175), .B(n173), .Y(SUM[17]) );
  XNOR2X1 U225 ( .A(n177), .B(n178), .Y(SUM[16]) );
  INVX2 U226 ( .A(n190), .Y(n177) );
  XNOR2X1 U227 ( .A(n41), .B(n192), .Y(SUM[15]) );
  INVX2 U228 ( .A(A[15]), .Y(n183) );
  XNOR2X1 U229 ( .A(n194), .B(n195), .Y(SUM[14]) );
  INVX2 U230 ( .A(A[14]), .Y(n184) );
  INVX2 U231 ( .A(n65), .Y(n194) );
  INVX2 U232 ( .A(A[13]), .Y(n185) );
  INVX2 U233 ( .A(n80), .Y(n196) );
  XNOR2X1 U234 ( .A(n198), .B(n80), .Y(SUM[13]) );
  INVX2 U235 ( .A(A[12]), .Y(n186) );
  XNOR2X1 U236 ( .A(n200), .B(n201), .Y(SUM[12]) );
  INVX2 U237 ( .A(n74), .Y(n201) );
  XNOR2X1 U238 ( .A(n47), .B(n205), .Y(SUM[11]) );
  INVX2 U239 ( .A(n206), .Y(n205) );
  XNOR2X1 U240 ( .A(n208), .B(n209), .Y(SUM[10]) );
  INVX2 U241 ( .A(n68), .Y(n209) );
  INVX2 U242 ( .A(n83), .Y(n211) );
  INVX2 U243 ( .A(n86), .Y(n212) );
  INVX2 U244 ( .A(n111), .Y(n109) );
  INVX2 U245 ( .A(A[8]), .Y(n98) );
  INVX2 U246 ( .A(n215), .Y(n208) );
endmodule


module CacheMemoryController ( clk, reset_b, addr, data, read, write, data_out, 
        transaction_done, l1_l2_mem_addr, l1_l2_mem_data, invalidate_caches, 
        l1_hit, l1_rw, l1_enable, l2_hit, l2_rw, l2_enable, mem_rw, mem_enable
 );
  input [31:0] addr;
  input [31:0] data;
  output [31:0] data_out;
  output [31:0] l1_l2_mem_addr;
  inout [31:0] l1_l2_mem_data;
  input clk, reset_b, read, write, l1_hit, l2_hit;
  output transaction_done, invalidate_caches, l1_rw, l1_enable, l2_rw,
         l2_enable, mem_rw, mem_enable;
  wire   RW, N98, N513, N514, N515, N516, N517, N518, N519, N520, N521, N522,
         N523, N524, N525, N526, N527, N528, N529, N530, N531, N532, N533,
         N534, N535, N536, N537, N538, N539, N540, N541, N542, N543, N544,
         N548, N549, N550, N551, N552, N553, N554, N555, N556, N560, N561,
         N562, N563, N564, N565, N566, N567, n186, n191, n247, n248, n249,
         n252, n253, n254, n255, n259, n260, n262, n264, n266, n268, n270,
         n272, n274, n276, n278, n280, n282, n284, n286, n288, n290, n292,
         n294, n296, n298, n300, n302, n304, n306, n307, n308, n309, n310,
         n311, n312, n313, n314, n315, n316, n317, n318, n320, n321, n322,
         n323, n324, n325, n326, n327, n328, n331, n332, n335, n336, n338,
         n340, n341, n343, n344, n345, n346, n347, n348, n349, n350, n351,
         n352, n353, n354, n355, n356, n357, n358, n359, n360, n361, n362,
         n363, n364, n365, n366, n367, n368, n369, n370, n371, n372, n373,
         n374, n375, n376, n377, n378, n379, n381, n383, n384, n385, n388,
         n390, n392, n393, n394, n395, n397, n398, n400, n401, n402, n403,
         n404, n405, n406, n407, n408, n409, n410, n411, n412, n413, n516,
         n518, n520, n522, n524, n526, n528, n530, n532, n534, n536, n538,
         n540, n542, n544, n546, n548, n550, n552, n554, n556, n558, n560,
         n562, n564, n566, n568, n570, n572, n574, n576, n578, n579, n580,
         n581, n582, n583, n584, n585, n586, n587, n589, n591, n593, n594,
         n595, n596, n597, n599, n600, n601, n602, n603, n605, n606, n607,
         n608, n610, n612, n613, n614, n615, n616, n618, n619, n620, n621,
         n623, n624, n625, n626, n627, n628, n629, n630, n631, n632, n633,
         n635, n636, n637, n638, n641, n643, n677, n678, n680, n682, n684,
         n686, n688, n690, n692, n694, n696, n698, n700, n702, n704, n706,
         n708, n710, n712, n714, n716, n718, n720, n722, n724, n726, n728,
         n730, n732, n734, n736, n738, n741, n742, n743, n744, n745, n746,
         n747, n748, n749, n750, n751, n752, n753, n754, n755, n756, n757,
         n758, n759, n760, n761, n762, n763, n764, n765, n766, n767, n768,
         n769, n770, n771, n772, n773, n774, n775, n776, n777, n778, n779,
         n780, n781, n782, n783, n784, n785, n786, n787, n788, n789, n790,
         n791, n792, n793, n794, n795, n796, n797, n798, n799, n800, n801,
         n802, n803, n804, n805, n806, n807, n808, n809, n810, n811, n812,
         n813, n814, n815, n816, n817, n818, n819, n820, n821, n822, n823,
         n824, n825, n826, n827, n828, n829, n830, n831, n832, n833, n834,
         n835, n836, n837, n838, n839, n840, n841, n842, n843, n844, n845,
         n846, n847, n848, n849, n850, n851, n852, n853, n854, n855, n856,
         n857, n858, n859, n860, n861, n862, n863, n864, n865, n866, n867,
         n868, n869, n870, n871, n872, n873, n874, n875, n881, n885, n886,
         n887, n888, n889, n890, n891, n892, n893, n894, n895, n896, n897,
         n898, n899, n900, n901, n902, n903, n904, n905, n906, n907, n908,
         n909, n910, n911, n915, n916, n917, n918, n919, n920, n921, n922,
         n923, n924, n925, n926, n927, n928, n929, n930, n931, n932, n933,
         n934, n935, n936, n937, n938, n939, n940, n941, n942, n943, n944,
         n945, n946, n947, n948, n949, n950, n951, n952, n953, n954, n955,
         n956, n957, n958, n959, n960, n961, n962, n963, n964, n965, n966,
         n967, n968, n969, n970, n971, n972, n973, n974, n975, n976, n977,
         n978, n979, n980, n1082, n1085, n1086, n1087, n1088, n1089, n1090,
         n1091, n1092, n1093, n1094, n1095, n1096, n1097, n1098, n1099, n1100,
         n1101, n1102, n1103, n1104, n1105, n1106, n1107, n1108, n1109, n1110,
         n1111, n1112, n1113, n1114, n1115, n1116, n1117, n1118, n1119, n1120,
         n1121, n1122, n1123, n1124, n1125, n1126, n1127, n1128, n1129, n1130,
         n1131, n1132, n1133, n1134, n1135, n1136, n1137, n1138, n1139, n1140,
         n1141, n1142, n1143, n1144, n1145, n1146, n1147, n1148, n1149, n1150,
         n1151, n1152, n1153, n1154, n1155, n1156, n1157, n1158, n1159, n1160,
         n1161, n1162, n1163, n1164, n1165, n1166, n1167, n1168, n1169, n1170,
         n1171, n1172, n1173, n1174, n1175, n1176, n1177, n1178, n1179, n1180,
         n1181, n1182, n1183, n1184, n1185, n1186, n1187, n1188, n1189, n1190,
         n1191, n1192, n1193, n1194, n1195, n1196, n1197, n1198, n1199, n1200,
         n1201, n1202, n1203, n1204, n1205, n1206, n1207, n1208, n1209, n1210,
         n1211, n1212, n1213, n1214, n1215, n1216, n1217, n1218, n1219, n1220,
         n1221, n1222, n1223, n1224, n1225, n1226, n1227, n1228, n1229, n1230,
         n1231, n1232, n1233, n1234, n1235, n1236, n1237, n1238, n1239, n1240,
         n1241, n1242, n1243, n1244, n1245, n1246, n1247, n1248, n1249, n1250,
         n1251, n1252, n1253, n1254, n1255, n1256, n1257, n1258, n1259, n1260,
         n1261, n1262, n1263, n1264, n1265, n1266, n1267, n1268, n1269, n1270,
         n1271, n1272, n1273, n1274, n1275, n1276, n1277, n1278, n1279, n1280,
         n1281, n1282, n1283, n1284, n1285, n1286, n1287, n1288, n1289, n1290,
         n1291, n1292, n1293, n1294, n1295, n1296, n1297, n1298, n1299, n1300,
         n1301, n1302, n1303, n1304, n1305, n1306, n1307, n1308, n1309, n1310,
         n1311, n1312, n1313, n1314, n1315, n1316, n1317, n1318, n1319, n1320,
         n1321, n1322, n1323, n1324, n1325, n1326, n1327, n1328, n1329, n1330,
         n1331, n1332, n1333, n1334, n1335, n1336, n1337, n1338, n1339, n1340,
         n1341, n1342, n1343, n1344, n1345, n1346, n1347, n1348, n1349, n1350,
         n1351, n1352, n1353, n1354, n1355, n1356, n1357, n1358, n1359, n1360,
         n1361, n1362, n1363, n1364, n1365, n1366, n1367, n1368, n1369, n1370,
         n1371, n1372, n1373, n1374, n1375, n1376, n1377, n1378, n1379, n1380,
         n1381, n1382, n1383, n1384, n1385, n1386, n1387, n1388, n1389, n1390,
         n1391, n1392, n1393, n1394, n1395, n1396, n1397, n1398, n1399, n1400,
         n1401, n1402, n1403, n1404, n1405, n1406, n1407, n1408, n1409, n1410,
         n1411, n1412, n1413, n1414, n1415, n1416, n1417, n1418, n1419, n1420,
         n1421, n1422, n1423, n1424, n1425, n1426, n1427, n1428, n1429, n1430,
         n1431, n1432, n1433, n1434, n1435, n1436, n1437, n1438, n1439, n1440,
         n1441, n1442, n1443, n1444, n1445, n1446, n1447, n1448, n1449, n1450,
         n1451, n1452, n1453, n1454, n1455, n1456, n1457, n1458, n1459, n1460,
         n1461, n1462, n1463, n1464, n1465, n1466, n1467, n1468, n1469, n1470,
         n1471, n1472, n1473, n1474, n1475, n1476, n1477, n1478, n1479, n1480,
         n1481, n1482, n1483, n1484, n1485, n1486, n1487, n1488, n1489, n1490,
         n1491, n1492, n1493, n1494, n1495, n1496, n1497, n1498, n1499, n1500,
         n1501, n1502, n1503, n1504, n1505, n1506, n1507, n1508, n1509, n1510,
         n1511, n1512, n1513, n1514, n1515, n1516, n1517, n1518, n1519, n1520,
         n1521, n1522, n1523, n1524, n1525, n1526, n1527, n1528, n1529, n1530,
         n1531, n1532, n1533, n1534, n1535, n1536, n1537, n1538, n1539, n1540,
         n1541, n1542, n1543, n1544, n1545, n1546, n1547, n1548, n1549, n1550,
         n1551, n1552, n1553, n1554, n1555, n1556, n1557, n1558, n1559, n1560,
         n1561, n1562, n1563, n1564, n1565, n1566, n1567, n1568, n1569, n1570,
         n1571, n1572, n1573, n1574, n1575, n1576, n1577, n1578, n1579, n1580,
         n1581, n1582, n1583, n1584, n1585, n1586, n1587, n1588, n1589, n1590,
         n1591, n1592, n1593, n1594, n1595, n1596, n1597, n1598, n1599, n1600,
         n1601, n1602, n1603, n1604, n1605, n1606, n1607, n1608, n1609, n1610,
         n1611, n1612, n1613, n1614, n1615, n1616, n1617, n1618, n1619, n1620,
         n1621, n1622, n1623, n1624, n1625, n1626, n1627, n1628, n1629, n1630,
         n1631, n1632, n1633, n1634, n1635, n1636, n1637, n1638, n1639, n1640,
         n1641, n1642, n1643, n1644, n1645, n1646, n1647, n1648, n1649, n1650,
         n1651, n1652, n1653, n1654, n1655, n1656, n1657, n1658, n1659, n1660,
         n1661, n1662, n1663, n1664, n1665, n1666, n1667, n1668, n1669, n1670,
         n1671, n1672, n1673, n1674, n1675, n1676, n1677, n1678, n1679, n1680,
         n1681, n1682, n1683, n1684, n1685, n1686, n1687, n1688, n1689, n1690,
         n1691, n1692, n1693, n1694, n1695, n1696, n1697, n1698, n1699, n1700,
         n1701, n1702, n1703, n1704, n1705, n1706, n1707, n1708, n1709, n1710,
         n1711, n1712, n1713, n1714, n1715, n1716, n1717, n1718, n1719, n1720,
         n1721, n1722, n1723, n1724, n1725, n1726, n1727, n1728, n1729, n1730,
         n1731, n1732, n1733, n1734, n1735, n1736, n1737, n1738, n1739, n1740,
         n1741, n1742, n1743, n1744, n1745, n1746, n1747, n1748, n1749, n1750,
         n1751, n1752, n1753, n1754, n1755, n1756, n1757, n1758, n1759, n1760,
         n1761, n1762, n1763, n1764, n1765, n1766, n1767, n1768, n1769, n1770,
         n1771, n1772, n1773, n1774, n1775, n1776, n1777, n1778, n1779, n1780,
         n1781, n1782, n1783, n1784, n1785, n1786, n1787, n1788, n1789, n1790,
         n1791, n1792, n1793, n1794, n1795, n1796, n1797, n1798, n1799, n1800,
         n1801, n1802, n1803, n1804, n1805, n1806, n1807, n1808, n1809, n1810,
         n1811, n1812, n1813, n1814, n1815, n1816, n1817, n1818, n1819, n1820,
         n1821, n1822, n1823, n1824, n1825, n1826, n1827, n1828, n1829, n1830,
         n1831, n1832, n1833, n1834, n1835, n1836, n1837, n1838, n1839, n1840,
         n1841, n1842, n1843, n1844, n1845, n1846, n1847, n1848, n1849, n1850,
         n1851, n1852, n1853, n1854, n1855, n1856, n1857, n1858, n1859, n1860,
         n1861, n1862, n1863, n1864, n1865, n1866, n1867, n1868, n1869, n1870,
         n1871, n1872, n1873, n1874, n1875, n1876, n1877, n1878, n1879, n1880,
         n1881, n1882, n1883, n1884, n1885, n1886, n1887, n1888, n1889, n1890,
         n1891, n1892, n1893, n1894, n1895, n1896, n1897, n1898, n1899, n1900,
         n1901, n1902, n1903, n1904, n1905, n1906, n1907, n1908, n1909, n1910,
         n1911, n1912, n1913, n1914, n1915, n1916, n1917, n1918, n1919, n1920,
         n1921, n1922, n1923, n1924, n1925, n1926, n1927, n1928, n1929, n1930,
         n1931, n1932, n1933, n1934, n1935, n1936, n1937, n1938, n1939, n1940,
         n1941, n1942, n1943, n1944, n1945, n1946, n1947, n1948, n1949, n1950,
         n1951, n1952, n1953, n1954, n1955, n1956, n1957, n1958, n1959, n1960,
         n1961, n1962, n1963, n1964, n1965, n1966, n1967, n1968, n1969, n1970,
         n1971, n1972, n1973, n1974, n1975, n1976, n1977, n1978, n1979, n1980,
         n1981, n1982, n1983, n1984, n1985, n1986, n1987, n1988, n1989, n1990,
         n1991, n1992, n1993, n1994, n1995, n1996, n1997, n1998, n1999, n2000,
         n2001, n2002, n2003, n2004, n2005, n2006, n2007, n2008, n2009, n2010,
         n2011, n2012, n2013, n2014, n2015, n2016, n2017, n2018, n2019, n2020,
         n2021, n2022, n2023, n2024, n2025, n2026, n2027, n2028, n2029, n2030,
         n2031, n2032, n2033, n2034, n2035, n2036, n2037, n2038, n2039, n2040,
         n2041, n2042, n2043, n2044, n2045, n2046, n2047, n2048, n2049, n2050,
         n2051, n2052, n2053, n2054, n2055, n2056, n2057, n2058, n2059, n2060,
         n2061, n2062, n2063, n2064, n2065, n2066, n2067, n2068, n2069, n2070,
         n2071, n2072, n2073, n2074, n2075, n2076, n2077, n2078, n2079, n2080,
         n2081, n2082, n2083, n2084, n2085, n2086, n2087, n2088, n2089, n2090,
         n2091, n2092, n2093, n2094, n2095, n2096, n2097, n2098, n2099, n2100,
         n2101, n2102, n2103, n2104, n2105, n2106, n2107, n2108, n2109, n2110,
         n2111, n2112, n2113, n2114, n2115, n2116, n2117, n2118, n2119, n2120,
         n2121, n2122, n2123, n2124, n2125, n2126, n2127, n2128, n2129, n2130,
         n2131, n2132, n2133, n2134, n2135, n2136, n2137, n2138, n2139, n2140,
         n2141, n2142, n2143, n2144, n2145, n2146, n2147, n2148, n2149, n2150,
         n2151, n2152, n2153, n2154, n2155, n2156, n2157, n2158, n2159, n2160,
         n2161, n2162, n2163, n2164, n2165, n2166, n2167, n2168, n2169, n2170,
         n2171, n2172, n2173, n2174, n2175, n2176, n2177, n2178, n2179, n2180,
         n2181, n2182, n2183, n2184, n2185, n2186, n2187, n2188, n2189, n2190,
         n2191, n2192, n2193, n2194, n2195, n2196, n2197, n2198, n2199, n2200,
         n2201, n2202, n2203, n2204, n2205, n2206, n2207, n2208, n2209, n2210,
         n2211, n2212, n2213, n2214, n2215, n2216, n2217, n2218, n2219, n2220,
         n2221, n2222, n2223, n2224, n2225, n2226, n2227, n2228, n2229, n2230,
         n2231, n2232, n2233, n2234, n2235, n2236, n2237, n2238, n2239, n2240,
         n2241, n2242, n2243, n2244, n2245, n2246, n2247, n2248, n2249, n2250,
         n2251, n2252, n2253, n2254, n2255, n2256, n2257, n2258, n2259, n2260,
         n2261, n2262, n2263, n2264, n2265, n2266, n2267, n2268, n2269, n2270,
         n2271, n2272, n2273, n2274, n2275, n2276, n2277, n2278, n2279, n2280,
         n2281, n2282, n2283, n2284, n2285, n2286, n2287, n2288, n2289;
  wire   [3:0] STATE;
  wire   [31:0] addr_buffer;
  wire   [31:0] MEM_ACCESS_COUNTER;
  wire   [31:0] L1_HIT_COUNTER;
  wire   [31:0] L1_MISS_COUNTER;
  wire   [31:0] L2_HIT_COUNTER;
  wire   [31:0] L2_MISS_COUNTER;
  wire   [31:0] CYCLE_COUNTER;
  wire   [31:0] data_buffer;
  wire   [7:0] remaining_l1_writes;
  wire   [7:0] remaining_l2_writes;
  wire   [31:0] start_write_addr;
  wire   [31:0] l1_l2_mem_data_buffer;
  tri   [31:0] l1_l2_mem_data;
  assign invalidate_caches = 1'b0;

  DFFPOSX1 \STATE_reg[0]  ( .D(n1088), .CLK(clk), .Q(STATE[0]) );
  DFFPOSX1 \STATE_reg[1]  ( .D(n1087), .CLK(clk), .Q(STATE[1]) );
  DFFPOSX1 \STATE_reg[2]  ( .D(n1086), .CLK(clk), .Q(STATE[2]) );
  DFFPOSX1 \STATE_reg[3]  ( .D(n1085), .CLK(clk), .Q(STATE[3]) );
  DFFPOSX1 \remaining_l2_writes_reg[1]  ( .D(n2208), .CLK(clk), .Q(
        remaining_l2_writes[1]) );
  DFFPOSX1 \remaining_l2_writes_reg[0]  ( .D(n2207), .CLK(clk), .Q(
        remaining_l2_writes[0]) );
  DFFPOSX1 \remaining_l2_writes_reg[2]  ( .D(n1082), .CLK(clk), .Q(
        remaining_l2_writes[2]) );
  DFFPOSX1 \remaining_l2_writes_reg[3]  ( .D(n2206), .CLK(clk), .Q(
        remaining_l2_writes[3]) );
  DFFPOSX1 \remaining_l2_writes_reg[4]  ( .D(n2205), .CLK(clk), .Q(
        remaining_l2_writes[4]) );
  DFFPOSX1 \remaining_l2_writes_reg[5]  ( .D(n2204), .CLK(clk), .Q(
        remaining_l2_writes[5]) );
  DFFPOSX1 \remaining_l2_writes_reg[6]  ( .D(n2203), .CLK(clk), .Q(
        remaining_l2_writes[6]) );
  DFFPOSX1 \remaining_l2_writes_reg[7]  ( .D(n2202), .CLK(clk), .Q(
        remaining_l2_writes[7]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[31]  ( .D(n2012), .CLK(clk), .Q(
        L2_MISS_COUNTER[31]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[0]  ( .D(n2136), .CLK(clk), .Q(
        L2_MISS_COUNTER[0]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[1]  ( .D(n2132), .CLK(clk), .Q(
        L2_MISS_COUNTER[1]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[2]  ( .D(n2128), .CLK(clk), .Q(
        L2_MISS_COUNTER[2]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[3]  ( .D(n2124), .CLK(clk), .Q(
        L2_MISS_COUNTER[3]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[4]  ( .D(n2120), .CLK(clk), .Q(
        L2_MISS_COUNTER[4]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[5]  ( .D(n2116), .CLK(clk), .Q(
        L2_MISS_COUNTER[5]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[6]  ( .D(n2112), .CLK(clk), .Q(
        L2_MISS_COUNTER[6]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[7]  ( .D(n2108), .CLK(clk), .Q(
        L2_MISS_COUNTER[7]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[8]  ( .D(n2104), .CLK(clk), .Q(
        L2_MISS_COUNTER[8]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[9]  ( .D(n2100), .CLK(clk), .Q(
        L2_MISS_COUNTER[9]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[10]  ( .D(n2096), .CLK(clk), .Q(
        L2_MISS_COUNTER[10]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[11]  ( .D(n2092), .CLK(clk), .Q(
        L2_MISS_COUNTER[11]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[12]  ( .D(n2088), .CLK(clk), .Q(
        L2_MISS_COUNTER[12]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[13]  ( .D(n2084), .CLK(clk), .Q(
        L2_MISS_COUNTER[13]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[14]  ( .D(n2080), .CLK(clk), .Q(
        L2_MISS_COUNTER[14]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[15]  ( .D(n2076), .CLK(clk), .Q(
        L2_MISS_COUNTER[15]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[16]  ( .D(n2072), .CLK(clk), .Q(
        L2_MISS_COUNTER[16]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[17]  ( .D(n2068), .CLK(clk), .Q(
        L2_MISS_COUNTER[17]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[18]  ( .D(n2064), .CLK(clk), .Q(
        L2_MISS_COUNTER[18]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[19]  ( .D(n2060), .CLK(clk), .Q(
        L2_MISS_COUNTER[19]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[20]  ( .D(n2056), .CLK(clk), .Q(
        L2_MISS_COUNTER[20]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[21]  ( .D(n2052), .CLK(clk), .Q(
        L2_MISS_COUNTER[21]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[22]  ( .D(n2048), .CLK(clk), .Q(
        L2_MISS_COUNTER[22]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[23]  ( .D(n2044), .CLK(clk), .Q(
        L2_MISS_COUNTER[23]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[24]  ( .D(n2040), .CLK(clk), .Q(
        L2_MISS_COUNTER[24]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[25]  ( .D(n2036), .CLK(clk), .Q(
        L2_MISS_COUNTER[25]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[26]  ( .D(n2032), .CLK(clk), .Q(
        L2_MISS_COUNTER[26]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[27]  ( .D(n2028), .CLK(clk), .Q(
        L2_MISS_COUNTER[27]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[28]  ( .D(n2024), .CLK(clk), .Q(
        L2_MISS_COUNTER[28]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[29]  ( .D(n2020), .CLK(clk), .Q(
        L2_MISS_COUNTER[29]) );
  DFFPOSX1 \L2_MISS_COUNTER_reg[30]  ( .D(n2016), .CLK(clk), .Q(
        L2_MISS_COUNTER[30]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[31]  ( .D(n2013), .CLK(clk), .Q(
        CYCLE_COUNTER[31]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[30]  ( .D(n2017), .CLK(clk), .Q(
        CYCLE_COUNTER[30]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[29]  ( .D(n2021), .CLK(clk), .Q(
        CYCLE_COUNTER[29]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[0]  ( .D(n2137), .CLK(clk), .Q(CYCLE_COUNTER[0])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[1]  ( .D(n2133), .CLK(clk), .Q(CYCLE_COUNTER[1])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[2]  ( .D(n2129), .CLK(clk), .Q(CYCLE_COUNTER[2])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[3]  ( .D(n2125), .CLK(clk), .Q(CYCLE_COUNTER[3])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[4]  ( .D(n2121), .CLK(clk), .Q(CYCLE_COUNTER[4])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[5]  ( .D(n2117), .CLK(clk), .Q(CYCLE_COUNTER[5])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[6]  ( .D(n2113), .CLK(clk), .Q(CYCLE_COUNTER[6])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[7]  ( .D(n2109), .CLK(clk), .Q(CYCLE_COUNTER[7])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[8]  ( .D(n2105), .CLK(clk), .Q(CYCLE_COUNTER[8])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[9]  ( .D(n2101), .CLK(clk), .Q(CYCLE_COUNTER[9])
         );
  DFFPOSX1 \CYCLE_COUNTER_reg[10]  ( .D(n2097), .CLK(clk), .Q(
        CYCLE_COUNTER[10]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[11]  ( .D(n2093), .CLK(clk), .Q(
        CYCLE_COUNTER[11]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[12]  ( .D(n2089), .CLK(clk), .Q(
        CYCLE_COUNTER[12]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[13]  ( .D(n2085), .CLK(clk), .Q(
        CYCLE_COUNTER[13]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[14]  ( .D(n2081), .CLK(clk), .Q(
        CYCLE_COUNTER[14]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[15]  ( .D(n2077), .CLK(clk), .Q(
        CYCLE_COUNTER[15]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[16]  ( .D(n2073), .CLK(clk), .Q(
        CYCLE_COUNTER[16]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[17]  ( .D(n2069), .CLK(clk), .Q(
        CYCLE_COUNTER[17]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[18]  ( .D(n2065), .CLK(clk), .Q(
        CYCLE_COUNTER[18]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[19]  ( .D(n2061), .CLK(clk), .Q(
        CYCLE_COUNTER[19]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[20]  ( .D(n2057), .CLK(clk), .Q(
        CYCLE_COUNTER[20]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[21]  ( .D(n2053), .CLK(clk), .Q(
        CYCLE_COUNTER[21]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[22]  ( .D(n2049), .CLK(clk), .Q(
        CYCLE_COUNTER[22]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[23]  ( .D(n2045), .CLK(clk), .Q(
        CYCLE_COUNTER[23]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[24]  ( .D(n2041), .CLK(clk), .Q(
        CYCLE_COUNTER[24]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[25]  ( .D(n2037), .CLK(clk), .Q(
        CYCLE_COUNTER[25]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[26]  ( .D(n2033), .CLK(clk), .Q(
        CYCLE_COUNTER[26]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[27]  ( .D(n2029), .CLK(clk), .Q(
        CYCLE_COUNTER[27]) );
  DFFPOSX1 \CYCLE_COUNTER_reg[28]  ( .D(n2025), .CLK(clk), .Q(
        CYCLE_COUNTER[28]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[31]  ( .D(n2015), .CLK(clk), .Q(
        L2_HIT_COUNTER[31]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[0]  ( .D(n2139), .CLK(clk), .Q(
        L2_HIT_COUNTER[0]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[1]  ( .D(n2135), .CLK(clk), .Q(
        L2_HIT_COUNTER[1]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[2]  ( .D(n2131), .CLK(clk), .Q(
        L2_HIT_COUNTER[2]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[3]  ( .D(n2127), .CLK(clk), .Q(
        L2_HIT_COUNTER[3]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[4]  ( .D(n2123), .CLK(clk), .Q(
        L2_HIT_COUNTER[4]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[5]  ( .D(n2119), .CLK(clk), .Q(
        L2_HIT_COUNTER[5]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[6]  ( .D(n2115), .CLK(clk), .Q(
        L2_HIT_COUNTER[6]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[7]  ( .D(n2111), .CLK(clk), .Q(
        L2_HIT_COUNTER[7]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[8]  ( .D(n2107), .CLK(clk), .Q(
        L2_HIT_COUNTER[8]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[9]  ( .D(n2103), .CLK(clk), .Q(
        L2_HIT_COUNTER[9]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[10]  ( .D(n2099), .CLK(clk), .Q(
        L2_HIT_COUNTER[10]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[11]  ( .D(n2095), .CLK(clk), .Q(
        L2_HIT_COUNTER[11]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[12]  ( .D(n2091), .CLK(clk), .Q(
        L2_HIT_COUNTER[12]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[13]  ( .D(n2087), .CLK(clk), .Q(
        L2_HIT_COUNTER[13]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[14]  ( .D(n2083), .CLK(clk), .Q(
        L2_HIT_COUNTER[14]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[15]  ( .D(n2079), .CLK(clk), .Q(
        L2_HIT_COUNTER[15]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[16]  ( .D(n2075), .CLK(clk), .Q(
        L2_HIT_COUNTER[16]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[17]  ( .D(n2071), .CLK(clk), .Q(
        L2_HIT_COUNTER[17]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[18]  ( .D(n2067), .CLK(clk), .Q(
        L2_HIT_COUNTER[18]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[19]  ( .D(n2063), .CLK(clk), .Q(
        L2_HIT_COUNTER[19]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[20]  ( .D(n2059), .CLK(clk), .Q(
        L2_HIT_COUNTER[20]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[21]  ( .D(n2055), .CLK(clk), .Q(
        L2_HIT_COUNTER[21]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[22]  ( .D(n2051), .CLK(clk), .Q(
        L2_HIT_COUNTER[22]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[23]  ( .D(n2047), .CLK(clk), .Q(
        L2_HIT_COUNTER[23]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[24]  ( .D(n2043), .CLK(clk), .Q(
        L2_HIT_COUNTER[24]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[25]  ( .D(n2039), .CLK(clk), .Q(
        L2_HIT_COUNTER[25]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[26]  ( .D(n2035), .CLK(clk), .Q(
        L2_HIT_COUNTER[26]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[27]  ( .D(n2031), .CLK(clk), .Q(
        L2_HIT_COUNTER[27]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[28]  ( .D(n2027), .CLK(clk), .Q(
        L2_HIT_COUNTER[28]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[29]  ( .D(n2023), .CLK(clk), .Q(
        L2_HIT_COUNTER[29]) );
  DFFPOSX1 \L2_HIT_COUNTER_reg[30]  ( .D(n2019), .CLK(clk), .Q(
        L2_HIT_COUNTER[30]) );
  DFFPOSX1 RW_reg ( .D(n980), .CLK(clk), .Q(RW) );
  DFFPOSX1 mem_enable_reg ( .D(n979), .CLK(clk), .Q(mem_enable) );
  DFFPOSX1 mem_rw_reg ( .D(n978), .CLK(clk), .Q(mem_rw) );
  DFFPOSX1 l2_rw_reg ( .D(n977), .CLK(clk), .Q(l2_rw) );
  DFFPOSX1 \data_buffer_reg[31]  ( .D(n976), .CLK(clk), .Q(data_buffer[31]) );
  DFFPOSX1 \data_buffer_reg[30]  ( .D(n975), .CLK(clk), .Q(data_buffer[30]) );
  DFFPOSX1 \data_buffer_reg[29]  ( .D(n974), .CLK(clk), .Q(data_buffer[29]) );
  DFFPOSX1 \data_buffer_reg[28]  ( .D(n973), .CLK(clk), .Q(data_buffer[28]) );
  DFFPOSX1 \data_buffer_reg[27]  ( .D(n972), .CLK(clk), .Q(data_buffer[27]) );
  DFFPOSX1 \data_buffer_reg[26]  ( .D(n971), .CLK(clk), .Q(data_buffer[26]) );
  DFFPOSX1 \data_buffer_reg[25]  ( .D(n970), .CLK(clk), .Q(data_buffer[25]) );
  DFFPOSX1 \data_buffer_reg[24]  ( .D(n969), .CLK(clk), .Q(data_buffer[24]) );
  DFFPOSX1 \data_buffer_reg[23]  ( .D(n968), .CLK(clk), .Q(data_buffer[23]) );
  DFFPOSX1 \data_buffer_reg[22]  ( .D(n967), .CLK(clk), .Q(data_buffer[22]) );
  DFFPOSX1 \data_buffer_reg[21]  ( .D(n966), .CLK(clk), .Q(data_buffer[21]) );
  DFFPOSX1 \data_buffer_reg[20]  ( .D(n965), .CLK(clk), .Q(data_buffer[20]) );
  DFFPOSX1 \data_buffer_reg[19]  ( .D(n964), .CLK(clk), .Q(data_buffer[19]) );
  DFFPOSX1 \data_buffer_reg[18]  ( .D(n963), .CLK(clk), .Q(data_buffer[18]) );
  DFFPOSX1 \data_buffer_reg[17]  ( .D(n962), .CLK(clk), .Q(data_buffer[17]) );
  DFFPOSX1 \data_buffer_reg[16]  ( .D(n961), .CLK(clk), .Q(data_buffer[16]) );
  DFFPOSX1 \data_buffer_reg[15]  ( .D(n960), .CLK(clk), .Q(data_buffer[15]) );
  DFFPOSX1 \data_buffer_reg[14]  ( .D(n959), .CLK(clk), .Q(data_buffer[14]) );
  DFFPOSX1 \data_buffer_reg[13]  ( .D(n958), .CLK(clk), .Q(data_buffer[13]) );
  DFFPOSX1 \data_buffer_reg[12]  ( .D(n957), .CLK(clk), .Q(data_buffer[12]) );
  DFFPOSX1 \data_buffer_reg[11]  ( .D(n956), .CLK(clk), .Q(data_buffer[11]) );
  DFFPOSX1 \data_buffer_reg[10]  ( .D(n955), .CLK(clk), .Q(data_buffer[10]) );
  DFFPOSX1 \data_buffer_reg[9]  ( .D(n954), .CLK(clk), .Q(data_buffer[9]) );
  DFFPOSX1 \data_buffer_reg[8]  ( .D(n953), .CLK(clk), .Q(data_buffer[8]) );
  DFFPOSX1 \data_buffer_reg[7]  ( .D(n952), .CLK(clk), .Q(data_buffer[7]) );
  DFFPOSX1 \data_buffer_reg[6]  ( .D(n951), .CLK(clk), .Q(data_buffer[6]) );
  DFFPOSX1 \data_buffer_reg[5]  ( .D(n950), .CLK(clk), .Q(data_buffer[5]) );
  DFFPOSX1 \data_buffer_reg[4]  ( .D(n949), .CLK(clk), .Q(data_buffer[4]) );
  DFFPOSX1 \data_buffer_reg[3]  ( .D(n948), .CLK(clk), .Q(data_buffer[3]) );
  DFFPOSX1 \data_buffer_reg[2]  ( .D(n947), .CLK(clk), .Q(data_buffer[2]) );
  DFFPOSX1 \data_buffer_reg[1]  ( .D(n946), .CLK(clk), .Q(data_buffer[1]) );
  DFFPOSX1 \data_buffer_reg[0]  ( .D(n945), .CLK(clk), .Q(data_buffer[0]) );
  DFFPOSX1 \addr_buffer_reg[31]  ( .D(n944), .CLK(clk), .Q(addr_buffer[31]) );
  DFFPOSX1 \addr_buffer_reg[30]  ( .D(n943), .CLK(clk), .Q(addr_buffer[30]) );
  DFFPOSX1 \addr_buffer_reg[29]  ( .D(n942), .CLK(clk), .Q(addr_buffer[29]) );
  DFFPOSX1 \addr_buffer_reg[28]  ( .D(n941), .CLK(clk), .Q(addr_buffer[28]) );
  DFFPOSX1 \addr_buffer_reg[27]  ( .D(n940), .CLK(clk), .Q(addr_buffer[27]) );
  DFFPOSX1 \addr_buffer_reg[26]  ( .D(n939), .CLK(clk), .Q(addr_buffer[26]) );
  DFFPOSX1 \addr_buffer_reg[25]  ( .D(n938), .CLK(clk), .Q(addr_buffer[25]) );
  DFFPOSX1 \addr_buffer_reg[24]  ( .D(n937), .CLK(clk), .Q(addr_buffer[24]) );
  DFFPOSX1 \addr_buffer_reg[23]  ( .D(n936), .CLK(clk), .Q(addr_buffer[23]) );
  DFFPOSX1 \addr_buffer_reg[22]  ( .D(n935), .CLK(clk), .Q(addr_buffer[22]) );
  DFFPOSX1 \addr_buffer_reg[21]  ( .D(n934), .CLK(clk), .Q(addr_buffer[21]) );
  DFFPOSX1 \addr_buffer_reg[20]  ( .D(n933), .CLK(clk), .Q(addr_buffer[20]) );
  DFFPOSX1 \addr_buffer_reg[19]  ( .D(n932), .CLK(clk), .Q(addr_buffer[19]) );
  DFFPOSX1 \addr_buffer_reg[18]  ( .D(n931), .CLK(clk), .Q(addr_buffer[18]) );
  DFFPOSX1 \addr_buffer_reg[17]  ( .D(n930), .CLK(clk), .Q(addr_buffer[17]) );
  DFFPOSX1 \addr_buffer_reg[16]  ( .D(n929), .CLK(clk), .Q(addr_buffer[16]) );
  DFFPOSX1 \addr_buffer_reg[15]  ( .D(n928), .CLK(clk), .Q(addr_buffer[15]) );
  DFFPOSX1 \addr_buffer_reg[14]  ( .D(n927), .CLK(clk), .Q(addr_buffer[14]) );
  DFFPOSX1 \addr_buffer_reg[13]  ( .D(n926), .CLK(clk), .Q(addr_buffer[13]) );
  DFFPOSX1 \addr_buffer_reg[12]  ( .D(n925), .CLK(clk), .Q(addr_buffer[12]) );
  DFFPOSX1 \addr_buffer_reg[11]  ( .D(n924), .CLK(clk), .Q(addr_buffer[11]) );
  DFFPOSX1 \addr_buffer_reg[10]  ( .D(n923), .CLK(clk), .Q(addr_buffer[10]) );
  DFFPOSX1 \addr_buffer_reg[9]  ( .D(n922), .CLK(clk), .Q(addr_buffer[9]) );
  DFFPOSX1 \addr_buffer_reg[8]  ( .D(n921), .CLK(clk), .Q(addr_buffer[8]) );
  DFFPOSX1 \addr_buffer_reg[7]  ( .D(n920), .CLK(clk), .Q(addr_buffer[7]) );
  DFFPOSX1 \addr_buffer_reg[6]  ( .D(n919), .CLK(clk), .Q(addr_buffer[6]) );
  DFFPOSX1 \addr_buffer_reg[5]  ( .D(n918), .CLK(clk), .Q(addr_buffer[5]) );
  DFFPOSX1 \addr_buffer_reg[4]  ( .D(n917), .CLK(clk), .Q(addr_buffer[4]) );
  DFFPOSX1 \addr_buffer_reg[3]  ( .D(n916), .CLK(clk), .Q(addr_buffer[3]) );
  DFFPOSX1 \start_write_addr_reg[3]  ( .D(n915), .CLK(clk), .Q(
        start_write_addr[3]) );
  DFFPOSX1 \start_write_addr_reg[0]  ( .D(n2201), .CLK(clk), .Q(
        start_write_addr[0]) );
  DFFPOSX1 \start_write_addr_reg[1]  ( .D(n2189), .CLK(clk), .Q(
        start_write_addr[1]) );
  DFFPOSX1 \start_write_addr_reg[2]  ( .D(n2188), .CLK(clk), .Q(
        start_write_addr[2]) );
  DFFPOSX1 \start_write_addr_reg[4]  ( .D(n911), .CLK(clk), .Q(
        start_write_addr[4]) );
  DFFPOSX1 \start_write_addr_reg[5]  ( .D(n910), .CLK(clk), .Q(
        start_write_addr[5]) );
  DFFPOSX1 \start_write_addr_reg[6]  ( .D(n909), .CLK(clk), .Q(
        start_write_addr[6]) );
  DFFPOSX1 \start_write_addr_reg[7]  ( .D(n908), .CLK(clk), .Q(
        start_write_addr[7]) );
  DFFPOSX1 \start_write_addr_reg[8]  ( .D(n907), .CLK(clk), .Q(
        start_write_addr[8]) );
  DFFPOSX1 \start_write_addr_reg[9]  ( .D(n906), .CLK(clk), .Q(
        start_write_addr[9]) );
  DFFPOSX1 \start_write_addr_reg[10]  ( .D(n905), .CLK(clk), .Q(
        start_write_addr[10]) );
  DFFPOSX1 \start_write_addr_reg[11]  ( .D(n904), .CLK(clk), .Q(
        start_write_addr[11]) );
  DFFPOSX1 \start_write_addr_reg[12]  ( .D(n903), .CLK(clk), .Q(
        start_write_addr[12]) );
  DFFPOSX1 \start_write_addr_reg[13]  ( .D(n902), .CLK(clk), .Q(
        start_write_addr[13]) );
  DFFPOSX1 \start_write_addr_reg[14]  ( .D(n901), .CLK(clk), .Q(
        start_write_addr[14]) );
  DFFPOSX1 \start_write_addr_reg[15]  ( .D(n900), .CLK(clk), .Q(
        start_write_addr[15]) );
  DFFPOSX1 \start_write_addr_reg[16]  ( .D(n899), .CLK(clk), .Q(
        start_write_addr[16]) );
  DFFPOSX1 \start_write_addr_reg[17]  ( .D(n898), .CLK(clk), .Q(
        start_write_addr[17]) );
  DFFPOSX1 \start_write_addr_reg[18]  ( .D(n897), .CLK(clk), .Q(
        start_write_addr[18]) );
  DFFPOSX1 \start_write_addr_reg[19]  ( .D(n896), .CLK(clk), .Q(
        start_write_addr[19]) );
  DFFPOSX1 \start_write_addr_reg[20]  ( .D(n895), .CLK(clk), .Q(
        start_write_addr[20]) );
  DFFPOSX1 \start_write_addr_reg[21]  ( .D(n894), .CLK(clk), .Q(
        start_write_addr[21]) );
  DFFPOSX1 \start_write_addr_reg[22]  ( .D(n893), .CLK(clk), .Q(
        start_write_addr[22]) );
  DFFPOSX1 \start_write_addr_reg[23]  ( .D(n892), .CLK(clk), .Q(
        start_write_addr[23]) );
  DFFPOSX1 \start_write_addr_reg[24]  ( .D(n891), .CLK(clk), .Q(
        start_write_addr[24]) );
  DFFPOSX1 \start_write_addr_reg[25]  ( .D(n890), .CLK(clk), .Q(
        start_write_addr[25]) );
  DFFPOSX1 \start_write_addr_reg[26]  ( .D(n889), .CLK(clk), .Q(
        start_write_addr[26]) );
  DFFPOSX1 \start_write_addr_reg[27]  ( .D(n888), .CLK(clk), .Q(
        start_write_addr[27]) );
  DFFPOSX1 \start_write_addr_reg[28]  ( .D(n887), .CLK(clk), .Q(
        start_write_addr[28]) );
  DFFPOSX1 \start_write_addr_reg[29]  ( .D(n886), .CLK(clk), .Q(
        start_write_addr[29]) );
  DFFPOSX1 \start_write_addr_reg[30]  ( .D(n885), .CLK(clk), .Q(
        start_write_addr[30]) );
  DFFPOSX1 \start_write_addr_reg[31]  ( .D(n2011), .CLK(clk), .Q(
        start_write_addr[31]) );
  DFFPOSX1 \remaining_l1_writes_reg[7]  ( .D(n2194), .CLK(clk), .Q(
        remaining_l1_writes[7]) );
  DFFPOSX1 \remaining_l1_writes_reg[0]  ( .D(n2195), .CLK(clk), .Q(
        remaining_l1_writes[0]) );
  DFFPOSX1 \remaining_l1_writes_reg[1]  ( .D(n881), .CLK(clk), .Q(
        remaining_l1_writes[1]) );
  DFFPOSX1 \remaining_l1_writes_reg[2]  ( .D(n2196), .CLK(clk), .Q(
        remaining_l1_writes[2]) );
  DFFPOSX1 \remaining_l1_writes_reg[3]  ( .D(n2197), .CLK(clk), .Q(
        remaining_l1_writes[3]) );
  DFFPOSX1 \remaining_l1_writes_reg[4]  ( .D(n2198), .CLK(clk), .Q(
        remaining_l1_writes[4]) );
  DFFPOSX1 \remaining_l1_writes_reg[5]  ( .D(n2199), .CLK(clk), .Q(
        remaining_l1_writes[5]) );
  DFFPOSX1 \remaining_l1_writes_reg[6]  ( .D(n2200), .CLK(clk), .Q(
        remaining_l1_writes[6]) );
  DFFPOSX1 l2_enable_reg ( .D(n875), .CLK(clk), .Q(l2_enable) );
  DFFPOSX1 l1_rw_reg ( .D(n874), .CLK(clk), .Q(l1_rw) );
  DFFPOSX1 l1_enable_reg ( .D(n873), .CLK(clk), .Q(l1_enable) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[0]  ( .D(n872), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[0]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[31]  ( .D(n871), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[31]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[30]  ( .D(n870), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[30]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[29]  ( .D(n869), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[29]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[28]  ( .D(n868), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[28]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[27]  ( .D(n867), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[27]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[26]  ( .D(n866), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[26]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[25]  ( .D(n865), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[25]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[24]  ( .D(n864), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[24]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[23]  ( .D(n863), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[23]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[22]  ( .D(n862), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[22]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[21]  ( .D(n861), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[21]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[20]  ( .D(n860), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[20]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[19]  ( .D(n859), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[19]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[18]  ( .D(n858), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[18]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[17]  ( .D(n857), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[17]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[16]  ( .D(n856), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[16]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[15]  ( .D(n855), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[15]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[14]  ( .D(n854), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[14]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[13]  ( .D(n853), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[13]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[12]  ( .D(n852), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[12]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[11]  ( .D(n851), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[11]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[10]  ( .D(n850), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[10]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[9]  ( .D(n849), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[9]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[8]  ( .D(n848), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[8]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[7]  ( .D(n847), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[7]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[6]  ( .D(n846), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[6]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[5]  ( .D(n845), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[5]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[4]  ( .D(n844), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[4]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[3]  ( .D(n843), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[3]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[2]  ( .D(n842), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[2]) );
  DFFPOSX1 \l1_l2_mem_data_buffer_reg[1]  ( .D(n841), .CLK(clk), .Q(
        l1_l2_mem_data_buffer[1]) );
  DFFPOSX1 \addr_buffer_reg[2]  ( .D(n840), .CLK(clk), .Q(addr_buffer[2]) );
  DFFPOSX1 \addr_buffer_reg[1]  ( .D(n839), .CLK(clk), .Q(addr_buffer[1]) );
  DFFPOSX1 \addr_buffer_reg[0]  ( .D(n838), .CLK(clk), .Q(addr_buffer[0]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[31]  ( .D(n837), .CLK(clk), .Q(
        l1_l2_mem_addr[31]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[30]  ( .D(n836), .CLK(clk), .Q(
        l1_l2_mem_addr[30]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[29]  ( .D(n835), .CLK(clk), .Q(
        l1_l2_mem_addr[29]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[28]  ( .D(n834), .CLK(clk), .Q(
        l1_l2_mem_addr[28]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[27]  ( .D(n833), .CLK(clk), .Q(
        l1_l2_mem_addr[27]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[26]  ( .D(n832), .CLK(clk), .Q(
        l1_l2_mem_addr[26]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[25]  ( .D(n831), .CLK(clk), .Q(
        l1_l2_mem_addr[25]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[24]  ( .D(n830), .CLK(clk), .Q(
        l1_l2_mem_addr[24]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[23]  ( .D(n829), .CLK(clk), .Q(
        l1_l2_mem_addr[23]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[22]  ( .D(n828), .CLK(clk), .Q(
        l1_l2_mem_addr[22]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[21]  ( .D(n827), .CLK(clk), .Q(
        l1_l2_mem_addr[21]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[20]  ( .D(n826), .CLK(clk), .Q(
        l1_l2_mem_addr[20]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[19]  ( .D(n825), .CLK(clk), .Q(
        l1_l2_mem_addr[19]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[18]  ( .D(n824), .CLK(clk), .Q(
        l1_l2_mem_addr[18]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[17]  ( .D(n823), .CLK(clk), .Q(
        l1_l2_mem_addr[17]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[16]  ( .D(n822), .CLK(clk), .Q(
        l1_l2_mem_addr[16]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[15]  ( .D(n821), .CLK(clk), .Q(
        l1_l2_mem_addr[15]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[14]  ( .D(n820), .CLK(clk), .Q(
        l1_l2_mem_addr[14]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[13]  ( .D(n819), .CLK(clk), .Q(
        l1_l2_mem_addr[13]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[12]  ( .D(n818), .CLK(clk), .Q(
        l1_l2_mem_addr[12]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[11]  ( .D(n817), .CLK(clk), .Q(
        l1_l2_mem_addr[11]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[10]  ( .D(n816), .CLK(clk), .Q(
        l1_l2_mem_addr[10]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[9]  ( .D(n815), .CLK(clk), .Q(l1_l2_mem_addr[9]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[8]  ( .D(n814), .CLK(clk), .Q(l1_l2_mem_addr[8]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[7]  ( .D(n813), .CLK(clk), .Q(l1_l2_mem_addr[7]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[6]  ( .D(n812), .CLK(clk), .Q(l1_l2_mem_addr[6]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[5]  ( .D(n811), .CLK(clk), .Q(l1_l2_mem_addr[5]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[4]  ( .D(n810), .CLK(clk), .Q(l1_l2_mem_addr[4]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[3]  ( .D(n809), .CLK(clk), .Q(l1_l2_mem_addr[3]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[2]  ( .D(n808), .CLK(clk), .Q(l1_l2_mem_addr[2]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[1]  ( .D(n807), .CLK(clk), .Q(l1_l2_mem_addr[1]) );
  DFFPOSX1 \l1_l2_mem_addr_reg[0]  ( .D(n806), .CLK(clk), .Q(l1_l2_mem_addr[0]) );
  DFFPOSX1 transaction_done_reg ( .D(n805), .CLK(clk), .Q(transaction_done) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[0]  ( .D(n804), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[0]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[1]  ( .D(n803), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[1]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[2]  ( .D(n802), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[2]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[3]  ( .D(n801), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[3]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[4]  ( .D(n800), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[4]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[5]  ( .D(n799), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[5]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[6]  ( .D(n798), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[6]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[7]  ( .D(n797), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[7]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[8]  ( .D(n796), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[8]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[9]  ( .D(n795), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[9]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[10]  ( .D(n794), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[10]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[11]  ( .D(n793), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[11]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[12]  ( .D(n792), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[12]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[13]  ( .D(n791), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[13]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[14]  ( .D(n790), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[14]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[15]  ( .D(n789), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[15]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[16]  ( .D(n788), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[16]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[17]  ( .D(n787), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[17]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[18]  ( .D(n786), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[18]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[19]  ( .D(n785), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[19]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[20]  ( .D(n784), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[20]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[21]  ( .D(n783), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[21]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[22]  ( .D(n782), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[22]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[23]  ( .D(n781), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[23]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[24]  ( .D(n780), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[24]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[25]  ( .D(n779), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[25]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[26]  ( .D(n778), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[26]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[27]  ( .D(n777), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[27]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[28]  ( .D(n776), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[28]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[29]  ( .D(n775), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[29]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[30]  ( .D(n774), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[30]) );
  DFFPOSX1 \MEM_ACCESS_COUNTER_reg[31]  ( .D(n773), .CLK(clk), .Q(
        MEM_ACCESS_COUNTER[31]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[0]  ( .D(n772), .CLK(clk), .Q(L1_HIT_COUNTER[0]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[1]  ( .D(n771), .CLK(clk), .Q(L1_HIT_COUNTER[1]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[2]  ( .D(n770), .CLK(clk), .Q(L1_HIT_COUNTER[2]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[3]  ( .D(n769), .CLK(clk), .Q(L1_HIT_COUNTER[3]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[4]  ( .D(n768), .CLK(clk), .Q(L1_HIT_COUNTER[4]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[5]  ( .D(n767), .CLK(clk), .Q(L1_HIT_COUNTER[5]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[6]  ( .D(n766), .CLK(clk), .Q(L1_HIT_COUNTER[6]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[7]  ( .D(n765), .CLK(clk), .Q(L1_HIT_COUNTER[7]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[8]  ( .D(n764), .CLK(clk), .Q(L1_HIT_COUNTER[8]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[9]  ( .D(n763), .CLK(clk), .Q(L1_HIT_COUNTER[9]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[10]  ( .D(n762), .CLK(clk), .Q(
        L1_HIT_COUNTER[10]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[11]  ( .D(n761), .CLK(clk), .Q(
        L1_HIT_COUNTER[11]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[12]  ( .D(n760), .CLK(clk), .Q(
        L1_HIT_COUNTER[12]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[13]  ( .D(n759), .CLK(clk), .Q(
        L1_HIT_COUNTER[13]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[14]  ( .D(n758), .CLK(clk), .Q(
        L1_HIT_COUNTER[14]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[15]  ( .D(n757), .CLK(clk), .Q(
        L1_HIT_COUNTER[15]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[16]  ( .D(n756), .CLK(clk), .Q(
        L1_HIT_COUNTER[16]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[17]  ( .D(n755), .CLK(clk), .Q(
        L1_HIT_COUNTER[17]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[18]  ( .D(n754), .CLK(clk), .Q(
        L1_HIT_COUNTER[18]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[19]  ( .D(n753), .CLK(clk), .Q(
        L1_HIT_COUNTER[19]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[20]  ( .D(n752), .CLK(clk), .Q(
        L1_HIT_COUNTER[20]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[21]  ( .D(n751), .CLK(clk), .Q(
        L1_HIT_COUNTER[21]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[22]  ( .D(n750), .CLK(clk), .Q(
        L1_HIT_COUNTER[22]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[23]  ( .D(n749), .CLK(clk), .Q(
        L1_HIT_COUNTER[23]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[24]  ( .D(n748), .CLK(clk), .Q(
        L1_HIT_COUNTER[24]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[25]  ( .D(n747), .CLK(clk), .Q(
        L1_HIT_COUNTER[25]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[26]  ( .D(n746), .CLK(clk), .Q(
        L1_HIT_COUNTER[26]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[27]  ( .D(n745), .CLK(clk), .Q(
        L1_HIT_COUNTER[27]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[28]  ( .D(n744), .CLK(clk), .Q(
        L1_HIT_COUNTER[28]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[29]  ( .D(n743), .CLK(clk), .Q(
        L1_HIT_COUNTER[29]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[30]  ( .D(n742), .CLK(clk), .Q(
        L1_HIT_COUNTER[30]) );
  DFFPOSX1 \L1_HIT_COUNTER_reg[31]  ( .D(n741), .CLK(clk), .Q(
        L1_HIT_COUNTER[31]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[0]  ( .D(n2138), .CLK(clk), .Q(
        L1_MISS_COUNTER[0]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[1]  ( .D(n2134), .CLK(clk), .Q(
        L1_MISS_COUNTER[1]) );
  DFFPOSX1 \data_out_reg[1]  ( .D(n738), .CLK(clk), .Q(data_out[1]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[2]  ( .D(n2130), .CLK(clk), .Q(
        L1_MISS_COUNTER[2]) );
  DFFPOSX1 \data_out_reg[2]  ( .D(n736), .CLK(clk), .Q(data_out[2]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[3]  ( .D(n2126), .CLK(clk), .Q(
        L1_MISS_COUNTER[3]) );
  DFFPOSX1 \data_out_reg[3]  ( .D(n734), .CLK(clk), .Q(data_out[3]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[4]  ( .D(n2122), .CLK(clk), .Q(
        L1_MISS_COUNTER[4]) );
  DFFPOSX1 \data_out_reg[4]  ( .D(n732), .CLK(clk), .Q(data_out[4]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[5]  ( .D(n2118), .CLK(clk), .Q(
        L1_MISS_COUNTER[5]) );
  DFFPOSX1 \data_out_reg[5]  ( .D(n730), .CLK(clk), .Q(data_out[5]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[6]  ( .D(n2114), .CLK(clk), .Q(
        L1_MISS_COUNTER[6]) );
  DFFPOSX1 \data_out_reg[6]  ( .D(n728), .CLK(clk), .Q(data_out[6]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[7]  ( .D(n2110), .CLK(clk), .Q(
        L1_MISS_COUNTER[7]) );
  DFFPOSX1 \data_out_reg[7]  ( .D(n726), .CLK(clk), .Q(data_out[7]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[8]  ( .D(n2106), .CLK(clk), .Q(
        L1_MISS_COUNTER[8]) );
  DFFPOSX1 \data_out_reg[8]  ( .D(n724), .CLK(clk), .Q(data_out[8]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[9]  ( .D(n2102), .CLK(clk), .Q(
        L1_MISS_COUNTER[9]) );
  DFFPOSX1 \data_out_reg[9]  ( .D(n722), .CLK(clk), .Q(data_out[9]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[10]  ( .D(n2098), .CLK(clk), .Q(
        L1_MISS_COUNTER[10]) );
  DFFPOSX1 \data_out_reg[10]  ( .D(n720), .CLK(clk), .Q(data_out[10]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[11]  ( .D(n2094), .CLK(clk), .Q(
        L1_MISS_COUNTER[11]) );
  DFFPOSX1 \data_out_reg[11]  ( .D(n718), .CLK(clk), .Q(data_out[11]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[12]  ( .D(n2090), .CLK(clk), .Q(
        L1_MISS_COUNTER[12]) );
  DFFPOSX1 \data_out_reg[12]  ( .D(n716), .CLK(clk), .Q(data_out[12]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[13]  ( .D(n2086), .CLK(clk), .Q(
        L1_MISS_COUNTER[13]) );
  DFFPOSX1 \data_out_reg[13]  ( .D(n714), .CLK(clk), .Q(data_out[13]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[14]  ( .D(n2082), .CLK(clk), .Q(
        L1_MISS_COUNTER[14]) );
  DFFPOSX1 \data_out_reg[14]  ( .D(n712), .CLK(clk), .Q(data_out[14]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[15]  ( .D(n2078), .CLK(clk), .Q(
        L1_MISS_COUNTER[15]) );
  DFFPOSX1 \data_out_reg[15]  ( .D(n710), .CLK(clk), .Q(data_out[15]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[16]  ( .D(n2074), .CLK(clk), .Q(
        L1_MISS_COUNTER[16]) );
  DFFPOSX1 \data_out_reg[16]  ( .D(n708), .CLK(clk), .Q(data_out[16]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[17]  ( .D(n2070), .CLK(clk), .Q(
        L1_MISS_COUNTER[17]) );
  DFFPOSX1 \data_out_reg[17]  ( .D(n706), .CLK(clk), .Q(data_out[17]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[18]  ( .D(n2066), .CLK(clk), .Q(
        L1_MISS_COUNTER[18]) );
  DFFPOSX1 \data_out_reg[18]  ( .D(n704), .CLK(clk), .Q(data_out[18]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[19]  ( .D(n2062), .CLK(clk), .Q(
        L1_MISS_COUNTER[19]) );
  DFFPOSX1 \data_out_reg[19]  ( .D(n702), .CLK(clk), .Q(data_out[19]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[20]  ( .D(n2058), .CLK(clk), .Q(
        L1_MISS_COUNTER[20]) );
  DFFPOSX1 \data_out_reg[20]  ( .D(n700), .CLK(clk), .Q(data_out[20]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[21]  ( .D(n2054), .CLK(clk), .Q(
        L1_MISS_COUNTER[21]) );
  DFFPOSX1 \data_out_reg[21]  ( .D(n698), .CLK(clk), .Q(data_out[21]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[22]  ( .D(n2050), .CLK(clk), .Q(
        L1_MISS_COUNTER[22]) );
  DFFPOSX1 \data_out_reg[22]  ( .D(n696), .CLK(clk), .Q(data_out[22]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[23]  ( .D(n2046), .CLK(clk), .Q(
        L1_MISS_COUNTER[23]) );
  DFFPOSX1 \data_out_reg[23]  ( .D(n694), .CLK(clk), .Q(data_out[23]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[24]  ( .D(n2042), .CLK(clk), .Q(
        L1_MISS_COUNTER[24]) );
  DFFPOSX1 \data_out_reg[24]  ( .D(n692), .CLK(clk), .Q(data_out[24]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[25]  ( .D(n2038), .CLK(clk), .Q(
        L1_MISS_COUNTER[25]) );
  DFFPOSX1 \data_out_reg[25]  ( .D(n690), .CLK(clk), .Q(data_out[25]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[26]  ( .D(n2034), .CLK(clk), .Q(
        L1_MISS_COUNTER[26]) );
  DFFPOSX1 \data_out_reg[26]  ( .D(n688), .CLK(clk), .Q(data_out[26]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[27]  ( .D(n2030), .CLK(clk), .Q(
        L1_MISS_COUNTER[27]) );
  DFFPOSX1 \data_out_reg[27]  ( .D(n686), .CLK(clk), .Q(data_out[27]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[28]  ( .D(n2026), .CLK(clk), .Q(
        L1_MISS_COUNTER[28]) );
  DFFPOSX1 \data_out_reg[28]  ( .D(n684), .CLK(clk), .Q(data_out[28]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[29]  ( .D(n2022), .CLK(clk), .Q(
        L1_MISS_COUNTER[29]) );
  DFFPOSX1 \data_out_reg[29]  ( .D(n682), .CLK(clk), .Q(data_out[29]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[30]  ( .D(n2018), .CLK(clk), .Q(
        L1_MISS_COUNTER[30]) );
  DFFPOSX1 \data_out_reg[30]  ( .D(n680), .CLK(clk), .Q(data_out[30]) );
  DFFPOSX1 \L1_MISS_COUNTER_reg[31]  ( .D(n2014), .CLK(clk), .Q(
        L1_MISS_COUNTER[31]) );
  DFFPOSX1 \data_out_reg[31]  ( .D(n678), .CLK(clk), .Q(data_out[31]) );
  DFFPOSX1 \data_out_reg[0]  ( .D(n677), .CLK(clk), .Q(data_out[0]) );
  TBUFX2 \l1_l2_mem_data_tri[0]  ( .A(n2257), .EN(n1400), .Y(l1_l2_mem_data[0]) );
  TBUFX2 \l1_l2_mem_data_tri[1]  ( .A(n2288), .EN(n1399), .Y(l1_l2_mem_data[1]) );
  TBUFX2 \l1_l2_mem_data_tri[2]  ( .A(n2287), .EN(n1401), .Y(l1_l2_mem_data[2]) );
  TBUFX2 \l1_l2_mem_data_tri[3]  ( .A(n2286), .EN(n1399), .Y(l1_l2_mem_data[3]) );
  TBUFX2 \l1_l2_mem_data_tri[4]  ( .A(n2285), .EN(n1401), .Y(l1_l2_mem_data[4]) );
  TBUFX2 \l1_l2_mem_data_tri[5]  ( .A(n2284), .EN(n1399), .Y(l1_l2_mem_data[5]) );
  TBUFX2 \l1_l2_mem_data_tri[6]  ( .A(n2283), .EN(n1401), .Y(l1_l2_mem_data[6]) );
  TBUFX2 \l1_l2_mem_data_tri[7]  ( .A(n2282), .EN(n1399), .Y(l1_l2_mem_data[7]) );
  TBUFX2 \l1_l2_mem_data_tri[8]  ( .A(n2281), .EN(n1401), .Y(l1_l2_mem_data[8]) );
  TBUFX2 \l1_l2_mem_data_tri[9]  ( .A(n2280), .EN(n1399), .Y(l1_l2_mem_data[9]) );
  TBUFX2 \l1_l2_mem_data_tri[10]  ( .A(n2279), .EN(n1400), .Y(
        l1_l2_mem_data[10]) );
  TBUFX2 \l1_l2_mem_data_tri[11]  ( .A(n2278), .EN(n1400), .Y(
        l1_l2_mem_data[11]) );
  TBUFX2 \l1_l2_mem_data_tri[12]  ( .A(n2277), .EN(n1400), .Y(
        l1_l2_mem_data[12]) );
  TBUFX2 \l1_l2_mem_data_tri[13]  ( .A(n2276), .EN(n1400), .Y(
        l1_l2_mem_data[13]) );
  TBUFX2 \l1_l2_mem_data_tri[14]  ( .A(n2275), .EN(n1400), .Y(
        l1_l2_mem_data[14]) );
  TBUFX2 \l1_l2_mem_data_tri[15]  ( .A(n2274), .EN(n1400), .Y(
        l1_l2_mem_data[15]) );
  TBUFX2 \l1_l2_mem_data_tri[16]  ( .A(n2273), .EN(n1399), .Y(
        l1_l2_mem_data[16]) );
  TBUFX2 \l1_l2_mem_data_tri[17]  ( .A(n2272), .EN(n1400), .Y(
        l1_l2_mem_data[17]) );
  TBUFX2 \l1_l2_mem_data_tri[18]  ( .A(n2271), .EN(n1399), .Y(
        l1_l2_mem_data[18]) );
  TBUFX2 \l1_l2_mem_data_tri[19]  ( .A(n2270), .EN(n1400), .Y(
        l1_l2_mem_data[19]) );
  TBUFX2 \l1_l2_mem_data_tri[20]  ( .A(n2269), .EN(n1400), .Y(
        l1_l2_mem_data[20]) );
  TBUFX2 \l1_l2_mem_data_tri[21]  ( .A(n2268), .EN(n1399), .Y(
        l1_l2_mem_data[21]) );
  TBUFX2 \l1_l2_mem_data_tri[22]  ( .A(n2267), .EN(n1400), .Y(
        l1_l2_mem_data[22]) );
  TBUFX2 \l1_l2_mem_data_tri[23]  ( .A(n2266), .EN(n1399), .Y(
        l1_l2_mem_data[23]) );
  TBUFX2 \l1_l2_mem_data_tri[24]  ( .A(n2265), .EN(n1400), .Y(
        l1_l2_mem_data[24]) );
  TBUFX2 \l1_l2_mem_data_tri[25]  ( .A(n2264), .EN(n1399), .Y(
        l1_l2_mem_data[25]) );
  TBUFX2 \l1_l2_mem_data_tri[26]  ( .A(n2263), .EN(n1400), .Y(
        l1_l2_mem_data[26]) );
  TBUFX2 \l1_l2_mem_data_tri[27]  ( .A(n2262), .EN(n1399), .Y(
        l1_l2_mem_data[27]) );
  TBUFX2 \l1_l2_mem_data_tri[28]  ( .A(n2261), .EN(n1401), .Y(
        l1_l2_mem_data[28]) );
  TBUFX2 \l1_l2_mem_data_tri[29]  ( .A(n2260), .EN(n1399), .Y(
        l1_l2_mem_data[29]) );
  TBUFX2 \l1_l2_mem_data_tri[30]  ( .A(n2259), .EN(n1399), .Y(
        l1_l2_mem_data[30]) );
  TBUFX2 \l1_l2_mem_data_tri[31]  ( .A(n2258), .EN(n1401), .Y(
        l1_l2_mem_data[31]) );
  NAND2X1 U333 ( .A(n247), .B(n1210), .Y(n805) );
  NAND2X1 U336 ( .A(n1415), .B(n249), .Y(n247) );
  OAI21X1 U337 ( .A(n2148), .B(n2289), .C(n252), .Y(n249) );
  AOI22X1 U338 ( .A(transaction_done), .B(n1180), .C(n2141), .D(n1237), .Y(
        n252) );
  NAND2X1 U341 ( .A(n254), .B(n255), .Y(n806) );
  NAND2X1 U342 ( .A(l1_l2_mem_addr[0]), .B(n1395), .Y(n255) );
  AOI22X1 U343 ( .A(start_write_addr[0]), .B(n1391), .C(addr_buffer[0]), .D(
        n1388), .Y(n254) );
  NAND2X1 U344 ( .A(n259), .B(n260), .Y(n807) );
  NAND2X1 U345 ( .A(l1_l2_mem_addr[1]), .B(n1395), .Y(n260) );
  AOI22X1 U346 ( .A(start_write_addr[1]), .B(n1391), .C(addr_buffer[1]), .D(
        n1388), .Y(n259) );
  NAND2X1 U348 ( .A(l1_l2_mem_addr[2]), .B(n1395), .Y(n262) );
  NAND2X1 U351 ( .A(l1_l2_mem_addr[3]), .B(n1395), .Y(n264) );
  NAND2X1 U354 ( .A(l1_l2_mem_addr[4]), .B(n1395), .Y(n266) );
  NAND2X1 U357 ( .A(l1_l2_mem_addr[5]), .B(n1395), .Y(n268) );
  NAND2X1 U360 ( .A(l1_l2_mem_addr[6]), .B(n1395), .Y(n270) );
  NAND2X1 U363 ( .A(l1_l2_mem_addr[7]), .B(n1395), .Y(n272) );
  NAND2X1 U366 ( .A(l1_l2_mem_addr[8]), .B(n1395), .Y(n274) );
  NAND2X1 U369 ( .A(l1_l2_mem_addr[9]), .B(n1395), .Y(n276) );
  NAND2X1 U372 ( .A(l1_l2_mem_addr[10]), .B(n1395), .Y(n278) );
  NAND2X1 U375 ( .A(l1_l2_mem_addr[11]), .B(n1395), .Y(n280) );
  NAND2X1 U378 ( .A(l1_l2_mem_addr[12]), .B(n1395), .Y(n282) );
  NAND2X1 U381 ( .A(l1_l2_mem_addr[13]), .B(n1396), .Y(n284) );
  NAND2X1 U384 ( .A(l1_l2_mem_addr[14]), .B(n1396), .Y(n286) );
  NAND2X1 U387 ( .A(l1_l2_mem_addr[15]), .B(n1396), .Y(n288) );
  NAND2X1 U390 ( .A(l1_l2_mem_addr[16]), .B(n1396), .Y(n290) );
  NAND2X1 U393 ( .A(l1_l2_mem_addr[17]), .B(n1396), .Y(n292) );
  NAND2X1 U396 ( .A(l1_l2_mem_addr[18]), .B(n1396), .Y(n294) );
  NAND2X1 U399 ( .A(l1_l2_mem_addr[19]), .B(n1396), .Y(n296) );
  NAND2X1 U402 ( .A(l1_l2_mem_addr[20]), .B(n1396), .Y(n298) );
  NAND2X1 U405 ( .A(l1_l2_mem_addr[21]), .B(n1396), .Y(n300) );
  NAND2X1 U408 ( .A(l1_l2_mem_addr[22]), .B(n1396), .Y(n302) );
  NAND2X1 U411 ( .A(l1_l2_mem_addr[23]), .B(n1396), .Y(n304) );
  NAND2X1 U414 ( .A(l1_l2_mem_addr[24]), .B(n1396), .Y(n306) );
  NAND2X1 U416 ( .A(n307), .B(n308), .Y(n831) );
  NAND2X1 U417 ( .A(l1_l2_mem_addr[25]), .B(n1396), .Y(n308) );
  NAND2X1 U419 ( .A(n309), .B(n310), .Y(n832) );
  NAND2X1 U420 ( .A(l1_l2_mem_addr[26]), .B(n1397), .Y(n310) );
  NAND2X1 U422 ( .A(n311), .B(n312), .Y(n833) );
  NAND2X1 U423 ( .A(l1_l2_mem_addr[27]), .B(n1397), .Y(n312) );
  NAND2X1 U425 ( .A(n313), .B(n314), .Y(n834) );
  NAND2X1 U426 ( .A(l1_l2_mem_addr[28]), .B(n1397), .Y(n314) );
  NAND2X1 U428 ( .A(n315), .B(n316), .Y(n835) );
  NAND2X1 U429 ( .A(l1_l2_mem_addr[29]), .B(n1397), .Y(n316) );
  NAND2X1 U431 ( .A(n317), .B(n318), .Y(n836) );
  NAND2X1 U432 ( .A(l1_l2_mem_addr[30]), .B(n1397), .Y(n318) );
  NAND2X1 U435 ( .A(l1_l2_mem_addr[31]), .B(n1397), .Y(n320) );
  NAND3X1 U439 ( .A(n323), .B(n1298), .C(n1415), .Y(n322) );
  NAND2X1 U440 ( .A(n1291), .B(n1255), .Y(n323) );
  NAND3X1 U442 ( .A(n326), .B(n1297), .C(n1415), .Y(n325) );
  NAND2X1 U448 ( .A(n1252), .B(n1323), .Y(n326) );
  OAI21X1 U449 ( .A(n1384), .B(n2153), .C(n340), .Y(n838) );
  NAND2X1 U450 ( .A(addr[0]), .B(n1384), .Y(n340) );
  OAI21X1 U452 ( .A(n1384), .B(n2152), .C(n341), .Y(n839) );
  NAND2X1 U453 ( .A(addr[1]), .B(n1384), .Y(n341) );
  OAI21X1 U458 ( .A(n2288), .B(n1411), .C(n344), .Y(n841) );
  AOI22X1 U459 ( .A(data_buffer[1]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[1]), .Y(n344) );
  OAI21X1 U460 ( .A(n2287), .B(n1411), .C(n347), .Y(n842) );
  AOI22X1 U461 ( .A(data_buffer[2]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[2]), .Y(n347) );
  OAI21X1 U462 ( .A(n2286), .B(n1411), .C(n348), .Y(n843) );
  AOI22X1 U463 ( .A(data_buffer[3]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[3]), .Y(n348) );
  OAI21X1 U464 ( .A(n2285), .B(n1411), .C(n349), .Y(n844) );
  AOI22X1 U465 ( .A(data_buffer[4]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[4]), .Y(n349) );
  OAI21X1 U466 ( .A(n2284), .B(n1411), .C(n350), .Y(n845) );
  AOI22X1 U467 ( .A(data_buffer[5]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[5]), .Y(n350) );
  OAI21X1 U468 ( .A(n2283), .B(n1411), .C(n351), .Y(n846) );
  AOI22X1 U469 ( .A(data_buffer[6]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[6]), .Y(n351) );
  OAI21X1 U470 ( .A(n2282), .B(n1411), .C(n352), .Y(n847) );
  AOI22X1 U471 ( .A(data_buffer[7]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[7]), .Y(n352) );
  OAI21X1 U472 ( .A(n2281), .B(n1411), .C(n353), .Y(n848) );
  AOI22X1 U473 ( .A(data_buffer[8]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[8]), .Y(n353) );
  OAI21X1 U474 ( .A(n2280), .B(n1411), .C(n354), .Y(n849) );
  AOI22X1 U475 ( .A(data_buffer[9]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[9]), .Y(n354) );
  OAI21X1 U476 ( .A(n2279), .B(n1411), .C(n355), .Y(n850) );
  AOI22X1 U477 ( .A(data_buffer[10]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[10]), .Y(n355) );
  OAI21X1 U478 ( .A(n2278), .B(n1411), .C(n356), .Y(n851) );
  AOI22X1 U479 ( .A(data_buffer[11]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[11]), .Y(n356) );
  OAI21X1 U480 ( .A(n2277), .B(n1411), .C(n357), .Y(n852) );
  AOI22X1 U481 ( .A(data_buffer[12]), .B(n1407), .C(n1403), .D(
        l1_l2_mem_data[12]), .Y(n357) );
  OAI21X1 U482 ( .A(n2276), .B(n1412), .C(n358), .Y(n853) );
  AOI22X1 U483 ( .A(data_buffer[13]), .B(n1407), .C(n1404), .D(
        l1_l2_mem_data[13]), .Y(n358) );
  OAI21X1 U484 ( .A(n2275), .B(n1412), .C(n359), .Y(n854) );
  AOI22X1 U485 ( .A(data_buffer[14]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[14]), .Y(n359) );
  OAI21X1 U486 ( .A(n2274), .B(n1412), .C(n360), .Y(n855) );
  AOI22X1 U487 ( .A(data_buffer[15]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[15]), .Y(n360) );
  OAI21X1 U488 ( .A(n2273), .B(n1412), .C(n361), .Y(n856) );
  AOI22X1 U489 ( .A(data_buffer[16]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[16]), .Y(n361) );
  OAI21X1 U490 ( .A(n2272), .B(n1412), .C(n362), .Y(n857) );
  AOI22X1 U491 ( .A(data_buffer[17]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[17]), .Y(n362) );
  OAI21X1 U492 ( .A(n2271), .B(n1412), .C(n363), .Y(n858) );
  AOI22X1 U493 ( .A(data_buffer[18]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[18]), .Y(n363) );
  OAI21X1 U494 ( .A(n2270), .B(n1412), .C(n364), .Y(n859) );
  AOI22X1 U495 ( .A(data_buffer[19]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[19]), .Y(n364) );
  OAI21X1 U496 ( .A(n2269), .B(n1412), .C(n365), .Y(n860) );
  AOI22X1 U497 ( .A(data_buffer[20]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[20]), .Y(n365) );
  OAI21X1 U498 ( .A(n2268), .B(n1412), .C(n366), .Y(n861) );
  AOI22X1 U499 ( .A(data_buffer[21]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[21]), .Y(n366) );
  OAI21X1 U500 ( .A(n2267), .B(n1412), .C(n367), .Y(n862) );
  AOI22X1 U501 ( .A(data_buffer[22]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[22]), .Y(n367) );
  OAI21X1 U502 ( .A(n2266), .B(n1412), .C(n368), .Y(n863) );
  AOI22X1 U503 ( .A(data_buffer[23]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[23]), .Y(n368) );
  OAI21X1 U504 ( .A(n2265), .B(n1412), .C(n369), .Y(n864) );
  AOI22X1 U505 ( .A(data_buffer[24]), .B(n1408), .C(n1404), .D(
        l1_l2_mem_data[24]), .Y(n369) );
  OAI21X1 U506 ( .A(n2264), .B(n1413), .C(n370), .Y(n865) );
  AOI22X1 U507 ( .A(data_buffer[25]), .B(n1408), .C(n1405), .D(
        l1_l2_mem_data[25]), .Y(n370) );
  OAI21X1 U508 ( .A(n2263), .B(n1413), .C(n371), .Y(n866) );
  AOI22X1 U509 ( .A(data_buffer[26]), .B(n1408), .C(n1405), .D(
        l1_l2_mem_data[26]), .Y(n371) );
  OAI21X1 U510 ( .A(n2262), .B(n1413), .C(n372), .Y(n867) );
  AOI22X1 U511 ( .A(data_buffer[27]), .B(n1409), .C(n1405), .D(
        l1_l2_mem_data[27]), .Y(n372) );
  OAI21X1 U512 ( .A(n2261), .B(n1413), .C(n373), .Y(n868) );
  AOI22X1 U513 ( .A(data_buffer[28]), .B(n1409), .C(n1405), .D(
        l1_l2_mem_data[28]), .Y(n373) );
  OAI21X1 U514 ( .A(n2260), .B(n1413), .C(n374), .Y(n869) );
  AOI22X1 U515 ( .A(data_buffer[29]), .B(n1409), .C(n1405), .D(
        l1_l2_mem_data[29]), .Y(n374) );
  OAI21X1 U516 ( .A(n2259), .B(n1413), .C(n375), .Y(n870) );
  AOI22X1 U517 ( .A(data_buffer[30]), .B(n1409), .C(n1405), .D(
        l1_l2_mem_data[30]), .Y(n375) );
  OAI21X1 U518 ( .A(n2258), .B(n1413), .C(n376), .Y(n871) );
  AOI22X1 U519 ( .A(data_buffer[31]), .B(n1409), .C(n1405), .D(
        l1_l2_mem_data[31]), .Y(n376) );
  OAI21X1 U520 ( .A(n2257), .B(n1413), .C(n377), .Y(n872) );
  AOI22X1 U521 ( .A(data_buffer[0]), .B(n1409), .C(n1405), .D(
        l1_l2_mem_data[0]), .Y(n377) );
  OAI21X1 U524 ( .A(n378), .B(n1320), .C(n2212), .Y(n343) );
  OAI21X1 U527 ( .A(n2211), .B(n1125), .C(n384), .Y(n873) );
  NAND2X1 U528 ( .A(l1_enable), .B(n1222), .Y(n384) );
  OAI21X1 U530 ( .A(n1257), .B(n2256), .C(n388), .Y(n874) );
  OAI21X1 U531 ( .A(n1234), .B(n1377), .C(n385), .Y(n388) );
  NAND3X1 U537 ( .A(n2190), .B(n1216), .C(n1164), .Y(n395) );
  AOI22X1 U539 ( .A(n1294), .B(n1302), .C(n2216), .D(n1131), .Y(n394) );
  AOI22X1 U543 ( .A(N555), .B(n1332), .C(remaining_l1_writes[6]), .D(n405), 
        .Y(n403) );
  AOI22X1 U545 ( .A(N554), .B(n1332), .C(remaining_l1_writes[5]), .D(n405), 
        .Y(n406) );
  AOI22X1 U547 ( .A(N553), .B(n1332), .C(remaining_l1_writes[4]), .D(n405), 
        .Y(n407) );
  AOI22X1 U549 ( .A(N552), .B(n1332), .C(remaining_l1_writes[3]), .D(n405), 
        .Y(n408) );
  AOI22X1 U551 ( .A(N551), .B(n1332), .C(remaining_l1_writes[2]), .D(n405), 
        .Y(n409) );
  OAI21X1 U552 ( .A(n405), .B(n1317), .C(n411), .Y(n881) );
  AOI22X1 U553 ( .A(N550), .B(n1332), .C(remaining_l1_writes[1]), .D(n405), 
        .Y(n411) );
  AOI22X1 U555 ( .A(N549), .B(n1332), .C(remaining_l1_writes[0]), .D(n405), 
        .Y(n412) );
  AOI22X1 U557 ( .A(N556), .B(n1332), .C(remaining_l1_writes[7]), .D(n405), 
        .Y(n413) );
  NOR2X1 U558 ( .A(n1320), .B(n405), .Y(n404) );
  OAI21X1 U745 ( .A(n1384), .B(n2253), .C(n516), .Y(n945) );
  NAND2X1 U746 ( .A(data[0]), .B(n1384), .Y(n516) );
  OAI21X1 U748 ( .A(n1384), .B(n2252), .C(n518), .Y(n946) );
  NAND2X1 U749 ( .A(data[1]), .B(n1384), .Y(n518) );
  OAI21X1 U751 ( .A(n1383), .B(n2251), .C(n520), .Y(n947) );
  NAND2X1 U752 ( .A(data[2]), .B(n1384), .Y(n520) );
  OAI21X1 U754 ( .A(n1383), .B(n2250), .C(n522), .Y(n948) );
  NAND2X1 U755 ( .A(data[3]), .B(n1384), .Y(n522) );
  OAI21X1 U757 ( .A(n1384), .B(n2249), .C(n524), .Y(n949) );
  NAND2X1 U758 ( .A(data[4]), .B(n1384), .Y(n524) );
  OAI21X1 U760 ( .A(n1383), .B(n2248), .C(n526), .Y(n950) );
  NAND2X1 U761 ( .A(data[5]), .B(n1384), .Y(n526) );
  OAI21X1 U763 ( .A(n1383), .B(n2247), .C(n528), .Y(n951) );
  NAND2X1 U764 ( .A(data[6]), .B(n1384), .Y(n528) );
  OAI21X1 U766 ( .A(n1383), .B(n2246), .C(n530), .Y(n952) );
  NAND2X1 U767 ( .A(data[7]), .B(n1384), .Y(n530) );
  OAI21X1 U769 ( .A(n1383), .B(n2245), .C(n532), .Y(n953) );
  NAND2X1 U770 ( .A(data[8]), .B(n1384), .Y(n532) );
  OAI21X1 U772 ( .A(n1383), .B(n2244), .C(n534), .Y(n954) );
  NAND2X1 U773 ( .A(data[9]), .B(n1384), .Y(n534) );
  OAI21X1 U775 ( .A(n1383), .B(n2243), .C(n536), .Y(n955) );
  NAND2X1 U776 ( .A(data[10]), .B(n1384), .Y(n536) );
  OAI21X1 U778 ( .A(n1383), .B(n2242), .C(n538), .Y(n956) );
  NAND2X1 U779 ( .A(data[11]), .B(n1384), .Y(n538) );
  OAI21X1 U781 ( .A(n1383), .B(n2241), .C(n540), .Y(n957) );
  NAND2X1 U782 ( .A(data[12]), .B(n1384), .Y(n540) );
  OAI21X1 U784 ( .A(n1383), .B(n2240), .C(n542), .Y(n958) );
  NAND2X1 U785 ( .A(data[13]), .B(n1384), .Y(n542) );
  OAI21X1 U787 ( .A(n1383), .B(n2239), .C(n544), .Y(n959) );
  NAND2X1 U788 ( .A(data[14]), .B(n1385), .Y(n544) );
  OAI21X1 U790 ( .A(n1383), .B(n2238), .C(n546), .Y(n960) );
  NAND2X1 U791 ( .A(data[15]), .B(n1385), .Y(n546) );
  OAI21X1 U793 ( .A(n1383), .B(n2237), .C(n548), .Y(n961) );
  NAND2X1 U794 ( .A(data[16]), .B(n1385), .Y(n548) );
  OAI21X1 U796 ( .A(n1382), .B(n2236), .C(n550), .Y(n962) );
  NAND2X1 U797 ( .A(data[17]), .B(n1385), .Y(n550) );
  OAI21X1 U799 ( .A(n1382), .B(n2235), .C(n552), .Y(n963) );
  NAND2X1 U800 ( .A(data[18]), .B(n1385), .Y(n552) );
  OAI21X1 U802 ( .A(n1383), .B(n2234), .C(n554), .Y(n964) );
  NAND2X1 U803 ( .A(data[19]), .B(n1385), .Y(n554) );
  OAI21X1 U805 ( .A(n1382), .B(n2233), .C(n556), .Y(n965) );
  NAND2X1 U806 ( .A(data[20]), .B(n1385), .Y(n556) );
  OAI21X1 U808 ( .A(n1382), .B(n2232), .C(n558), .Y(n966) );
  NAND2X1 U809 ( .A(data[21]), .B(n1385), .Y(n558) );
  OAI21X1 U811 ( .A(n1382), .B(n2231), .C(n560), .Y(n967) );
  NAND2X1 U812 ( .A(data[22]), .B(n1385), .Y(n560) );
  OAI21X1 U814 ( .A(n1382), .B(n2230), .C(n562), .Y(n968) );
  NAND2X1 U815 ( .A(data[23]), .B(n1385), .Y(n562) );
  OAI21X1 U817 ( .A(n1383), .B(n2229), .C(n564), .Y(n969) );
  NAND2X1 U818 ( .A(data[24]), .B(n1385), .Y(n564) );
  OAI21X1 U820 ( .A(n1383), .B(n2228), .C(n566), .Y(n970) );
  NAND2X1 U821 ( .A(data[25]), .B(n1385), .Y(n566) );
  OAI21X1 U823 ( .A(n1382), .B(n2227), .C(n568), .Y(n971) );
  NAND2X1 U824 ( .A(data[26]), .B(n1385), .Y(n568) );
  OAI21X1 U826 ( .A(n1382), .B(n2226), .C(n570), .Y(n972) );
  NAND2X1 U827 ( .A(data[27]), .B(n1385), .Y(n570) );
  OAI21X1 U829 ( .A(n1383), .B(n2225), .C(n572), .Y(n973) );
  NAND2X1 U830 ( .A(data[28]), .B(n1385), .Y(n572) );
  OAI21X1 U832 ( .A(n1383), .B(n2224), .C(n574), .Y(n974) );
  NAND2X1 U833 ( .A(data[29]), .B(n1385), .Y(n574) );
  OAI21X1 U835 ( .A(n1382), .B(n2223), .C(n576), .Y(n975) );
  NAND2X1 U836 ( .A(data[30]), .B(n1384), .Y(n576) );
  OAI21X1 U838 ( .A(n1382), .B(n2222), .C(n578), .Y(n976) );
  NAND2X1 U839 ( .A(data[31]), .B(n1384), .Y(n578) );
  OAI21X1 U842 ( .A(n2211), .B(n580), .C(n581), .Y(n977) );
  AOI22X1 U843 ( .A(l2_rw), .B(n580), .C(n1377), .D(n1329), .Y(n581) );
  OAI21X1 U846 ( .A(n584), .B(n1265), .C(n585), .Y(n978) );
  NAND2X1 U847 ( .A(mem_rw), .B(n584), .Y(n585) );
  OAI21X1 U849 ( .A(n1424), .B(n1219), .C(n587), .Y(n979) );
  AOI22X1 U850 ( .A(mem_enable), .B(n2190), .C(n2210), .D(n1302), .Y(n587) );
  AOI21X1 U854 ( .A(n2214), .B(RW), .C(n2191), .Y(n582) );
  NAND2X1 U859 ( .A(RW), .B(n1280), .Y(n591) );
  AOI22X1 U959 ( .A(N567), .B(n597), .C(remaining_l2_writes[7]), .D(n2209), 
        .Y(n596) );
  AOI22X1 U961 ( .A(N566), .B(n597), .C(remaining_l2_writes[6]), .D(n2209), 
        .Y(n599) );
  AOI22X1 U963 ( .A(N565), .B(n597), .C(remaining_l2_writes[5]), .D(n2209), 
        .Y(n600) );
  AOI22X1 U965 ( .A(N564), .B(n597), .C(remaining_l2_writes[4]), .D(n2209), 
        .Y(n601) );
  AOI22X1 U967 ( .A(N563), .B(n597), .C(remaining_l2_writes[3]), .D(n2209), 
        .Y(n602) );
  OAI21X1 U968 ( .A(n1271), .B(n2219), .C(n605), .Y(n1082) );
  AOI22X1 U969 ( .A(n606), .B(n2142), .C(N562), .D(n597), .Y(n605) );
  NOR2X1 U970 ( .A(l2_hit), .B(n2209), .Y(n606) );
  AOI22X1 U973 ( .A(N560), .B(n597), .C(remaining_l2_writes[0]), .D(n2209), 
        .Y(n607) );
  AOI22X1 U975 ( .A(N561), .B(n597), .C(remaining_l2_writes[1]), .D(n2209), 
        .Y(n608) );
  OAI21X1 U983 ( .A(n2151), .B(n1314), .C(n613), .Y(n1085) );
  NAND3X1 U984 ( .A(n1415), .B(STATE[0]), .C(n614), .Y(n613) );
  NAND3X1 U985 ( .A(n615), .B(n1294), .C(n1132), .Y(n1086) );
  AOI22X1 U986 ( .A(n2213), .B(n1415), .C(n2192), .D(STATE[2]), .Y(n616) );
  NAND2X1 U988 ( .A(l1_hit), .B(n2142), .Y(n615) );
  NAND3X1 U990 ( .A(n619), .B(n1317), .C(n1133), .Y(n1087) );
  AOI21X1 U991 ( .A(n2192), .B(STATE[1]), .C(n1288), .Y(n620) );
  OAI21X1 U993 ( .A(n621), .B(n2217), .C(n1423), .Y(n619) );
  NOR3X1 U996 ( .A(n1323), .B(n1329), .C(n1311), .Y(n621) );
  NOR3X1 U998 ( .A(n625), .B(remaining_l1_writes[5]), .C(
        remaining_l1_writes[4]), .Y(n624) );
  NOR3X1 U1000 ( .A(n626), .B(remaining_l1_writes[1]), .C(
        remaining_l1_writes[0]), .Y(n623) );
  NOR3X1 U1003 ( .A(n629), .B(remaining_l2_writes[5]), .C(
        remaining_l2_writes[4]), .Y(n628) );
  NOR3X1 U1005 ( .A(n630), .B(remaining_l2_writes[1]), .C(
        remaining_l2_writes[0]), .Y(n627) );
  OAI21X1 U1007 ( .A(n2148), .B(n1314), .C(n631), .Y(n1088) );
  OAI21X1 U1008 ( .A(n1288), .B(n632), .C(n1314), .Y(n631) );
  OAI21X1 U1009 ( .A(l1_hit), .B(n1317), .C(n633), .Y(n632) );
  NAND3X1 U1010 ( .A(n1415), .B(n2149), .C(n595), .Y(n633) );
  NAND3X1 U1016 ( .A(n635), .B(n1098), .C(n637), .Y(n612) );
  NOR3X1 U1017 ( .A(n1167), .B(n2145), .C(n2141), .Y(n637) );
  NAND3X1 U1023 ( .A(STATE[1]), .B(n2150), .C(n595), .Y(n610) );
  AOI21X1 U1027 ( .A(n595), .B(n593), .C(n2213), .Y(n636) );
  NAND3X1 U1029 ( .A(STATE[2]), .B(n2149), .C(n595), .Y(n589) );
  AOI21X1 U1033 ( .A(STATE[0]), .B(n614), .C(n1425), .Y(n393) );
  NOR3X1 U1038 ( .A(n2149), .B(STATE[3]), .C(n2150), .Y(n614) );
  NAND3X1 U1040 ( .A(n2146), .B(n2150), .C(STATE[1]), .Y(n332) );
  AOI21X1 U1077 ( .A(mem_rw), .B(mem_enable), .C(n2221), .Y(n641) );
  AOI22X1 U1079 ( .A(l1_rw), .B(l1_enable), .C(l2_enable), .D(l2_rw), .Y(n643)
         );
  AND2X2 U522 ( .A(n2145), .B(n1413), .Y(n346) );
  AND2X2 U523 ( .A(n2214), .B(n1413), .Y(n345) );
  AND2X2 U536 ( .A(n394), .B(n395), .Y(n875) );
  AND2X2 U559 ( .A(n1155), .B(n2143), .Y(n405) );
  AND2X2 U844 ( .A(n1249), .B(n1323), .Y(n580) );
  AND2X2 U848 ( .A(n1249), .B(n1219), .Y(n584) );
  AND2X2 U977 ( .A(n1378), .B(n1271), .Y(n597) );
  OR2X2 U999 ( .A(remaining_l1_writes[6]), .B(remaining_l1_writes[7]), .Y(n625) );
  OR2X2 U1001 ( .A(remaining_l1_writes[2]), .B(remaining_l1_writes[3]), .Y(
        n626) );
  OR2X2 U1004 ( .A(remaining_l2_writes[6]), .B(remaining_l2_writes[7]), .Y(
        n629) );
  OR2X2 U1006 ( .A(remaining_l2_writes[2]), .B(remaining_l2_writes[3]), .Y(
        n630) );
  AND2X2 U1031 ( .A(n2148), .B(n2151), .Y(n595) );
  AND2X2 U1032 ( .A(n2215), .B(n1277), .Y(n635) );
  CacheMemoryController_DW01_cmp6_0 eq_244 ( .A({start_write_addr[31:8], n1335, 
        n1336, start_write_addr[5], n1334, start_write_addr[3], 1'b0, 1'b0, 
        1'b0}), .B({addr_buffer[31:3], 1'b0, 1'b0, 1'b0}), .TC(1'b0), .EQ(N548) );
  CacheMemoryController_DW01_add_1 add_236 ( .A(start_write_addr), .B({1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0}), .CI(1'b0), .SUM({N544, 
        N543, N542, N541, N540, N539, N538, N537, N536, N535, N534, N533, N532, 
        N531, N530, N529, N528, N527, N526, N525, N524, N523, N522, N521, N520, 
        N519, N518, N517, N516, N515, N514, N513}) );
  BUFX2 U1082 ( .A(n1924), .Y(n1089) );
  BUFX2 U1083 ( .A(n1935), .Y(n1090) );
  BUFX2 U1084 ( .A(n1946), .Y(n1091) );
  BUFX2 U1085 ( .A(n1957), .Y(n1092) );
  BUFX2 U1086 ( .A(n1968), .Y(n1093) );
  BUFX2 U1087 ( .A(n1979), .Y(n1094) );
  BUFX2 U1088 ( .A(n1990), .Y(n1095) );
  BUFX2 U1089 ( .A(n2009), .Y(n1096) );
  BUFX2 U1090 ( .A(n1521), .Y(n1097) );
  BUFX2 U1091 ( .A(n636), .Y(n1098) );
  AND2X2 U1092 ( .A(start_write_addr[2]), .B(n1393), .Y(n1557) );
  INVX1 U1093 ( .A(n1557), .Y(n1099) );
  AND2X2 U1094 ( .A(start_write_addr[3]), .B(n1393), .Y(n1559) );
  INVX1 U1095 ( .A(n1559), .Y(n1100) );
  AND2X2 U1096 ( .A(n1334), .B(n1392), .Y(n1561) );
  INVX1 U1097 ( .A(n1561), .Y(n1101) );
  AND2X2 U1098 ( .A(start_write_addr[5]), .B(n1392), .Y(n1563) );
  INVX1 U1099 ( .A(n1563), .Y(n1102) );
  AND2X2 U1100 ( .A(n1336), .B(n1392), .Y(n1565) );
  INVX1 U1101 ( .A(n1565), .Y(n1103) );
  AND2X2 U1102 ( .A(n1335), .B(n1392), .Y(n1567) );
  INVX1 U1103 ( .A(n1567), .Y(n1104) );
  AND2X2 U1104 ( .A(start_write_addr[8]), .B(n1393), .Y(n1569) );
  INVX1 U1105 ( .A(n1569), .Y(n1105) );
  AND2X2 U1106 ( .A(start_write_addr[9]), .B(n1392), .Y(n1571) );
  INVX1 U1107 ( .A(n1571), .Y(n1106) );
  AND2X2 U1108 ( .A(start_write_addr[10]), .B(n1392), .Y(n1573) );
  INVX1 U1109 ( .A(n1573), .Y(n1107) );
  AND2X2 U1110 ( .A(start_write_addr[11]), .B(n1392), .Y(n1575) );
  INVX1 U1111 ( .A(n1575), .Y(n1108) );
  AND2X2 U1112 ( .A(start_write_addr[12]), .B(n1392), .Y(n1577) );
  INVX1 U1113 ( .A(n1577), .Y(n1109) );
  AND2X2 U1114 ( .A(start_write_addr[13]), .B(n1392), .Y(n1579) );
  INVX1 U1115 ( .A(n1579), .Y(n1110) );
  AND2X2 U1116 ( .A(start_write_addr[14]), .B(n1392), .Y(n1581) );
  INVX1 U1117 ( .A(n1581), .Y(n1111) );
  AND2X2 U1118 ( .A(start_write_addr[15]), .B(n1392), .Y(n1583) );
  INVX1 U1119 ( .A(n1583), .Y(n1112) );
  AND2X2 U1120 ( .A(start_write_addr[16]), .B(n1392), .Y(n1585) );
  INVX1 U1121 ( .A(n1585), .Y(n1113) );
  AND2X2 U1122 ( .A(start_write_addr[17]), .B(n1393), .Y(n1587) );
  INVX1 U1123 ( .A(n1587), .Y(n1114) );
  AND2X2 U1124 ( .A(start_write_addr[18]), .B(n1392), .Y(n1589) );
  INVX1 U1125 ( .A(n1589), .Y(n1115) );
  AND2X2 U1126 ( .A(start_write_addr[19]), .B(n1392), .Y(n1591) );
  INVX1 U1127 ( .A(n1591), .Y(n1116) );
  AND2X2 U1128 ( .A(start_write_addr[20]), .B(n1392), .Y(n1593) );
  INVX1 U1129 ( .A(n1593), .Y(n1117) );
  AND2X2 U1130 ( .A(start_write_addr[21]), .B(n1392), .Y(n1595) );
  INVX1 U1131 ( .A(n1595), .Y(n1118) );
  INVX1 U1132 ( .A(addr_buffer[27]), .Y(n1537) );
  INVX4 U1133 ( .A(n2154), .Y(n1390) );
  INVX4 U1134 ( .A(n1398), .Y(n1397) );
  INVX4 U1135 ( .A(n2193), .Y(n1398) );
  AND2X2 U1136 ( .A(n1619), .B(n1618), .Y(n1620) );
  INVX2 U1137 ( .A(n1376), .Y(n1373) );
  INVX4 U1138 ( .A(n1394), .Y(n1392) );
  INVX4 U1139 ( .A(n1390), .Y(n1389) );
  AND2X2 U1140 ( .A(addr_buffer[21]), .B(n1389), .Y(n1594) );
  INVX1 U1141 ( .A(n1298), .Y(n2193) );
  AND2X2 U1142 ( .A(addr_buffer[24]), .B(n1389), .Y(n1600) );
  AND2X2 U1143 ( .A(addr_buffer[23]), .B(n1389), .Y(n1598) );
  BUFX2 U1144 ( .A(addr_buffer[3]), .Y(n1119) );
  AND2X2 U1145 ( .A(addr_buffer[22]), .B(n1389), .Y(n1596) );
  AND2X2 U1146 ( .A(addr_buffer[31]), .B(n1388), .Y(n1602) );
  INVX4 U1147 ( .A(n1390), .Y(n1388) );
  AND2X2 U1148 ( .A(n331), .B(n1123), .Y(n1120) );
  OR2X2 U1149 ( .A(n1120), .B(n1121), .Y(n328) );
  AND2X1 U1150 ( .A(n1122), .B(n1124), .Y(n1121) );
  INVX1 U1151 ( .A(n2214), .Y(n1122) );
  AND2X2 U1152 ( .A(n1323), .B(n1122), .Y(n1123) );
  INVX1 U1153 ( .A(n1394), .Y(n1393) );
  INVX1 U1154 ( .A(n1518), .Y(n916) );
  AND2X2 U1155 ( .A(n2255), .B(n2218), .Y(n1124) );
  INVX8 U1156 ( .A(n1322), .Y(n1323) );
  INVX1 U1157 ( .A(n1311), .Y(n2255) );
  INVX1 U1158 ( .A(n1329), .Y(n2218) );
  INVX1 U1159 ( .A(n383), .Y(n1125) );
  INVX1 U1160 ( .A(start_write_addr[2]), .Y(n1524) );
  OR2X2 U1161 ( .A(n385), .B(n2213), .Y(n383) );
  INVX1 U1162 ( .A(n1119), .Y(n1645) );
  INVX2 U1163 ( .A(n1331), .Y(n1332) );
  AND2X2 U1164 ( .A(start_write_addr[22]), .B(n1392), .Y(n1597) );
  INVX1 U1165 ( .A(n1597), .Y(n1126) );
  AND2X2 U1166 ( .A(start_write_addr[23]), .B(n1392), .Y(n1599) );
  INVX1 U1167 ( .A(n1599), .Y(n1127) );
  AND2X2 U1168 ( .A(start_write_addr[24]), .B(n1392), .Y(n1601) );
  INVX1 U1169 ( .A(n1601), .Y(n1128) );
  AND2X2 U1170 ( .A(start_write_addr[31]), .B(n1392), .Y(n1603) );
  INVX1 U1171 ( .A(n1603), .Y(n1129) );
  OR2X2 U1172 ( .A(addr_buffer[1]), .B(addr_buffer[5]), .Y(n1622) );
  INVX1 U1173 ( .A(n1622), .Y(n1130) );
  AND2X1 U1174 ( .A(n2218), .B(n1311), .Y(n402) );
  INVX1 U1175 ( .A(n402), .Y(n1131) );
  BUFX2 U1176 ( .A(n616), .Y(n1132) );
  BUFX2 U1177 ( .A(n620), .Y(n1133) );
  AND2X1 U1178 ( .A(N516), .B(n1378), .Y(n1520) );
  INVX1 U1179 ( .A(n1520), .Y(n1134) );
  AND2X2 U1180 ( .A(addr_buffer[2]), .B(n1388), .Y(n1556) );
  INVX1 U1181 ( .A(n1556), .Y(n1135) );
  AND2X2 U1182 ( .A(n1388), .B(n1119), .Y(n1558) );
  INVX1 U1183 ( .A(n1558), .Y(n1136) );
  AND2X2 U1184 ( .A(addr_buffer[4]), .B(n1388), .Y(n1560) );
  INVX1 U1185 ( .A(n1560), .Y(n1137) );
  AND2X2 U1186 ( .A(addr_buffer[5]), .B(n1388), .Y(n1562) );
  INVX1 U1187 ( .A(n1562), .Y(n1138) );
  AND2X2 U1188 ( .A(addr_buffer[6]), .B(n1388), .Y(n1564) );
  INVX1 U1189 ( .A(n1564), .Y(n1139) );
  AND2X2 U1190 ( .A(addr_buffer[7]), .B(n1389), .Y(n1566) );
  INVX1 U1191 ( .A(n1566), .Y(n1140) );
  AND2X2 U1192 ( .A(addr_buffer[8]), .B(n1389), .Y(n1568) );
  INVX1 U1193 ( .A(n1568), .Y(n1141) );
  AND2X2 U1194 ( .A(addr_buffer[9]), .B(n1389), .Y(n1570) );
  INVX1 U1195 ( .A(n1570), .Y(n1142) );
  AND2X2 U1196 ( .A(addr_buffer[10]), .B(n1389), .Y(n1572) );
  INVX1 U1197 ( .A(n1572), .Y(n1143) );
  AND2X2 U1198 ( .A(addr_buffer[11]), .B(n1389), .Y(n1574) );
  INVX1 U1199 ( .A(n1574), .Y(n1144) );
  AND2X2 U1200 ( .A(addr_buffer[12]), .B(n1389), .Y(n1576) );
  INVX1 U1201 ( .A(n1576), .Y(n1145) );
  AND2X2 U1202 ( .A(addr_buffer[13]), .B(n1389), .Y(n1578) );
  INVX1 U1203 ( .A(n1578), .Y(n1146) );
  AND2X2 U1204 ( .A(addr_buffer[14]), .B(n1389), .Y(n1580) );
  INVX1 U1205 ( .A(n1580), .Y(n1147) );
  AND2X2 U1206 ( .A(addr_buffer[15]), .B(n1389), .Y(n1582) );
  INVX1 U1207 ( .A(n1582), .Y(n1148) );
  AND2X2 U1208 ( .A(addr_buffer[16]), .B(n1389), .Y(n1584) );
  INVX1 U1209 ( .A(n1584), .Y(n1149) );
  AND2X2 U1210 ( .A(addr_buffer[17]), .B(n1389), .Y(n1586) );
  INVX1 U1211 ( .A(n1586), .Y(n1150) );
  AND2X2 U1212 ( .A(addr_buffer[18]), .B(n1389), .Y(n1588) );
  INVX1 U1213 ( .A(n1588), .Y(n1151) );
  AND2X2 U1214 ( .A(addr_buffer[19]), .B(n1389), .Y(n1590) );
  INVX1 U1215 ( .A(n1590), .Y(n1152) );
  AND2X2 U1216 ( .A(addr_buffer[20]), .B(n1389), .Y(n1592) );
  INVX1 U1217 ( .A(n1592), .Y(n1153) );
  AND2X2 U1218 ( .A(n1615), .B(n1614), .Y(n1616) );
  INVX1 U1219 ( .A(n1616), .Y(n1154) );
  AND2X2 U1220 ( .A(n1553), .B(n2145), .Y(n392) );
  INVX1 U1221 ( .A(n392), .Y(n1155) );
  INVX1 U1222 ( .A(n392), .Y(n1156) );
  INVX1 U1223 ( .A(n1594), .Y(n1157) );
  INVX1 U1224 ( .A(n1596), .Y(n1158) );
  INVX1 U1225 ( .A(n1598), .Y(n1159) );
  INVX1 U1226 ( .A(n1600), .Y(n1160) );
  INVX1 U1227 ( .A(n1602), .Y(n1161) );
  OR2X1 U1228 ( .A(addr_buffer[4]), .B(n1225), .Y(n1647) );
  INVX1 U1229 ( .A(n1647), .Y(n1162) );
  OR2X1 U1230 ( .A(addr_buffer[2]), .B(addr_buffer[4]), .Y(n1650) );
  INVX1 U1231 ( .A(n1650), .Y(n1163) );
  OR2X1 U1232 ( .A(l2_enable), .B(n2216), .Y(n398) );
  INVX1 U1233 ( .A(n398), .Y(n1164) );
  BUFX2 U1234 ( .A(n1549), .Y(n1165) );
  BUFX2 U1235 ( .A(n1632), .Y(n1166) );
  AND2X1 U1236 ( .A(n1268), .B(n1274), .Y(n638) );
  INVX1 U1237 ( .A(n638), .Y(n1167) );
  BUFX2 U1238 ( .A(n1621), .Y(n1168) );
  BUFX2 U1239 ( .A(n1631), .Y(n1169) );
  BUFX2 U1240 ( .A(n1548), .Y(n1170) );
  BUFX2 U1241 ( .A(n1630), .Y(n1171) );
  INVX1 U1242 ( .A(n1174), .Y(n1172) );
  INVX1 U1243 ( .A(n1172), .Y(n1173) );
  INVX1 U1244 ( .A(n1620), .Y(n1174) );
  BUFX2 U1245 ( .A(n1156), .Y(n1175) );
  INVX1 U1246 ( .A(n1535), .Y(n1553) );
  INVX1 U1247 ( .A(n1178), .Y(n1176) );
  INVX1 U1248 ( .A(n1176), .Y(n1177) );
  AND2X1 U1249 ( .A(n1323), .B(n1255), .Y(n618) );
  INVX1 U1250 ( .A(n618), .Y(n1178) );
  INVX1 U1251 ( .A(n1181), .Y(n1179) );
  INVX1 U1252 ( .A(n1179), .Y(n1180) );
  AND2X1 U1253 ( .A(n2149), .B(n2150), .Y(n253) );
  INVX1 U1254 ( .A(n253), .Y(n1181) );
  INVX1 U1255 ( .A(n1184), .Y(n1182) );
  INVX1 U1256 ( .A(n1182), .Y(n1183) );
  BUFX2 U1257 ( .A(n589), .Y(n1184) );
  INVX1 U1258 ( .A(n1187), .Y(n1185) );
  INVX1 U1259 ( .A(n1185), .Y(n1186) );
  AND2X1 U1260 ( .A(n2166), .B(N549), .Y(n2156) );
  INVX1 U1261 ( .A(n2156), .Y(n1187) );
  INVX1 U1262 ( .A(n1190), .Y(n1188) );
  INVX1 U1263 ( .A(n1188), .Y(n1189) );
  AND2X1 U1264 ( .A(n2167), .B(n2165), .Y(n2157) );
  INVX1 U1265 ( .A(n2157), .Y(n1190) );
  INVX1 U1266 ( .A(n1193), .Y(n1191) );
  INVX1 U1267 ( .A(n1191), .Y(n1192) );
  AND2X1 U1268 ( .A(n2168), .B(n2164), .Y(n2158) );
  INVX1 U1269 ( .A(n2158), .Y(n1193) );
  INVX1 U1270 ( .A(n1196), .Y(n1194) );
  INVX1 U1271 ( .A(n1194), .Y(n1195) );
  AND2X1 U1272 ( .A(n2169), .B(n2163), .Y(n2159) );
  INVX1 U1273 ( .A(n2159), .Y(n1196) );
  INVX1 U1274 ( .A(n1199), .Y(n1197) );
  INVX1 U1275 ( .A(n1197), .Y(n1198) );
  AND2X1 U1276 ( .A(n2181), .B(N560), .Y(n2171) );
  INVX1 U1277 ( .A(n2171), .Y(n1199) );
  INVX1 U1278 ( .A(n1202), .Y(n1200) );
  INVX1 U1279 ( .A(n1200), .Y(n1201) );
  AND2X1 U1280 ( .A(n2182), .B(n2180), .Y(n2172) );
  INVX1 U1281 ( .A(n2172), .Y(n1202) );
  INVX1 U1282 ( .A(n1205), .Y(n1203) );
  INVX1 U1283 ( .A(n1203), .Y(n1204) );
  AND2X1 U1284 ( .A(n2183), .B(n2179), .Y(n2173) );
  INVX1 U1285 ( .A(n2173), .Y(n1205) );
  INVX1 U1286 ( .A(n1208), .Y(n1206) );
  INVX1 U1287 ( .A(n1206), .Y(n1207) );
  AND2X1 U1288 ( .A(n2184), .B(n2178), .Y(n2174) );
  INVX1 U1289 ( .A(n2174), .Y(n1208) );
  INVX1 U1290 ( .A(n1211), .Y(n1209) );
  INVX1 U1291 ( .A(n1209), .Y(n1210) );
  AND2X1 U1292 ( .A(n1554), .B(n1423), .Y(n186) );
  INVX1 U1293 ( .A(n186), .Y(n1211) );
  INVX1 U1294 ( .A(n1214), .Y(n1212) );
  INVX1 U1295 ( .A(n1212), .Y(n1213) );
  AND2X1 U1296 ( .A(N98), .B(n2141), .Y(n327) );
  INVX1 U1297 ( .A(n327), .Y(n1214) );
  INVX1 U1298 ( .A(n1217), .Y(n1215) );
  INVX1 U1299 ( .A(n1215), .Y(n1216) );
  AND2X1 U1300 ( .A(n2145), .B(n1329), .Y(n397) );
  INVX1 U1301 ( .A(n397), .Y(n1217) );
  INVX1 U1302 ( .A(n1220), .Y(n1218) );
  INVX1 U1303 ( .A(n1218), .Y(n1219) );
  AND2X1 U1304 ( .A(n2216), .B(n1329), .Y(n586) );
  INVX1 U1305 ( .A(n586), .Y(n1220) );
  INVX1 U1306 ( .A(n1223), .Y(n1221) );
  INVX1 U1307 ( .A(n1221), .Y(n1222) );
  INVX1 U1308 ( .A(n383), .Y(n1223) );
  INVX1 U1309 ( .A(n1226), .Y(n1224) );
  INVX1 U1310 ( .A(n1224), .Y(n1225) );
  AND2X1 U1311 ( .A(n1646), .B(n1645), .Y(n1649) );
  INVX1 U1312 ( .A(n1649), .Y(n1226) );
  INVX1 U1313 ( .A(n1229), .Y(n1227) );
  INVX1 U1314 ( .A(n1227), .Y(n1228) );
  AND2X1 U1315 ( .A(n1634), .B(n1633), .Y(n1644) );
  INVX1 U1316 ( .A(n1644), .Y(n1229) );
  INVX1 U1317 ( .A(n1232), .Y(n1230) );
  INVX1 U1318 ( .A(n1230), .Y(n1231) );
  AND2X1 U1319 ( .A(n1538), .B(n1537), .Y(n1613) );
  INVX1 U1320 ( .A(n1613), .Y(n1232) );
  INVX1 U1321 ( .A(n1235), .Y(n1233) );
  INVX1 U1322 ( .A(n1233), .Y(n1234) );
  OR2X1 U1323 ( .A(n2140), .B(n1265), .Y(n381) );
  INVX1 U1324 ( .A(n381), .Y(n1235) );
  INVX1 U1325 ( .A(n1238), .Y(n1236) );
  INVX1 U1326 ( .A(n1236), .Y(n1237) );
  BUFX2 U1327 ( .A(n2254), .Y(n1238) );
  INVX1 U1328 ( .A(n1241), .Y(n1239) );
  INVX1 U1329 ( .A(n1239), .Y(n1240) );
  BUFX2 U1330 ( .A(n1534), .Y(n1241) );
  INVX1 U1331 ( .A(n1244), .Y(n1242) );
  INVX1 U1332 ( .A(n1242), .Y(n1243) );
  AND2X1 U1333 ( .A(n1540), .B(n1539), .Y(n1617) );
  INVX1 U1334 ( .A(n1617), .Y(n1244) );
  INVX1 U1335 ( .A(n1247), .Y(n1245) );
  INVX1 U1336 ( .A(n1245), .Y(n1246) );
  AND2X1 U1337 ( .A(n1546), .B(n1545), .Y(n1623) );
  INVX1 U1338 ( .A(n1623), .Y(n1247) );
  INVX1 U1339 ( .A(n1250), .Y(n1248) );
  INVX1 U1340 ( .A(n1248), .Y(n1249) );
  BUFX2 U1341 ( .A(n582), .Y(n1250) );
  INVX1 U1342 ( .A(n1253), .Y(n1251) );
  INVX1 U1343 ( .A(n1251), .Y(n1252) );
  BUFX2 U1344 ( .A(n338), .Y(n1253) );
  INVX1 U1345 ( .A(n1256), .Y(n1254) );
  INVX1 U1346 ( .A(n1254), .Y(n1255) );
  AND2X1 U1347 ( .A(n614), .B(n2148), .Y(n324) );
  INVX1 U1348 ( .A(n324), .Y(n1256) );
  BUFX2 U1349 ( .A(n385), .Y(n1257) );
  INVX1 U1350 ( .A(n1258), .Y(n385) );
  INVX1 U1351 ( .A(n1277), .Y(n1259) );
  INVX1 U1352 ( .A(n1175), .Y(n1260) );
  INVX1 U1353 ( .A(n2215), .Y(n1261) );
  NOR2X1 U1354 ( .A(n1261), .B(n1262), .Y(n1258) );
  NOR2X1 U1355 ( .A(n1259), .B(n1260), .Y(n1263) );
  INVX1 U1356 ( .A(n1263), .Y(n1262) );
  INVX1 U1357 ( .A(n1177), .Y(n2215) );
  INVX1 U1358 ( .A(n1266), .Y(n1264) );
  INVX1 U1359 ( .A(n1264), .Y(n1265) );
  AND2X1 U1360 ( .A(n2214), .B(n1419), .Y(n390) );
  INVX1 U1361 ( .A(n390), .Y(n1266) );
  INVX1 U1362 ( .A(n1269), .Y(n1267) );
  INVX1 U1363 ( .A(n1267), .Y(n1268) );
  BUFX2 U1364 ( .A(n248), .Y(n1269) );
  INVX1 U1365 ( .A(n1272), .Y(n1270) );
  INVX1 U1366 ( .A(n1270), .Y(n1271) );
  AND2X2 U1367 ( .A(n2143), .B(n1216), .Y(n603) );
  INVX1 U1368 ( .A(n603), .Y(n1272) );
  INVX1 U1369 ( .A(n1275), .Y(n1273) );
  INVX1 U1370 ( .A(n1273), .Y(n1274) );
  BUFX2 U1371 ( .A(n610), .Y(n1275) );
  INVX1 U1372 ( .A(n1278), .Y(n1276) );
  INVX1 U1373 ( .A(n1276), .Y(n1277) );
  BUFX2 U1374 ( .A(n393), .Y(n1278) );
  INVX1 U1375 ( .A(n1281), .Y(n1279) );
  INVX1 U1376 ( .A(n1279), .Y(n1280) );
  BUFX2 U1377 ( .A(n579), .Y(n1281) );
  NAND2X1 U1378 ( .A(n1536), .B(n1282), .Y(n579) );
  NAND2X1 U1379 ( .A(n593), .B(n594), .Y(n1283) );
  INVX1 U1380 ( .A(n1283), .Y(n1282) );
  OR2X1 U1381 ( .A(read), .B(write), .Y(n593) );
  AND2X1 U1382 ( .A(n595), .B(n1423), .Y(n594) );
  INVX1 U1383 ( .A(n1180), .Y(n1536) );
  INVX1 U1384 ( .A(n1286), .Y(n1284) );
  INVX1 U1385 ( .A(n1284), .Y(n1285) );
  AND2X1 U1386 ( .A(n1637), .B(n1422), .Y(n1656) );
  INVX1 U1387 ( .A(n1656), .Y(n1286) );
  INVX1 U1388 ( .A(n1289), .Y(n1287) );
  INVX1 U1389 ( .A(n1287), .Y(n1288) );
  AND2X2 U1390 ( .A(n1320), .B(n1265), .Y(n583) );
  INVX1 U1391 ( .A(n583), .Y(n1289) );
  INVX1 U1392 ( .A(n1292), .Y(n1290) );
  INVX1 U1393 ( .A(n1290), .Y(n1291) );
  AND2X1 U1394 ( .A(n2146), .B(n1536), .Y(n191) );
  INVX1 U1395 ( .A(n191), .Y(n1292) );
  INVX1 U1396 ( .A(n1295), .Y(n1293) );
  INVX1 U1397 ( .A(n1293), .Y(n1294) );
  AND2X2 U1398 ( .A(n1415), .B(n1177), .Y(n400) );
  INVX1 U1399 ( .A(n400), .Y(n1295) );
  INVX1 U1400 ( .A(n321), .Y(n1296) );
  INVX1 U1401 ( .A(n1296), .Y(n1297) );
  INVX1 U1402 ( .A(n1296), .Y(n1298) );
  NAND2X1 U1403 ( .A(n328), .B(n1299), .Y(n321) );
  NAND2X1 U1404 ( .A(n1415), .B(n1213), .Y(n1300) );
  INVX1 U1405 ( .A(n1300), .Y(n1299) );
  INVX1 U1406 ( .A(n1426), .Y(n1415) );
  INVX1 U1407 ( .A(n1303), .Y(n1301) );
  INVX1 U1408 ( .A(n1301), .Y(n1302) );
  AND2X2 U1409 ( .A(n1249), .B(n1183), .Y(n401) );
  INVX1 U1410 ( .A(n401), .Y(n1303) );
  INVX1 U1411 ( .A(n1306), .Y(n1304) );
  INVX1 U1412 ( .A(n1304), .Y(n1305) );
  AND2X1 U1413 ( .A(n2170), .B(n2162), .Y(n2160) );
  INVX1 U1414 ( .A(n2160), .Y(n1306) );
  INVX1 U1415 ( .A(n1309), .Y(n1307) );
  INVX1 U1416 ( .A(n1307), .Y(n1308) );
  AND2X1 U1417 ( .A(n2185), .B(n2177), .Y(n2175) );
  INVX1 U1418 ( .A(n2175), .Y(n1309) );
  INVX1 U1419 ( .A(n1312), .Y(n1310) );
  INVX1 U1420 ( .A(n1310), .Y(n1311) );
  AND2X1 U1421 ( .A(n623), .B(n624), .Y(n335) );
  INVX1 U1422 ( .A(n335), .Y(n1312) );
  INVX1 U1423 ( .A(n1315), .Y(n1313) );
  INVX1 U1424 ( .A(n1313), .Y(n1314) );
  BUFX2 U1425 ( .A(n612), .Y(n1315) );
  INVX1 U1426 ( .A(n1318), .Y(n1316) );
  INVX1 U1427 ( .A(n1316), .Y(n1317) );
  AND2X1 U1428 ( .A(n1415), .B(n1441), .Y(n410) );
  INVX1 U1429 ( .A(n410), .Y(n1318) );
  INVX1 U1430 ( .A(n1321), .Y(n1319) );
  INVX1 U1431 ( .A(n1319), .Y(n1320) );
  AND2X1 U1432 ( .A(n2145), .B(n1415), .Y(n379) );
  INVX1 U1433 ( .A(n379), .Y(n1321) );
  INVX1 U1434 ( .A(n1324), .Y(n1322) );
  BUFX2 U1435 ( .A(n332), .Y(n1324) );
  INVX1 U1436 ( .A(n1327), .Y(n1325) );
  INVX1 U1437 ( .A(n1325), .Y(n1326) );
  AND2X2 U1438 ( .A(n2143), .B(n1252), .Y(n1529) );
  INVX1 U1439 ( .A(n1529), .Y(n1327) );
  INVX1 U1440 ( .A(n1330), .Y(n1328) );
  INVX1 U1441 ( .A(n1328), .Y(n1329) );
  AND2X1 U1442 ( .A(n627), .B(n628), .Y(n336) );
  INVX1 U1443 ( .A(n336), .Y(n1330) );
  INVX1 U1444 ( .A(n1333), .Y(n1331) );
  BUFX2 U1445 ( .A(n404), .Y(n1333) );
  BUFX2 U1446 ( .A(start_write_addr[4]), .Y(n1334) );
  BUFX2 U1447 ( .A(start_write_addr[7]), .Y(n1335) );
  BUFX2 U1448 ( .A(start_write_addr[6]), .Y(n1336) );
  INVX1 U1449 ( .A(N544), .Y(n1533) );
  INVX8 U1450 ( .A(n1340), .Y(n1337) );
  INVX8 U1451 ( .A(n1340), .Y(n1338) );
  INVX8 U1452 ( .A(n1340), .Y(n1339) );
  INVX8 U1453 ( .A(n1519), .Y(n1340) );
  INVX8 U1454 ( .A(n1344), .Y(n1341) );
  INVX8 U1455 ( .A(n1344), .Y(n1342) );
  INVX8 U1456 ( .A(n1344), .Y(n1343) );
  INVX8 U1457 ( .A(n1530), .Y(n1344) );
  INVX8 U1458 ( .A(n1348), .Y(n1345) );
  INVX8 U1459 ( .A(n1348), .Y(n1346) );
  INVX8 U1460 ( .A(n1348), .Y(n1347) );
  INVX8 U1461 ( .A(n1998), .Y(n1348) );
  INVX8 U1462 ( .A(n1352), .Y(n1349) );
  INVX8 U1463 ( .A(n1352), .Y(n1350) );
  INVX8 U1464 ( .A(n1352), .Y(n1351) );
  INVX8 U1465 ( .A(n1999), .Y(n1352) );
  INVX8 U1466 ( .A(n1356), .Y(n1353) );
  INVX8 U1467 ( .A(n1356), .Y(n1354) );
  INVX8 U1468 ( .A(n1356), .Y(n1355) );
  INVX8 U1469 ( .A(n2000), .Y(n1356) );
  INVX8 U1470 ( .A(n1360), .Y(n1357) );
  INVX8 U1471 ( .A(n1360), .Y(n1358) );
  INVX8 U1472 ( .A(n1360), .Y(n1359) );
  INVX8 U1473 ( .A(n2001), .Y(n1360) );
  INVX8 U1474 ( .A(n1364), .Y(n1361) );
  INVX8 U1475 ( .A(n1364), .Y(n1362) );
  INVX8 U1476 ( .A(n1364), .Y(n1363) );
  INVX8 U1477 ( .A(n2002), .Y(n1364) );
  INVX8 U1478 ( .A(n1368), .Y(n1365) );
  INVX8 U1479 ( .A(n1368), .Y(n1366) );
  INVX8 U1480 ( .A(n1368), .Y(n1367) );
  INVX8 U1481 ( .A(n2003), .Y(n1368) );
  INVX8 U1482 ( .A(n1372), .Y(n1369) );
  INVX8 U1483 ( .A(n1372), .Y(n1370) );
  INVX8 U1484 ( .A(n1372), .Y(n1371) );
  INVX8 U1485 ( .A(n2004), .Y(n1372) );
  INVX8 U1486 ( .A(n1376), .Y(n1374) );
  INVX8 U1487 ( .A(n1376), .Y(n1375) );
  INVX8 U1488 ( .A(n2005), .Y(n1376) );
  INVX8 U1489 ( .A(n1379), .Y(n1377) );
  INVX8 U1490 ( .A(n1379), .Y(n1378) );
  INVX8 U1491 ( .A(n2144), .Y(n1379) );
  INVX8 U1492 ( .A(n1387), .Y(n1380) );
  INVX8 U1493 ( .A(n1387), .Y(n1381) );
  INVX8 U1494 ( .A(n1387), .Y(n1382) );
  INVX8 U1495 ( .A(n1386), .Y(n1383) );
  INVX8 U1496 ( .A(n1386), .Y(n1384) );
  INVX8 U1497 ( .A(n1386), .Y(n1385) );
  INVX8 U1498 ( .A(n2147), .Y(n1386) );
  INVX8 U1499 ( .A(n2147), .Y(n1387) );
  INVX8 U1500 ( .A(n1394), .Y(n1391) );
  INVX8 U1501 ( .A(n2155), .Y(n1394) );
  INVX8 U1502 ( .A(n1398), .Y(n1395) );
  INVX8 U1503 ( .A(n1398), .Y(n1396) );
  INVX8 U1504 ( .A(n1402), .Y(n1399) );
  INVX8 U1505 ( .A(n1402), .Y(n1400) );
  INVX8 U1506 ( .A(n1402), .Y(n1401) );
  INVX8 U1507 ( .A(n2220), .Y(n1402) );
  INVX8 U1508 ( .A(n1406), .Y(n1403) );
  INVX8 U1509 ( .A(n1406), .Y(n1404) );
  INVX8 U1510 ( .A(n1406), .Y(n1405) );
  INVX8 U1511 ( .A(n346), .Y(n1406) );
  INVX8 U1512 ( .A(n1410), .Y(n1407) );
  INVX8 U1513 ( .A(n1410), .Y(n1408) );
  INVX8 U1514 ( .A(n1410), .Y(n1409) );
  INVX8 U1515 ( .A(n345), .Y(n1410) );
  INVX8 U1516 ( .A(n1414), .Y(n1411) );
  INVX8 U1517 ( .A(n1414), .Y(n1412) );
  INVX8 U1518 ( .A(n1414), .Y(n1413) );
  INVX8 U1519 ( .A(n343), .Y(n1414) );
  INVX8 U1520 ( .A(n1426), .Y(n1416) );
  INVX8 U1521 ( .A(n1426), .Y(n1417) );
  INVX8 U1522 ( .A(n1425), .Y(n1418) );
  INVX8 U1523 ( .A(n1425), .Y(n1419) );
  INVX8 U1524 ( .A(n1425), .Y(n1420) );
  INVX8 U1525 ( .A(n1424), .Y(n1421) );
  INVX8 U1526 ( .A(n1424), .Y(n1422) );
  INVX8 U1527 ( .A(n1424), .Y(n1423) );
  INVX8 U1528 ( .A(reset_b), .Y(n1424) );
  INVX8 U1529 ( .A(reset_b), .Y(n1425) );
  INVX8 U1530 ( .A(reset_b), .Y(n1426) );
  INVX8 U1531 ( .A(reset_b), .Y(n1427) );
  INVX8 U1532 ( .A(reset_b), .Y(n1428) );
  INVX8 U1533 ( .A(reset_b), .Y(n1429) );
  INVX8 U1534 ( .A(reset_b), .Y(n1430) );
  INVX8 U1535 ( .A(reset_b), .Y(n1431) );
  INVX2 U1536 ( .A(STATE[1]), .Y(n2149) );
  INVX2 U1537 ( .A(STATE[2]), .Y(n2150) );
  INVX2 U1538 ( .A(n1280), .Y(n2147) );
  MUX2X1 U1539 ( .B(addr_buffer[23]), .A(addr[23]), .S(n1380), .Y(n1432) );
  INVX2 U1540 ( .A(n1432), .Y(n936) );
  MUX2X1 U1541 ( .B(addr_buffer[25]), .A(addr[25]), .S(n1380), .Y(n1433) );
  INVX2 U1542 ( .A(n1433), .Y(n938) );
  MUX2X1 U1543 ( .B(addr_buffer[24]), .A(addr[24]), .S(n1380), .Y(n1434) );
  INVX2 U1544 ( .A(n1434), .Y(n937) );
  MUX2X1 U1545 ( .B(addr_buffer[18]), .A(addr[18]), .S(n1380), .Y(n1435) );
  INVX2 U1546 ( .A(n1435), .Y(n931) );
  MUX2X1 U1547 ( .B(addr_buffer[20]), .A(addr[20]), .S(n1380), .Y(n1436) );
  INVX2 U1548 ( .A(n1436), .Y(n933) );
  MUX2X1 U1549 ( .B(addr_buffer[19]), .A(addr[19]), .S(n1380), .Y(n1437) );
  INVX2 U1550 ( .A(n1437), .Y(n932) );
  INVX2 U1551 ( .A(STATE[0]), .Y(n2148) );
  INVX2 U1552 ( .A(STATE[3]), .Y(n2151) );
  NAND2X1 U1553 ( .A(STATE[0]), .B(n2151), .Y(n1438) );
  INVX2 U1554 ( .A(n1438), .Y(n2146) );
  NAND3X1 U1555 ( .A(STATE[2]), .B(n2149), .C(n2146), .Y(n338) );
  INVX2 U1556 ( .A(n1252), .Y(n2145) );
  INVX2 U1557 ( .A(n1320), .Y(n2144) );
  OAI21X1 U1558 ( .A(n1274), .B(l1_hit), .C(n1423), .Y(n1439) );
  INVX2 U1559 ( .A(n1439), .Y(n2143) );
  MUX2X1 U1560 ( .B(addr_buffer[31]), .A(addr[31]), .S(n1380), .Y(n1440) );
  INVX2 U1561 ( .A(n1440), .Y(n944) );
  INVX2 U1562 ( .A(n1274), .Y(n1441) );
  MUX2X1 U1563 ( .B(addr_buffer[30]), .A(addr[30]), .S(n1381), .Y(n1442) );
  INVX2 U1564 ( .A(n1442), .Y(n943) );
  INVX2 U1565 ( .A(n1317), .Y(n2142) );
  NAND2X1 U1566 ( .A(n1326), .B(n2142), .Y(n1443) );
  INVX2 U1567 ( .A(n1443), .Y(n1530) );
  INVX2 U1568 ( .A(n1326), .Y(n1519) );
  AOI22X1 U1569 ( .A(n1342), .B(addr_buffer[30]), .C(n1337), .D(
        start_write_addr[30]), .Y(n1445) );
  NAND2X1 U1570 ( .A(n1378), .B(N543), .Y(n1444) );
  NAND2X1 U1571 ( .A(n1444), .B(n1445), .Y(n885) );
  MUX2X1 U1572 ( .B(addr_buffer[29]), .A(addr[29]), .S(n1381), .Y(n1446) );
  INVX2 U1573 ( .A(n1446), .Y(n942) );
  AOI22X1 U1574 ( .A(n1341), .B(addr_buffer[29]), .C(n1337), .D(
        start_write_addr[29]), .Y(n1448) );
  NAND2X1 U1575 ( .A(N542), .B(n1377), .Y(n1447) );
  NAND2X1 U1576 ( .A(n1448), .B(n1447), .Y(n886) );
  MUX2X1 U1577 ( .B(addr_buffer[28]), .A(addr[28]), .S(n1380), .Y(n1449) );
  INVX2 U1578 ( .A(n1449), .Y(n941) );
  AOI22X1 U1579 ( .A(n1341), .B(addr_buffer[28]), .C(n1337), .D(
        start_write_addr[28]), .Y(n1451) );
  NAND2X1 U1580 ( .A(N541), .B(n1377), .Y(n1450) );
  NAND2X1 U1581 ( .A(n1451), .B(n1450), .Y(n887) );
  MUX2X1 U1582 ( .B(addr_buffer[27]), .A(addr[27]), .S(n1381), .Y(n1452) );
  INVX2 U1583 ( .A(n1452), .Y(n940) );
  AOI22X1 U1584 ( .A(n1341), .B(addr_buffer[27]), .C(n1337), .D(
        start_write_addr[27]), .Y(n1454) );
  NAND2X1 U1585 ( .A(N540), .B(n1377), .Y(n1453) );
  NAND2X1 U1586 ( .A(n1454), .B(n1453), .Y(n888) );
  MUX2X1 U1587 ( .B(addr_buffer[26]), .A(addr[26]), .S(n1381), .Y(n1455) );
  INVX2 U1588 ( .A(n1455), .Y(n939) );
  AOI22X1 U1589 ( .A(n1341), .B(addr_buffer[26]), .C(n1337), .D(
        start_write_addr[26]), .Y(n1457) );
  NAND2X1 U1590 ( .A(N539), .B(n1377), .Y(n1456) );
  NAND2X1 U1591 ( .A(n1457), .B(n1456), .Y(n889) );
  AOI22X1 U1592 ( .A(n1341), .B(addr_buffer[25]), .C(n1337), .D(
        start_write_addr[25]), .Y(n1459) );
  NAND2X1 U1593 ( .A(N538), .B(n1377), .Y(n1458) );
  NAND2X1 U1594 ( .A(n1459), .B(n1458), .Y(n890) );
  AOI22X1 U1595 ( .A(n1341), .B(addr_buffer[24]), .C(n1337), .D(
        start_write_addr[24]), .Y(n1461) );
  NAND2X1 U1596 ( .A(N537), .B(n1377), .Y(n1460) );
  NAND2X1 U1597 ( .A(n1461), .B(n1460), .Y(n891) );
  AOI22X1 U1598 ( .A(n1341), .B(addr_buffer[23]), .C(n1337), .D(
        start_write_addr[23]), .Y(n1463) );
  NAND2X1 U1599 ( .A(N536), .B(n1377), .Y(n1462) );
  NAND2X1 U1600 ( .A(n1463), .B(n1462), .Y(n892) );
  MUX2X1 U1601 ( .B(addr_buffer[22]), .A(addr[22]), .S(n1380), .Y(n1464) );
  INVX2 U1602 ( .A(n1464), .Y(n935) );
  AOI22X1 U1603 ( .A(n1341), .B(addr_buffer[22]), .C(n1337), .D(
        start_write_addr[22]), .Y(n1466) );
  NAND2X1 U1604 ( .A(N535), .B(n1377), .Y(n1465) );
  NAND2X1 U1605 ( .A(n1466), .B(n1465), .Y(n893) );
  MUX2X1 U1606 ( .B(addr_buffer[21]), .A(addr[21]), .S(n1381), .Y(n1467) );
  INVX2 U1607 ( .A(n1467), .Y(n934) );
  AOI22X1 U1608 ( .A(n1341), .B(addr_buffer[21]), .C(n1337), .D(
        start_write_addr[21]), .Y(n1469) );
  NAND2X1 U1609 ( .A(N534), .B(n1377), .Y(n1468) );
  NAND2X1 U1610 ( .A(n1469), .B(n1468), .Y(n894) );
  AOI22X1 U1611 ( .A(n1341), .B(addr_buffer[20]), .C(n1337), .D(
        start_write_addr[20]), .Y(n1471) );
  NAND2X1 U1612 ( .A(N533), .B(n1377), .Y(n1470) );
  NAND2X1 U1613 ( .A(n1471), .B(n1470), .Y(n895) );
  AOI22X1 U1614 ( .A(n1341), .B(addr_buffer[19]), .C(n1337), .D(
        start_write_addr[19]), .Y(n1473) );
  NAND2X1 U1615 ( .A(N532), .B(n1377), .Y(n1472) );
  NAND2X1 U1616 ( .A(n1473), .B(n1472), .Y(n896) );
  AOI22X1 U1617 ( .A(n1341), .B(addr_buffer[18]), .C(n1338), .D(
        start_write_addr[18]), .Y(n1475) );
  NAND2X1 U1618 ( .A(N531), .B(n1377), .Y(n1474) );
  NAND2X1 U1619 ( .A(n1475), .B(n1474), .Y(n897) );
  MUX2X1 U1620 ( .B(addr_buffer[17]), .A(addr[17]), .S(n1380), .Y(n1476) );
  INVX2 U1621 ( .A(n1476), .Y(n930) );
  AOI22X1 U1622 ( .A(n1342), .B(addr_buffer[17]), .C(n1338), .D(
        start_write_addr[17]), .Y(n1478) );
  NAND2X1 U1623 ( .A(N530), .B(n1377), .Y(n1477) );
  NAND2X1 U1624 ( .A(n1478), .B(n1477), .Y(n898) );
  MUX2X1 U1625 ( .B(addr_buffer[16]), .A(addr[16]), .S(n1381), .Y(n1479) );
  INVX2 U1626 ( .A(n1479), .Y(n929) );
  AOI22X1 U1627 ( .A(n1342), .B(addr_buffer[16]), .C(n1338), .D(
        start_write_addr[16]), .Y(n1481) );
  NAND2X1 U1628 ( .A(N529), .B(n1377), .Y(n1480) );
  NAND2X1 U1629 ( .A(n1481), .B(n1480), .Y(n899) );
  MUX2X1 U1630 ( .B(addr_buffer[15]), .A(addr[15]), .S(n1381), .Y(n1482) );
  INVX2 U1631 ( .A(n1482), .Y(n928) );
  AOI22X1 U1632 ( .A(n1342), .B(addr_buffer[15]), .C(n1338), .D(
        start_write_addr[15]), .Y(n1484) );
  NAND2X1 U1633 ( .A(N528), .B(n1377), .Y(n1483) );
  NAND2X1 U1634 ( .A(n1484), .B(n1483), .Y(n900) );
  MUX2X1 U1635 ( .B(addr_buffer[14]), .A(addr[14]), .S(n1380), .Y(n1485) );
  INVX2 U1636 ( .A(n1485), .Y(n927) );
  AOI22X1 U1637 ( .A(n1342), .B(addr_buffer[14]), .C(n1338), .D(
        start_write_addr[14]), .Y(n1487) );
  NAND2X1 U1638 ( .A(N527), .B(n1378), .Y(n1486) );
  NAND2X1 U1639 ( .A(n1487), .B(n1486), .Y(n901) );
  MUX2X1 U1640 ( .B(addr_buffer[13]), .A(addr[13]), .S(n1381), .Y(n1488) );
  INVX2 U1641 ( .A(n1488), .Y(n926) );
  AOI22X1 U1642 ( .A(n1342), .B(addr_buffer[13]), .C(n1338), .D(
        start_write_addr[13]), .Y(n1490) );
  NAND2X1 U1643 ( .A(N526), .B(n1378), .Y(n1489) );
  NAND2X1 U1644 ( .A(n1490), .B(n1489), .Y(n902) );
  MUX2X1 U1645 ( .B(addr_buffer[12]), .A(addr[12]), .S(n1381), .Y(n1491) );
  INVX2 U1646 ( .A(n1491), .Y(n925) );
  AOI22X1 U1647 ( .A(n1342), .B(addr_buffer[12]), .C(n1338), .D(
        start_write_addr[12]), .Y(n1493) );
  NAND2X1 U1648 ( .A(N525), .B(n1378), .Y(n1492) );
  NAND2X1 U1649 ( .A(n1493), .B(n1492), .Y(n903) );
  MUX2X1 U1650 ( .B(addr_buffer[11]), .A(addr[11]), .S(n1381), .Y(n1494) );
  INVX2 U1651 ( .A(n1494), .Y(n924) );
  AOI22X1 U1652 ( .A(n1342), .B(addr_buffer[11]), .C(n1338), .D(
        start_write_addr[11]), .Y(n1496) );
  NAND2X1 U1653 ( .A(N524), .B(n1378), .Y(n1495) );
  NAND2X1 U1654 ( .A(n1496), .B(n1495), .Y(n904) );
  MUX2X1 U1655 ( .B(addr_buffer[10]), .A(addr[10]), .S(n1382), .Y(n1497) );
  INVX2 U1656 ( .A(n1497), .Y(n923) );
  AOI22X1 U1657 ( .A(n1342), .B(addr_buffer[10]), .C(n1338), .D(
        start_write_addr[10]), .Y(n1499) );
  NAND2X1 U1658 ( .A(N523), .B(n1378), .Y(n1498) );
  NAND2X1 U1659 ( .A(n1499), .B(n1498), .Y(n905) );
  MUX2X1 U1660 ( .B(addr_buffer[9]), .A(addr[9]), .S(n1382), .Y(n1500) );
  INVX2 U1661 ( .A(n1500), .Y(n922) );
  AOI22X1 U1662 ( .A(n1342), .B(addr_buffer[9]), .C(n1338), .D(
        start_write_addr[9]), .Y(n1502) );
  NAND2X1 U1663 ( .A(N522), .B(n1378), .Y(n1501) );
  NAND2X1 U1664 ( .A(n1502), .B(n1501), .Y(n906) );
  MUX2X1 U1665 ( .B(addr_buffer[8]), .A(addr[8]), .S(n1382), .Y(n1503) );
  INVX2 U1666 ( .A(n1503), .Y(n921) );
  AOI22X1 U1667 ( .A(n1342), .B(addr_buffer[8]), .C(n1338), .D(
        start_write_addr[8]), .Y(n1505) );
  NAND2X1 U1668 ( .A(N521), .B(n1378), .Y(n1504) );
  NAND2X1 U1669 ( .A(n1505), .B(n1504), .Y(n907) );
  MUX2X1 U1670 ( .B(addr_buffer[7]), .A(addr[7]), .S(n1380), .Y(n1506) );
  INVX2 U1671 ( .A(n1506), .Y(n920) );
  AOI22X1 U1672 ( .A(n1342), .B(addr_buffer[7]), .C(n1338), .D(n1335), .Y(
        n1508) );
  NAND2X1 U1673 ( .A(N520), .B(n1378), .Y(n1507) );
  NAND2X1 U1674 ( .A(n1508), .B(n1507), .Y(n908) );
  MUX2X1 U1675 ( .B(addr_buffer[6]), .A(addr[6]), .S(n1381), .Y(n1509) );
  INVX2 U1676 ( .A(n1509), .Y(n919) );
  AOI22X1 U1677 ( .A(n1342), .B(addr_buffer[6]), .C(n1339), .D(n1336), .Y(
        n1511) );
  NAND2X1 U1678 ( .A(N519), .B(n1378), .Y(n1510) );
  NAND2X1 U1679 ( .A(n1511), .B(n1510), .Y(n909) );
  MUX2X1 U1680 ( .B(addr_buffer[5]), .A(addr[5]), .S(n1382), .Y(n1512) );
  INVX2 U1681 ( .A(n1512), .Y(n918) );
  AOI22X1 U1682 ( .A(n1343), .B(addr_buffer[5]), .C(n1339), .D(
        start_write_addr[5]), .Y(n1514) );
  NAND2X1 U1683 ( .A(N518), .B(n1378), .Y(n1513) );
  NAND2X1 U1684 ( .A(n1514), .B(n1513), .Y(n910) );
  MUX2X1 U1685 ( .B(addr_buffer[4]), .A(addr[4]), .S(n1382), .Y(n1515) );
  INVX2 U1686 ( .A(n1515), .Y(n917) );
  AOI22X1 U1687 ( .A(n1343), .B(addr_buffer[4]), .C(n1339), .D(n1334), .Y(
        n1517) );
  NAND2X1 U1688 ( .A(N517), .B(n1378), .Y(n1516) );
  NAND2X1 U1689 ( .A(n1517), .B(n1516), .Y(n911) );
  MUX2X1 U1690 ( .B(n1119), .A(addr[3]), .S(n1382), .Y(n1518) );
  NAND2X1 U1691 ( .A(n1339), .B(start_write_addr[3]), .Y(n1522) );
  NAND3X1 U1692 ( .A(l2_hit), .B(n1119), .C(n1341), .Y(n1521) );
  NAND3X1 U1693 ( .A(n1522), .B(n1097), .C(n1134), .Y(n915) );
  NAND2X1 U1694 ( .A(N515), .B(n1378), .Y(n1523) );
  OAI21X1 U1695 ( .A(n1524), .B(n1326), .C(n1523), .Y(n2188) );
  INVX2 U1696 ( .A(start_write_addr[1]), .Y(n1526) );
  NAND2X1 U1697 ( .A(N514), .B(n1378), .Y(n1525) );
  OAI21X1 U1698 ( .A(n1326), .B(n1526), .C(n1525), .Y(n2189) );
  INVX2 U1699 ( .A(start_write_addr[0]), .Y(n1528) );
  NAND2X1 U1700 ( .A(N513), .B(n1378), .Y(n1527) );
  OAI21X1 U1701 ( .A(n1326), .B(n1528), .C(n1527), .Y(n2201) );
  INVX2 U1702 ( .A(n1326), .Y(n1532) );
  AND2X2 U1703 ( .A(n1343), .B(addr_buffer[31]), .Y(n1531) );
  AOI21X1 U1704 ( .A(start_write_addr[31]), .B(n1532), .C(n1531), .Y(n1534) );
  AOI22X1 U1705 ( .A(n1240), .B(n1533), .C(n1240), .D(n1320), .Y(n2011) );
  NAND2X1 U1706 ( .A(n1311), .B(N548), .Y(n1535) );
  NAND3X1 U1707 ( .A(STATE[3]), .B(n2148), .C(n1536), .Y(n248) );
  INVX2 U1708 ( .A(n1291), .Y(n2141) );
  INVX2 U1709 ( .A(addr_buffer[28]), .Y(n1538) );
  NOR3X1 U1710 ( .A(n1231), .B(addr_buffer[22]), .C(addr_buffer[26]), .Y(n1552) );
  INVX2 U1711 ( .A(addr_buffer[30]), .Y(n1540) );
  INVX2 U1712 ( .A(addr_buffer[29]), .Y(n1539) );
  NOR3X1 U1713 ( .A(n1243), .B(addr_buffer[11]), .C(addr_buffer[31]), .Y(n1551) );
  INVX2 U1714 ( .A(addr_buffer[21]), .Y(n1544) );
  INVX2 U1715 ( .A(addr_buffer[17]), .Y(n1626) );
  INVX2 U1716 ( .A(addr_buffer[16]), .Y(n1542) );
  INVX2 U1717 ( .A(addr_buffer[15]), .Y(n1541) );
  NAND2X1 U1718 ( .A(n1542), .B(n1541), .Y(n1543) );
  INVX2 U1719 ( .A(n1543), .Y(n1624) );
  NAND3X1 U1720 ( .A(n1544), .B(n1626), .C(n1624), .Y(n1549) );
  INVX2 U1721 ( .A(addr_buffer[14]), .Y(n1546) );
  INVX2 U1722 ( .A(addr_buffer[13]), .Y(n1545) );
  INVX2 U1723 ( .A(addr_buffer[12]), .Y(n1547) );
  NAND3X1 U1724 ( .A(n2186), .B(n2187), .C(n1547), .Y(n1548) );
  NOR3X1 U1725 ( .A(n1165), .B(n1246), .C(n1170), .Y(n1550) );
  NAND3X1 U1726 ( .A(n1552), .B(n1551), .C(n1550), .Y(n2254) );
  INVX2 U1727 ( .A(n1237), .Y(N98) );
  OAI21X1 U1728 ( .A(read), .B(n1280), .C(n591), .Y(n980) );
  INVX2 U1729 ( .A(RW), .Y(n2140) );
  NOR2X1 U1730 ( .A(n1329), .B(n1553), .Y(n378) );
  INVX2 U1731 ( .A(addr_buffer[1]), .Y(n2152) );
  INVX2 U1732 ( .A(addr_buffer[0]), .Y(n2153) );
  OAI21X1 U1733 ( .A(N548), .B(n1329), .C(n2145), .Y(n331) );
  INVX2 U1734 ( .A(n325), .Y(n2155) );
  INVX2 U1735 ( .A(n322), .Y(n2154) );
  AOI22X1 U1736 ( .A(start_write_addr[30]), .B(n1391), .C(addr_buffer[30]), 
        .D(n1388), .Y(n317) );
  AOI22X1 U1737 ( .A(start_write_addr[29]), .B(n1391), .C(addr_buffer[29]), 
        .D(n1388), .Y(n315) );
  AOI22X1 U1738 ( .A(start_write_addr[28]), .B(n1391), .C(addr_buffer[28]), 
        .D(n1388), .Y(n313) );
  AOI22X1 U1739 ( .A(start_write_addr[27]), .B(n1391), .C(addr_buffer[27]), 
        .D(n1388), .Y(n311) );
  AOI22X1 U1740 ( .A(start_write_addr[26]), .B(n1391), .C(addr_buffer[26]), 
        .D(n1388), .Y(n309) );
  AOI22X1 U1741 ( .A(start_write_addr[25]), .B(n1391), .C(addr_buffer[25]), 
        .D(n1388), .Y(n307) );
  INVX2 U1742 ( .A(n1268), .Y(n1554) );
  MUX2X1 U1743 ( .B(addr_buffer[2]), .A(addr[2]), .S(n1381), .Y(n1555) );
  INVX2 U1744 ( .A(n1555), .Y(n840) );
  NAND3X1 U1745 ( .A(n262), .B(n1099), .C(n1135), .Y(n808) );
  NAND3X1 U1746 ( .A(n264), .B(n1100), .C(n1136), .Y(n809) );
  NAND3X1 U1747 ( .A(n266), .B(n1101), .C(n1137), .Y(n810) );
  NAND3X1 U1748 ( .A(n268), .B(n1102), .C(n1138), .Y(n811) );
  NAND3X1 U1749 ( .A(n270), .B(n1103), .C(n1139), .Y(n812) );
  NAND3X1 U1750 ( .A(n272), .B(n1104), .C(n1140), .Y(n813) );
  NAND3X1 U1751 ( .A(n274), .B(n1105), .C(n1141), .Y(n814) );
  NAND3X1 U1752 ( .A(n276), .B(n1106), .C(n1142), .Y(n815) );
  NAND3X1 U1753 ( .A(n278), .B(n1107), .C(n1143), .Y(n816) );
  NAND3X1 U1754 ( .A(n280), .B(n1108), .C(n1144), .Y(n817) );
  NAND3X1 U1755 ( .A(n282), .B(n1109), .C(n1145), .Y(n818) );
  NAND3X1 U1756 ( .A(n284), .B(n1110), .C(n1146), .Y(n819) );
  NAND3X1 U1757 ( .A(n286), .B(n1111), .C(n1147), .Y(n820) );
  NAND3X1 U1758 ( .A(n288), .B(n1112), .C(n1148), .Y(n821) );
  NAND3X1 U1759 ( .A(n290), .B(n1113), .C(n1149), .Y(n822) );
  NAND3X1 U1760 ( .A(n292), .B(n1114), .C(n1150), .Y(n823) );
  NAND3X1 U1761 ( .A(n294), .B(n1115), .C(n1151), .Y(n824) );
  NAND3X1 U1762 ( .A(n296), .B(n1116), .C(n1152), .Y(n825) );
  NAND3X1 U1763 ( .A(n298), .B(n1117), .C(n1153), .Y(n826) );
  NAND3X1 U1764 ( .A(n300), .B(n1118), .C(n1157), .Y(n827) );
  NAND3X1 U1765 ( .A(n302), .B(n1158), .C(n1126), .Y(n828) );
  NAND3X1 U1766 ( .A(n304), .B(n1159), .C(n1127), .Y(n829) );
  NAND3X1 U1767 ( .A(n306), .B(n1160), .C(n1128), .Y(n830) );
  NAND3X1 U1768 ( .A(n320), .B(n1161), .C(n1129), .Y(n837) );
  NAND2X1 U1769 ( .A(L2_HIT_COUNTER[0]), .B(n1423), .Y(n1604) );
  INVX2 U1770 ( .A(n1604), .Y(n2139) );
  NAND2X1 U1771 ( .A(L1_MISS_COUNTER[0]), .B(n1422), .Y(n1605) );
  INVX2 U1772 ( .A(n1605), .Y(n2138) );
  INVX2 U1773 ( .A(L1_HIT_COUNTER[0]), .Y(n1606) );
  NOR2X1 U1774 ( .A(n1426), .B(n1606), .Y(n772) );
  INVX2 U1775 ( .A(MEM_ACCESS_COUNTER[0]), .Y(n1607) );
  NOR2X1 U1776 ( .A(n1431), .B(n1607), .Y(n804) );
  NAND2X1 U1777 ( .A(CYCLE_COUNTER[0]), .B(n1422), .Y(n1608) );
  INVX2 U1778 ( .A(n1608), .Y(n2137) );
  NAND2X1 U1779 ( .A(L2_MISS_COUNTER[0]), .B(n1422), .Y(n1609) );
  INVX2 U1780 ( .A(n1609), .Y(n2136) );
  NOR2X1 U1781 ( .A(addr_buffer[21]), .B(addr_buffer[20]), .Y(n1612) );
  INVX2 U1782 ( .A(addr_buffer[19]), .Y(n1611) );
  INVX2 U1783 ( .A(addr_buffer[18]), .Y(n1610) );
  NAND3X1 U1784 ( .A(n1612), .B(n1611), .C(n1610), .Y(n1621) );
  NOR3X1 U1785 ( .A(addr_buffer[23]), .B(addr_buffer[22]), .C(addr_buffer[24]), 
        .Y(n1619) );
  NOR2X1 U1786 ( .A(n1231), .B(addr_buffer[26]), .Y(n1615) );
  INVX2 U1787 ( .A(addr_buffer[25]), .Y(n1614) );
  NOR3X1 U1788 ( .A(n1243), .B(addr_buffer[31]), .C(n1154), .Y(n1618) );
  NOR3X1 U1789 ( .A(n1291), .B(n1168), .C(n1173), .Y(n1634) );
  NAND3X1 U1790 ( .A(n2153), .B(n1130), .C(addr_buffer[11]), .Y(n1632) );
  NOR3X1 U1791 ( .A(addr_buffer[12]), .B(n1246), .C(addr_buffer[10]), .Y(n1625) );
  NAND3X1 U1792 ( .A(n1626), .B(n1625), .C(n1624), .Y(n1631) );
  NOR2X1 U1793 ( .A(addr_buffer[8]), .B(addr_buffer[9]), .Y(n1629) );
  INVX2 U1794 ( .A(addr_buffer[6]), .Y(n1628) );
  INVX2 U1795 ( .A(addr_buffer[7]), .Y(n1627) );
  NAND3X1 U1796 ( .A(n1629), .B(n1628), .C(n1627), .Y(n1630) );
  NOR3X1 U1797 ( .A(n1166), .B(n1169), .C(n1171), .Y(n1633) );
  AOI21X1 U1798 ( .A(addr_buffer[4]), .B(n1119), .C(n1228), .Y(n1636) );
  NOR2X1 U1799 ( .A(RW), .B(n1268), .Y(n1635) );
  MUX2X1 U1800 ( .B(n1636), .A(n1635), .S(N98), .Y(n1637) );
  NAND3X1 U1801 ( .A(n1119), .B(n2141), .C(n1285), .Y(n1638) );
  INVX2 U1802 ( .A(n1638), .Y(n1640) );
  NAND2X1 U1803 ( .A(addr_buffer[2]), .B(n1640), .Y(n1639) );
  INVX2 U1804 ( .A(n1639), .Y(n1999) );
  INVX2 U1805 ( .A(addr_buffer[2]), .Y(n1653) );
  NAND2X1 U1806 ( .A(n1640), .B(n1653), .Y(n1641) );
  INVX2 U1807 ( .A(n1641), .Y(n1998) );
  AOI22X1 U1808 ( .A(n2139), .B(n1351), .C(n2138), .D(n1347), .Y(n1661) );
  INVX2 U1809 ( .A(n1210), .Y(n1642) );
  NAND2X1 U1810 ( .A(n1285), .B(n1642), .Y(n1643) );
  INVX2 U1811 ( .A(n1643), .Y(n2001) );
  INVX2 U1812 ( .A(n1228), .Y(n1646) );
  NAND3X1 U1813 ( .A(addr_buffer[2]), .B(n1415), .C(n1162), .Y(n1648) );
  INVX2 U1814 ( .A(n1648), .Y(n2000) );
  AOI22X1 U1815 ( .A(l1_l2_mem_data[0]), .B(n1359), .C(L1_HIT_COUNTER[0]), .D(
        n1355), .Y(n1660) );
  INVX2 U1816 ( .A(n1225), .Y(n1654) );
  NAND3X1 U1817 ( .A(n1654), .B(n1415), .C(n1163), .Y(n1651) );
  INVX2 U1818 ( .A(n1651), .Y(n2003) );
  NAND3X1 U1819 ( .A(addr_buffer[2]), .B(addr_buffer[4]), .C(n1654), .Y(n1652)
         );
  INVX2 U1820 ( .A(n1652), .Y(n2002) );
  AOI22X1 U1821 ( .A(MEM_ACCESS_COUNTER[0]), .B(n1367), .C(n2137), .D(n1363), 
        .Y(n1658) );
  NAND3X1 U1822 ( .A(n1654), .B(addr_buffer[4]), .C(n1653), .Y(n1655) );
  INVX2 U1823 ( .A(n1655), .Y(n2005) );
  INVX2 U1824 ( .A(n1285), .Y(n2004) );
  AOI22X1 U1825 ( .A(n2136), .B(n1375), .C(data_out[0]), .D(n1371), .Y(n1657)
         );
  AND2X2 U1826 ( .A(n1658), .B(n1657), .Y(n1659) );
  NAND3X1 U1827 ( .A(n1661), .B(n1660), .C(n1659), .Y(n677) );
  NAND2X1 U1828 ( .A(L2_HIT_COUNTER[1]), .B(n1422), .Y(n1662) );
  INVX2 U1829 ( .A(n1662), .Y(n2135) );
  NAND2X1 U1830 ( .A(L1_MISS_COUNTER[1]), .B(n1422), .Y(n1663) );
  INVX2 U1831 ( .A(n1663), .Y(n2134) );
  INVX2 U1832 ( .A(L1_HIT_COUNTER[1]), .Y(n1664) );
  NOR2X1 U1833 ( .A(n1431), .B(n1664), .Y(n771) );
  INVX2 U1834 ( .A(MEM_ACCESS_COUNTER[1]), .Y(n1665) );
  NOR2X1 U1835 ( .A(n1431), .B(n1665), .Y(n803) );
  NAND2X1 U1836 ( .A(CYCLE_COUNTER[1]), .B(n1422), .Y(n1666) );
  INVX2 U1837 ( .A(n1666), .Y(n2133) );
  NAND2X1 U1838 ( .A(L2_MISS_COUNTER[1]), .B(n1422), .Y(n1667) );
  INVX2 U1839 ( .A(n1667), .Y(n2132) );
  AOI22X1 U1840 ( .A(n2135), .B(n1351), .C(n2134), .D(n1347), .Y(n1672) );
  AOI22X1 U1841 ( .A(l1_l2_mem_data[1]), .B(n1359), .C(L1_HIT_COUNTER[1]), .D(
        n1355), .Y(n1671) );
  AOI22X1 U1842 ( .A(MEM_ACCESS_COUNTER[1]), .B(n1367), .C(n2133), .D(n1363), 
        .Y(n1669) );
  AOI22X1 U1843 ( .A(n2132), .B(n1375), .C(data_out[1]), .D(n1371), .Y(n1668)
         );
  AND2X2 U1844 ( .A(n1669), .B(n1668), .Y(n1670) );
  NAND3X1 U1845 ( .A(n1672), .B(n1671), .C(n1670), .Y(n738) );
  NAND2X1 U1846 ( .A(L2_HIT_COUNTER[2]), .B(n1422), .Y(n1673) );
  INVX2 U1847 ( .A(n1673), .Y(n2131) );
  NAND2X1 U1848 ( .A(L1_MISS_COUNTER[2]), .B(n1422), .Y(n1674) );
  INVX2 U1849 ( .A(n1674), .Y(n2130) );
  INVX2 U1850 ( .A(L1_HIT_COUNTER[2]), .Y(n1675) );
  NOR2X1 U1851 ( .A(n1431), .B(n1675), .Y(n770) );
  INVX2 U1852 ( .A(MEM_ACCESS_COUNTER[2]), .Y(n1676) );
  NOR2X1 U1853 ( .A(n1431), .B(n1676), .Y(n802) );
  NAND2X1 U1854 ( .A(CYCLE_COUNTER[2]), .B(n1422), .Y(n1677) );
  INVX2 U1855 ( .A(n1677), .Y(n2129) );
  NAND2X1 U1856 ( .A(L2_MISS_COUNTER[2]), .B(n1422), .Y(n1678) );
  INVX2 U1857 ( .A(n1678), .Y(n2128) );
  AOI22X1 U1858 ( .A(n2131), .B(n1351), .C(n2130), .D(n1347), .Y(n1683) );
  AOI22X1 U1859 ( .A(l1_l2_mem_data[2]), .B(n1359), .C(L1_HIT_COUNTER[2]), .D(
        n1355), .Y(n1682) );
  AOI22X1 U1860 ( .A(MEM_ACCESS_COUNTER[2]), .B(n1367), .C(n2129), .D(n1363), 
        .Y(n1680) );
  AOI22X1 U1861 ( .A(n2128), .B(n1375), .C(data_out[2]), .D(n1371), .Y(n1679)
         );
  AND2X2 U1862 ( .A(n1680), .B(n1679), .Y(n1681) );
  NAND3X1 U1863 ( .A(n1683), .B(n1682), .C(n1681), .Y(n736) );
  NAND2X1 U1864 ( .A(L2_HIT_COUNTER[3]), .B(n1422), .Y(n1684) );
  INVX2 U1865 ( .A(n1684), .Y(n2127) );
  NAND2X1 U1866 ( .A(L1_MISS_COUNTER[3]), .B(n1422), .Y(n1685) );
  INVX2 U1867 ( .A(n1685), .Y(n2126) );
  INVX2 U1868 ( .A(L1_HIT_COUNTER[3]), .Y(n1686) );
  NOR2X1 U1869 ( .A(n1431), .B(n1686), .Y(n769) );
  INVX2 U1870 ( .A(MEM_ACCESS_COUNTER[3]), .Y(n1687) );
  NOR2X1 U1871 ( .A(n1431), .B(n1687), .Y(n801) );
  NAND2X1 U1872 ( .A(CYCLE_COUNTER[3]), .B(n1422), .Y(n1688) );
  INVX2 U1873 ( .A(n1688), .Y(n2125) );
  NAND2X1 U1874 ( .A(L2_MISS_COUNTER[3]), .B(n1422), .Y(n1689) );
  INVX2 U1875 ( .A(n1689), .Y(n2124) );
  AOI22X1 U1876 ( .A(n2127), .B(n1351), .C(n2126), .D(n1347), .Y(n1694) );
  AOI22X1 U1877 ( .A(l1_l2_mem_data[3]), .B(n1359), .C(L1_HIT_COUNTER[3]), .D(
        n1355), .Y(n1693) );
  AOI22X1 U1878 ( .A(MEM_ACCESS_COUNTER[3]), .B(n1367), .C(n2125), .D(n1363), 
        .Y(n1691) );
  AOI22X1 U1879 ( .A(n2124), .B(n1375), .C(data_out[3]), .D(n1371), .Y(n1690)
         );
  AND2X2 U1880 ( .A(n1691), .B(n1690), .Y(n1692) );
  NAND3X1 U1881 ( .A(n1694), .B(n1693), .C(n1692), .Y(n734) );
  NAND2X1 U1882 ( .A(L2_HIT_COUNTER[4]), .B(n1422), .Y(n1695) );
  INVX2 U1883 ( .A(n1695), .Y(n2123) );
  NAND2X1 U1884 ( .A(L1_MISS_COUNTER[4]), .B(n1422), .Y(n1696) );
  INVX2 U1885 ( .A(n1696), .Y(n2122) );
  INVX2 U1886 ( .A(L1_HIT_COUNTER[4]), .Y(n1697) );
  NOR2X1 U1887 ( .A(n1430), .B(n1697), .Y(n768) );
  INVX2 U1888 ( .A(MEM_ACCESS_COUNTER[4]), .Y(n1698) );
  NOR2X1 U1889 ( .A(n1430), .B(n1698), .Y(n800) );
  NAND2X1 U1890 ( .A(CYCLE_COUNTER[4]), .B(n1421), .Y(n1699) );
  INVX2 U1891 ( .A(n1699), .Y(n2121) );
  NAND2X1 U1892 ( .A(L2_MISS_COUNTER[4]), .B(n1421), .Y(n1700) );
  INVX2 U1893 ( .A(n1700), .Y(n2120) );
  AOI22X1 U1894 ( .A(n2123), .B(n1351), .C(n2122), .D(n1347), .Y(n1705) );
  AOI22X1 U1895 ( .A(l1_l2_mem_data[4]), .B(n1359), .C(L1_HIT_COUNTER[4]), .D(
        n1355), .Y(n1704) );
  AOI22X1 U1896 ( .A(MEM_ACCESS_COUNTER[4]), .B(n1367), .C(n2121), .D(n1363), 
        .Y(n1702) );
  AOI22X1 U1897 ( .A(n2120), .B(n1375), .C(data_out[4]), .D(n1371), .Y(n1701)
         );
  AND2X2 U1898 ( .A(n1702), .B(n1701), .Y(n1703) );
  NAND3X1 U1899 ( .A(n1705), .B(n1704), .C(n1703), .Y(n732) );
  NAND2X1 U1900 ( .A(L2_HIT_COUNTER[5]), .B(n1421), .Y(n1706) );
  INVX2 U1901 ( .A(n1706), .Y(n2119) );
  NAND2X1 U1902 ( .A(L1_MISS_COUNTER[5]), .B(n1421), .Y(n1707) );
  INVX2 U1903 ( .A(n1707), .Y(n2118) );
  INVX2 U1904 ( .A(L1_HIT_COUNTER[5]), .Y(n1708) );
  NOR2X1 U1905 ( .A(n1430), .B(n1708), .Y(n767) );
  INVX2 U1906 ( .A(MEM_ACCESS_COUNTER[5]), .Y(n1709) );
  NOR2X1 U1907 ( .A(n1430), .B(n1709), .Y(n799) );
  NAND2X1 U1908 ( .A(CYCLE_COUNTER[5]), .B(n1421), .Y(n1710) );
  INVX2 U1909 ( .A(n1710), .Y(n2117) );
  NAND2X1 U1910 ( .A(L2_MISS_COUNTER[5]), .B(n1421), .Y(n1711) );
  INVX2 U1911 ( .A(n1711), .Y(n2116) );
  AOI22X1 U1912 ( .A(n2119), .B(n1351), .C(n2118), .D(n1347), .Y(n1716) );
  AOI22X1 U1913 ( .A(l1_l2_mem_data[5]), .B(n1359), .C(L1_HIT_COUNTER[5]), .D(
        n1355), .Y(n1715) );
  AOI22X1 U1914 ( .A(MEM_ACCESS_COUNTER[5]), .B(n1367), .C(n2117), .D(n1363), 
        .Y(n1713) );
  AOI22X1 U1915 ( .A(n2116), .B(n1375), .C(data_out[5]), .D(n1371), .Y(n1712)
         );
  AND2X2 U1916 ( .A(n1713), .B(n1712), .Y(n1714) );
  NAND3X1 U1917 ( .A(n1716), .B(n1715), .C(n1714), .Y(n730) );
  NAND2X1 U1918 ( .A(L2_HIT_COUNTER[6]), .B(n1421), .Y(n1717) );
  INVX2 U1919 ( .A(n1717), .Y(n2115) );
  NAND2X1 U1920 ( .A(L1_MISS_COUNTER[6]), .B(n1421), .Y(n1718) );
  INVX2 U1921 ( .A(n1718), .Y(n2114) );
  INVX2 U1922 ( .A(L1_HIT_COUNTER[6]), .Y(n1719) );
  NOR2X1 U1923 ( .A(n1430), .B(n1719), .Y(n766) );
  INVX2 U1924 ( .A(MEM_ACCESS_COUNTER[6]), .Y(n1720) );
  NOR2X1 U1925 ( .A(n1430), .B(n1720), .Y(n798) );
  NAND2X1 U1926 ( .A(CYCLE_COUNTER[6]), .B(n1421), .Y(n1721) );
  INVX2 U1927 ( .A(n1721), .Y(n2113) );
  NAND2X1 U1928 ( .A(L2_MISS_COUNTER[6]), .B(n1421), .Y(n1722) );
  INVX2 U1929 ( .A(n1722), .Y(n2112) );
  AOI22X1 U1930 ( .A(n2115), .B(n1350), .C(n2114), .D(n1347), .Y(n1727) );
  AOI22X1 U1931 ( .A(l1_l2_mem_data[6]), .B(n1358), .C(L1_HIT_COUNTER[6]), .D(
        n1355), .Y(n1726) );
  AOI22X1 U1932 ( .A(MEM_ACCESS_COUNTER[6]), .B(n1366), .C(n2113), .D(n1363), 
        .Y(n1724) );
  AOI22X1 U1933 ( .A(n2112), .B(n1374), .C(data_out[6]), .D(n1371), .Y(n1723)
         );
  AND2X2 U1934 ( .A(n1724), .B(n1723), .Y(n1725) );
  NAND3X1 U1935 ( .A(n1727), .B(n1726), .C(n1725), .Y(n728) );
  NAND2X1 U1936 ( .A(L2_HIT_COUNTER[7]), .B(n1421), .Y(n1728) );
  INVX2 U1937 ( .A(n1728), .Y(n2111) );
  NAND2X1 U1938 ( .A(L1_MISS_COUNTER[7]), .B(n1421), .Y(n1729) );
  INVX2 U1939 ( .A(n1729), .Y(n2110) );
  INVX2 U1940 ( .A(L1_HIT_COUNTER[7]), .Y(n1730) );
  NOR2X1 U1941 ( .A(n1430), .B(n1730), .Y(n765) );
  INVX2 U1942 ( .A(MEM_ACCESS_COUNTER[7]), .Y(n1731) );
  NOR2X1 U1943 ( .A(n1430), .B(n1731), .Y(n797) );
  NAND2X1 U1944 ( .A(CYCLE_COUNTER[7]), .B(n1421), .Y(n1732) );
  INVX2 U1945 ( .A(n1732), .Y(n2109) );
  NAND2X1 U1946 ( .A(L2_MISS_COUNTER[7]), .B(n1421), .Y(n1733) );
  INVX2 U1947 ( .A(n1733), .Y(n2108) );
  AOI22X1 U1948 ( .A(n2111), .B(n1350), .C(n2110), .D(n1347), .Y(n1738) );
  AOI22X1 U1949 ( .A(l1_l2_mem_data[7]), .B(n1358), .C(L1_HIT_COUNTER[7]), .D(
        n1355), .Y(n1737) );
  AOI22X1 U1950 ( .A(MEM_ACCESS_COUNTER[7]), .B(n1366), .C(n2109), .D(n1363), 
        .Y(n1735) );
  AOI22X1 U1951 ( .A(n2108), .B(n1374), .C(data_out[7]), .D(n1371), .Y(n1734)
         );
  AND2X2 U1952 ( .A(n1735), .B(n1734), .Y(n1736) );
  NAND3X1 U1953 ( .A(n1738), .B(n1737), .C(n1736), .Y(n726) );
  NAND2X1 U1954 ( .A(L2_HIT_COUNTER[8]), .B(n1421), .Y(n1739) );
  INVX2 U1955 ( .A(n1739), .Y(n2107) );
  NAND2X1 U1956 ( .A(L1_MISS_COUNTER[8]), .B(n1421), .Y(n1740) );
  INVX2 U1957 ( .A(n1740), .Y(n2106) );
  INVX2 U1958 ( .A(L1_HIT_COUNTER[8]), .Y(n1741) );
  NOR2X1 U1959 ( .A(n1430), .B(n1741), .Y(n764) );
  INVX2 U1960 ( .A(MEM_ACCESS_COUNTER[8]), .Y(n1742) );
  NOR2X1 U1961 ( .A(n1430), .B(n1742), .Y(n796) );
  NAND2X1 U1962 ( .A(CYCLE_COUNTER[8]), .B(n1421), .Y(n1743) );
  INVX2 U1963 ( .A(n1743), .Y(n2105) );
  NAND2X1 U1964 ( .A(L2_MISS_COUNTER[8]), .B(n1421), .Y(n1744) );
  INVX2 U1965 ( .A(n1744), .Y(n2104) );
  AOI22X1 U1966 ( .A(n2107), .B(n1350), .C(n2106), .D(n1346), .Y(n1749) );
  AOI22X1 U1967 ( .A(l1_l2_mem_data[8]), .B(n1358), .C(L1_HIT_COUNTER[8]), .D(
        n1354), .Y(n1748) );
  AOI22X1 U1968 ( .A(MEM_ACCESS_COUNTER[8]), .B(n1366), .C(n2105), .D(n1362), 
        .Y(n1746) );
  AOI22X1 U1969 ( .A(n2104), .B(n1374), .C(data_out[8]), .D(n1370), .Y(n1745)
         );
  AND2X2 U1970 ( .A(n1746), .B(n1745), .Y(n1747) );
  NAND3X1 U1971 ( .A(n1749), .B(n1748), .C(n1747), .Y(n724) );
  NAND2X1 U1972 ( .A(L2_HIT_COUNTER[9]), .B(n1420), .Y(n1750) );
  INVX2 U1973 ( .A(n1750), .Y(n2103) );
  NAND2X1 U1974 ( .A(L1_MISS_COUNTER[9]), .B(n1420), .Y(n1751) );
  INVX2 U1975 ( .A(n1751), .Y(n2102) );
  INVX2 U1976 ( .A(L1_HIT_COUNTER[9]), .Y(n1752) );
  NOR2X1 U1977 ( .A(n1430), .B(n1752), .Y(n763) );
  INVX2 U1978 ( .A(MEM_ACCESS_COUNTER[9]), .Y(n1753) );
  NOR2X1 U1979 ( .A(n1430), .B(n1753), .Y(n795) );
  NAND2X1 U1980 ( .A(CYCLE_COUNTER[9]), .B(n1420), .Y(n1754) );
  INVX2 U1981 ( .A(n1754), .Y(n2101) );
  NAND2X1 U1982 ( .A(L2_MISS_COUNTER[9]), .B(n1420), .Y(n1755) );
  INVX2 U1983 ( .A(n1755), .Y(n2100) );
  AOI22X1 U1984 ( .A(n2103), .B(n1350), .C(n2102), .D(n1346), .Y(n1760) );
  AOI22X1 U1985 ( .A(l1_l2_mem_data[9]), .B(n1358), .C(L1_HIT_COUNTER[9]), .D(
        n1354), .Y(n1759) );
  AOI22X1 U1986 ( .A(MEM_ACCESS_COUNTER[9]), .B(n1366), .C(n2101), .D(n1362), 
        .Y(n1757) );
  AOI22X1 U1987 ( .A(n2100), .B(n1374), .C(data_out[9]), .D(n1370), .Y(n1756)
         );
  AND2X2 U1988 ( .A(n1757), .B(n1756), .Y(n1758) );
  NAND3X1 U1989 ( .A(n1760), .B(n1759), .C(n1758), .Y(n722) );
  NAND2X1 U1990 ( .A(L2_HIT_COUNTER[10]), .B(n1420), .Y(n1761) );
  INVX2 U1991 ( .A(n1761), .Y(n2099) );
  NAND2X1 U1992 ( .A(L1_MISS_COUNTER[10]), .B(n1420), .Y(n1762) );
  INVX2 U1993 ( .A(n1762), .Y(n2098) );
  INVX2 U1994 ( .A(L1_HIT_COUNTER[10]), .Y(n1763) );
  NOR2X1 U1995 ( .A(n1430), .B(n1763), .Y(n762) );
  INVX2 U1996 ( .A(MEM_ACCESS_COUNTER[10]), .Y(n1764) );
  NOR2X1 U1997 ( .A(n1430), .B(n1764), .Y(n794) );
  NAND2X1 U1998 ( .A(CYCLE_COUNTER[10]), .B(n1420), .Y(n1765) );
  INVX2 U1999 ( .A(n1765), .Y(n2097) );
  NAND2X1 U2000 ( .A(L2_MISS_COUNTER[10]), .B(n1420), .Y(n1766) );
  INVX2 U2001 ( .A(n1766), .Y(n2096) );
  AOI22X1 U2002 ( .A(n2099), .B(n1350), .C(n2098), .D(n1346), .Y(n1771) );
  AOI22X1 U2003 ( .A(l1_l2_mem_data[10]), .B(n1358), .C(L1_HIT_COUNTER[10]), 
        .D(n1354), .Y(n1770) );
  AOI22X1 U2004 ( .A(MEM_ACCESS_COUNTER[10]), .B(n1366), .C(n2097), .D(n1362), 
        .Y(n1768) );
  AOI22X1 U2005 ( .A(n2096), .B(n1374), .C(data_out[10]), .D(n1370), .Y(n1767)
         );
  AND2X2 U2006 ( .A(n1768), .B(n1767), .Y(n1769) );
  NAND3X1 U2007 ( .A(n1771), .B(n1770), .C(n1769), .Y(n720) );
  NAND2X1 U2008 ( .A(L2_HIT_COUNTER[11]), .B(n1420), .Y(n1772) );
  INVX2 U2009 ( .A(n1772), .Y(n2095) );
  NAND2X1 U2010 ( .A(L1_MISS_COUNTER[11]), .B(n1420), .Y(n1773) );
  INVX2 U2011 ( .A(n1773), .Y(n2094) );
  INVX2 U2012 ( .A(L1_HIT_COUNTER[11]), .Y(n1774) );
  NOR2X1 U2013 ( .A(n1429), .B(n1774), .Y(n761) );
  INVX2 U2014 ( .A(MEM_ACCESS_COUNTER[11]), .Y(n1775) );
  NOR2X1 U2015 ( .A(n1429), .B(n1775), .Y(n793) );
  NAND2X1 U2016 ( .A(CYCLE_COUNTER[11]), .B(n1420), .Y(n1776) );
  INVX2 U2017 ( .A(n1776), .Y(n2093) );
  NAND2X1 U2018 ( .A(L2_MISS_COUNTER[11]), .B(n1420), .Y(n1777) );
  INVX2 U2019 ( .A(n1777), .Y(n2092) );
  AOI22X1 U2020 ( .A(n2095), .B(n1350), .C(n2094), .D(n1346), .Y(n1782) );
  AOI22X1 U2021 ( .A(l1_l2_mem_data[11]), .B(n1358), .C(L1_HIT_COUNTER[11]), 
        .D(n1354), .Y(n1781) );
  AOI22X1 U2022 ( .A(MEM_ACCESS_COUNTER[11]), .B(n1366), .C(n2093), .D(n1362), 
        .Y(n1779) );
  AOI22X1 U2023 ( .A(n2092), .B(n1374), .C(data_out[11]), .D(n1370), .Y(n1778)
         );
  AND2X2 U2024 ( .A(n1779), .B(n1778), .Y(n1780) );
  NAND3X1 U2025 ( .A(n1782), .B(n1781), .C(n1780), .Y(n718) );
  NAND2X1 U2026 ( .A(L2_HIT_COUNTER[12]), .B(n1420), .Y(n1783) );
  INVX2 U2027 ( .A(n1783), .Y(n2091) );
  NAND2X1 U2028 ( .A(L1_MISS_COUNTER[12]), .B(n1420), .Y(n1784) );
  INVX2 U2029 ( .A(n1784), .Y(n2090) );
  INVX2 U2030 ( .A(L1_HIT_COUNTER[12]), .Y(n1785) );
  NOR2X1 U2031 ( .A(n1429), .B(n1785), .Y(n760) );
  INVX2 U2032 ( .A(MEM_ACCESS_COUNTER[12]), .Y(n1786) );
  NOR2X1 U2033 ( .A(n1429), .B(n1786), .Y(n792) );
  NAND2X1 U2034 ( .A(CYCLE_COUNTER[12]), .B(n1420), .Y(n1787) );
  INVX2 U2035 ( .A(n1787), .Y(n2089) );
  NAND2X1 U2036 ( .A(L2_MISS_COUNTER[12]), .B(n1420), .Y(n1788) );
  INVX2 U2037 ( .A(n1788), .Y(n2088) );
  AOI22X1 U2038 ( .A(n2091), .B(n1350), .C(n2090), .D(n1346), .Y(n1793) );
  AOI22X1 U2039 ( .A(l1_l2_mem_data[12]), .B(n1358), .C(L1_HIT_COUNTER[12]), 
        .D(n1354), .Y(n1792) );
  AOI22X1 U2040 ( .A(MEM_ACCESS_COUNTER[12]), .B(n1366), .C(n2089), .D(n1362), 
        .Y(n1790) );
  AOI22X1 U2041 ( .A(n2088), .B(n1374), .C(data_out[12]), .D(n1370), .Y(n1789)
         );
  AND2X2 U2042 ( .A(n1790), .B(n1789), .Y(n1791) );
  NAND3X1 U2043 ( .A(n1793), .B(n1792), .C(n1791), .Y(n716) );
  NAND2X1 U2044 ( .A(L2_HIT_COUNTER[13]), .B(n1420), .Y(n1794) );
  INVX2 U2045 ( .A(n1794), .Y(n2087) );
  NAND2X1 U2046 ( .A(L1_MISS_COUNTER[13]), .B(n1420), .Y(n1795) );
  INVX2 U2047 ( .A(n1795), .Y(n2086) );
  INVX2 U2048 ( .A(L1_HIT_COUNTER[13]), .Y(n1796) );
  NOR2X1 U2049 ( .A(n1429), .B(n1796), .Y(n759) );
  INVX2 U2050 ( .A(MEM_ACCESS_COUNTER[13]), .Y(n1797) );
  NOR2X1 U2051 ( .A(n1429), .B(n1797), .Y(n791) );
  NAND2X1 U2052 ( .A(CYCLE_COUNTER[13]), .B(n1419), .Y(n1798) );
  INVX2 U2053 ( .A(n1798), .Y(n2085) );
  NAND2X1 U2054 ( .A(L2_MISS_COUNTER[13]), .B(n1419), .Y(n1799) );
  INVX2 U2055 ( .A(n1799), .Y(n2084) );
  AOI22X1 U2056 ( .A(n2087), .B(n1350), .C(n2086), .D(n1346), .Y(n1804) );
  AOI22X1 U2057 ( .A(l1_l2_mem_data[13]), .B(n1358), .C(L1_HIT_COUNTER[13]), 
        .D(n1354), .Y(n1803) );
  AOI22X1 U2058 ( .A(MEM_ACCESS_COUNTER[13]), .B(n1366), .C(n2085), .D(n1362), 
        .Y(n1801) );
  AOI22X1 U2059 ( .A(n2084), .B(n1374), .C(data_out[13]), .D(n1370), .Y(n1800)
         );
  AND2X2 U2060 ( .A(n1801), .B(n1800), .Y(n1802) );
  NAND3X1 U2061 ( .A(n1804), .B(n1803), .C(n1802), .Y(n714) );
  NAND2X1 U2062 ( .A(L2_HIT_COUNTER[14]), .B(n1419), .Y(n1805) );
  INVX2 U2063 ( .A(n1805), .Y(n2083) );
  NAND2X1 U2064 ( .A(L1_MISS_COUNTER[14]), .B(n1419), .Y(n1806) );
  INVX2 U2065 ( .A(n1806), .Y(n2082) );
  INVX2 U2066 ( .A(L1_HIT_COUNTER[14]), .Y(n1807) );
  NOR2X1 U2067 ( .A(n1429), .B(n1807), .Y(n758) );
  INVX2 U2068 ( .A(MEM_ACCESS_COUNTER[14]), .Y(n1808) );
  NOR2X1 U2069 ( .A(n1429), .B(n1808), .Y(n790) );
  NAND2X1 U2070 ( .A(CYCLE_COUNTER[14]), .B(n1419), .Y(n1809) );
  INVX2 U2071 ( .A(n1809), .Y(n2081) );
  NAND2X1 U2072 ( .A(L2_MISS_COUNTER[14]), .B(n1419), .Y(n1810) );
  INVX2 U2073 ( .A(n1810), .Y(n2080) );
  AOI22X1 U2074 ( .A(n2083), .B(n1350), .C(n2082), .D(n1346), .Y(n1815) );
  AOI22X1 U2075 ( .A(l1_l2_mem_data[14]), .B(n1358), .C(L1_HIT_COUNTER[14]), 
        .D(n1354), .Y(n1814) );
  AOI22X1 U2076 ( .A(MEM_ACCESS_COUNTER[14]), .B(n1366), .C(n2081), .D(n1362), 
        .Y(n1812) );
  AOI22X1 U2077 ( .A(n2080), .B(n1374), .C(data_out[14]), .D(n1370), .Y(n1811)
         );
  AND2X2 U2078 ( .A(n1812), .B(n1811), .Y(n1813) );
  NAND3X1 U2079 ( .A(n1815), .B(n1814), .C(n1813), .Y(n712) );
  NAND2X1 U2080 ( .A(L2_HIT_COUNTER[15]), .B(n1419), .Y(n1816) );
  INVX2 U2081 ( .A(n1816), .Y(n2079) );
  NAND2X1 U2082 ( .A(L1_MISS_COUNTER[15]), .B(n1419), .Y(n1817) );
  INVX2 U2083 ( .A(n1817), .Y(n2078) );
  INVX2 U2084 ( .A(L1_HIT_COUNTER[15]), .Y(n1818) );
  NOR2X1 U2085 ( .A(n1429), .B(n1818), .Y(n757) );
  INVX2 U2086 ( .A(MEM_ACCESS_COUNTER[15]), .Y(n1819) );
  NOR2X1 U2087 ( .A(n1429), .B(n1819), .Y(n789) );
  NAND2X1 U2088 ( .A(CYCLE_COUNTER[15]), .B(n1419), .Y(n1820) );
  INVX2 U2089 ( .A(n1820), .Y(n2077) );
  NAND2X1 U2090 ( .A(L2_MISS_COUNTER[15]), .B(n1419), .Y(n1821) );
  INVX2 U2091 ( .A(n1821), .Y(n2076) );
  AOI22X1 U2092 ( .A(n2079), .B(n1350), .C(n2078), .D(n1346), .Y(n1826) );
  AOI22X1 U2093 ( .A(l1_l2_mem_data[15]), .B(n1358), .C(L1_HIT_COUNTER[15]), 
        .D(n1354), .Y(n1825) );
  AOI22X1 U2094 ( .A(MEM_ACCESS_COUNTER[15]), .B(n1366), .C(n2077), .D(n1362), 
        .Y(n1823) );
  AOI22X1 U2095 ( .A(n2076), .B(n1374), .C(data_out[15]), .D(n1370), .Y(n1822)
         );
  AND2X2 U2096 ( .A(n1823), .B(n1822), .Y(n1824) );
  NAND3X1 U2097 ( .A(n1826), .B(n1825), .C(n1824), .Y(n710) );
  NAND2X1 U2098 ( .A(L2_HIT_COUNTER[16]), .B(n1419), .Y(n1827) );
  INVX2 U2099 ( .A(n1827), .Y(n2075) );
  NAND2X1 U2100 ( .A(L1_MISS_COUNTER[16]), .B(n1419), .Y(n1828) );
  INVX2 U2101 ( .A(n1828), .Y(n2074) );
  INVX2 U2102 ( .A(L1_HIT_COUNTER[16]), .Y(n1829) );
  NOR2X1 U2103 ( .A(n1429), .B(n1829), .Y(n756) );
  INVX2 U2104 ( .A(MEM_ACCESS_COUNTER[16]), .Y(n1830) );
  NOR2X1 U2105 ( .A(n1429), .B(n1830), .Y(n788) );
  NAND2X1 U2106 ( .A(CYCLE_COUNTER[16]), .B(n1419), .Y(n1831) );
  INVX2 U2107 ( .A(n1831), .Y(n2073) );
  NAND2X1 U2108 ( .A(L2_MISS_COUNTER[16]), .B(n1419), .Y(n1832) );
  INVX2 U2109 ( .A(n1832), .Y(n2072) );
  AOI22X1 U2110 ( .A(n2075), .B(n1350), .C(n2074), .D(n1346), .Y(n1837) );
  AOI22X1 U2111 ( .A(l1_l2_mem_data[16]), .B(n1358), .C(L1_HIT_COUNTER[16]), 
        .D(n1354), .Y(n1836) );
  AOI22X1 U2112 ( .A(MEM_ACCESS_COUNTER[16]), .B(n1366), .C(n2073), .D(n1362), 
        .Y(n1834) );
  AOI22X1 U2113 ( .A(n2072), .B(n1374), .C(data_out[16]), .D(n1370), .Y(n1833)
         );
  AND2X2 U2114 ( .A(n1834), .B(n1833), .Y(n1835) );
  NAND3X1 U2115 ( .A(n1837), .B(n1836), .C(n1835), .Y(n708) );
  NAND2X1 U2116 ( .A(L2_HIT_COUNTER[17]), .B(n1419), .Y(n1838) );
  INVX2 U2117 ( .A(n1838), .Y(n2071) );
  NAND2X1 U2118 ( .A(L1_MISS_COUNTER[17]), .B(n1419), .Y(n1839) );
  INVX2 U2119 ( .A(n1839), .Y(n2070) );
  INVX2 U2120 ( .A(L1_HIT_COUNTER[17]), .Y(n1840) );
  NOR2X1 U2121 ( .A(n1429), .B(n1840), .Y(n755) );
  INVX2 U2122 ( .A(MEM_ACCESS_COUNTER[17]), .Y(n1841) );
  NOR2X1 U2123 ( .A(n1428), .B(n1841), .Y(n787) );
  NAND2X1 U2124 ( .A(CYCLE_COUNTER[17]), .B(n1419), .Y(n1842) );
  INVX2 U2125 ( .A(n1842), .Y(n2069) );
  NAND2X1 U2126 ( .A(L2_MISS_COUNTER[17]), .B(n1418), .Y(n1843) );
  INVX2 U2127 ( .A(n1843), .Y(n2068) );
  AOI22X1 U2128 ( .A(n2071), .B(n1350), .C(n2070), .D(n1346), .Y(n1848) );
  AOI22X1 U2129 ( .A(l1_l2_mem_data[17]), .B(n1358), .C(L1_HIT_COUNTER[17]), 
        .D(n1354), .Y(n1847) );
  AOI22X1 U2130 ( .A(MEM_ACCESS_COUNTER[17]), .B(n1366), .C(n2069), .D(n1362), 
        .Y(n1845) );
  AOI22X1 U2131 ( .A(n2068), .B(n1374), .C(data_out[17]), .D(n1370), .Y(n1844)
         );
  AND2X2 U2132 ( .A(n1845), .B(n1844), .Y(n1846) );
  NAND3X1 U2133 ( .A(n1848), .B(n1847), .C(n1846), .Y(n706) );
  NAND2X1 U2134 ( .A(L2_HIT_COUNTER[18]), .B(n1418), .Y(n1849) );
  INVX2 U2135 ( .A(n1849), .Y(n2067) );
  NAND2X1 U2136 ( .A(L1_MISS_COUNTER[18]), .B(n1418), .Y(n1850) );
  INVX2 U2137 ( .A(n1850), .Y(n2066) );
  INVX2 U2138 ( .A(L1_HIT_COUNTER[18]), .Y(n1851) );
  NOR2X1 U2139 ( .A(n1428), .B(n1851), .Y(n754) );
  INVX2 U2140 ( .A(MEM_ACCESS_COUNTER[18]), .Y(n1852) );
  NOR2X1 U2141 ( .A(n1428), .B(n1852), .Y(n786) );
  NAND2X1 U2142 ( .A(CYCLE_COUNTER[18]), .B(n1418), .Y(n1853) );
  INVX2 U2143 ( .A(n1853), .Y(n2065) );
  NAND2X1 U2144 ( .A(L2_MISS_COUNTER[18]), .B(n1418), .Y(n1854) );
  INVX2 U2145 ( .A(n1854), .Y(n2064) );
  AOI22X1 U2146 ( .A(n2067), .B(n1350), .C(n2066), .D(n1346), .Y(n1859) );
  AOI22X1 U2147 ( .A(l1_l2_mem_data[18]), .B(n1358), .C(L1_HIT_COUNTER[18]), 
        .D(n1354), .Y(n1858) );
  AOI22X1 U2148 ( .A(MEM_ACCESS_COUNTER[18]), .B(n1366), .C(n2065), .D(n1362), 
        .Y(n1856) );
  AOI22X1 U2149 ( .A(n2064), .B(n1374), .C(data_out[18]), .D(n1370), .Y(n1855)
         );
  AND2X2 U2150 ( .A(n1856), .B(n1855), .Y(n1857) );
  NAND3X1 U2151 ( .A(n1859), .B(n1858), .C(n1857), .Y(n704) );
  NAND2X1 U2152 ( .A(L2_HIT_COUNTER[19]), .B(n1418), .Y(n1860) );
  INVX2 U2153 ( .A(n1860), .Y(n2063) );
  NAND2X1 U2154 ( .A(L1_MISS_COUNTER[19]), .B(n1418), .Y(n1861) );
  INVX2 U2155 ( .A(n1861), .Y(n2062) );
  INVX2 U2156 ( .A(L1_HIT_COUNTER[19]), .Y(n1862) );
  NOR2X1 U2157 ( .A(n1428), .B(n1862), .Y(n753) );
  INVX2 U2158 ( .A(MEM_ACCESS_COUNTER[19]), .Y(n1863) );
  NOR2X1 U2159 ( .A(n1428), .B(n1863), .Y(n785) );
  NAND2X1 U2160 ( .A(CYCLE_COUNTER[19]), .B(n1418), .Y(n1864) );
  INVX2 U2161 ( .A(n1864), .Y(n2061) );
  NAND2X1 U2162 ( .A(L2_MISS_COUNTER[19]), .B(n1418), .Y(n1865) );
  INVX2 U2163 ( .A(n1865), .Y(n2060) );
  AOI22X1 U2164 ( .A(n2063), .B(n1349), .C(n2062), .D(n1346), .Y(n1870) );
  AOI22X1 U2165 ( .A(l1_l2_mem_data[19]), .B(n1357), .C(L1_HIT_COUNTER[19]), 
        .D(n1354), .Y(n1869) );
  AOI22X1 U2166 ( .A(MEM_ACCESS_COUNTER[19]), .B(n1365), .C(n2061), .D(n1362), 
        .Y(n1867) );
  AOI22X1 U2167 ( .A(n2060), .B(n1373), .C(data_out[19]), .D(n1370), .Y(n1866)
         );
  AND2X2 U2168 ( .A(n1867), .B(n1866), .Y(n1868) );
  NAND3X1 U2169 ( .A(n1870), .B(n1869), .C(n1868), .Y(n702) );
  NAND2X1 U2170 ( .A(L2_HIT_COUNTER[20]), .B(n1418), .Y(n1871) );
  INVX2 U2171 ( .A(n1871), .Y(n2059) );
  NAND2X1 U2172 ( .A(L1_MISS_COUNTER[20]), .B(n1418), .Y(n1872) );
  INVX2 U2173 ( .A(n1872), .Y(n2058) );
  INVX2 U2174 ( .A(L1_HIT_COUNTER[20]), .Y(n1873) );
  NOR2X1 U2175 ( .A(n1428), .B(n1873), .Y(n752) );
  INVX2 U2176 ( .A(MEM_ACCESS_COUNTER[20]), .Y(n1874) );
  NOR2X1 U2177 ( .A(n1428), .B(n1874), .Y(n784) );
  NAND2X1 U2178 ( .A(CYCLE_COUNTER[20]), .B(n1418), .Y(n1875) );
  INVX2 U2179 ( .A(n1875), .Y(n2057) );
  NAND2X1 U2180 ( .A(L2_MISS_COUNTER[20]), .B(n1418), .Y(n1876) );
  INVX2 U2181 ( .A(n1876), .Y(n2056) );
  AOI22X1 U2182 ( .A(n2059), .B(n1349), .C(n2058), .D(n1345), .Y(n1881) );
  AOI22X1 U2183 ( .A(l1_l2_mem_data[20]), .B(n1357), .C(L1_HIT_COUNTER[20]), 
        .D(n1353), .Y(n1880) );
  AOI22X1 U2184 ( .A(MEM_ACCESS_COUNTER[20]), .B(n1365), .C(n2057), .D(n1361), 
        .Y(n1878) );
  AOI22X1 U2185 ( .A(n2056), .B(n1373), .C(data_out[20]), .D(n1369), .Y(n1877)
         );
  AND2X2 U2186 ( .A(n1878), .B(n1877), .Y(n1879) );
  NAND3X1 U2187 ( .A(n1881), .B(n1880), .C(n1879), .Y(n700) );
  NAND2X1 U2188 ( .A(L2_HIT_COUNTER[21]), .B(n1418), .Y(n1882) );
  INVX2 U2189 ( .A(n1882), .Y(n2055) );
  NAND2X1 U2190 ( .A(L1_MISS_COUNTER[21]), .B(n1418), .Y(n1883) );
  INVX2 U2191 ( .A(n1883), .Y(n2054) );
  INVX2 U2192 ( .A(L1_HIT_COUNTER[21]), .Y(n1884) );
  NOR2X1 U2193 ( .A(n1428), .B(n1884), .Y(n751) );
  INVX2 U2194 ( .A(MEM_ACCESS_COUNTER[21]), .Y(n1885) );
  NOR2X1 U2195 ( .A(n1428), .B(n1885), .Y(n783) );
  NAND2X1 U2196 ( .A(CYCLE_COUNTER[21]), .B(n1418), .Y(n1886) );
  INVX2 U2197 ( .A(n1886), .Y(n2053) );
  NAND2X1 U2198 ( .A(L2_MISS_COUNTER[21]), .B(n1418), .Y(n1887) );
  INVX2 U2199 ( .A(n1887), .Y(n2052) );
  AOI22X1 U2200 ( .A(n2055), .B(n1349), .C(n2054), .D(n1345), .Y(n1892) );
  AOI22X1 U2201 ( .A(l1_l2_mem_data[21]), .B(n1357), .C(L1_HIT_COUNTER[21]), 
        .D(n1353), .Y(n1891) );
  AOI22X1 U2202 ( .A(MEM_ACCESS_COUNTER[21]), .B(n1365), .C(n2053), .D(n1361), 
        .Y(n1889) );
  AOI22X1 U2203 ( .A(n2052), .B(n1373), .C(data_out[21]), .D(n1369), .Y(n1888)
         );
  AND2X2 U2204 ( .A(n1889), .B(n1888), .Y(n1890) );
  NAND3X1 U2205 ( .A(n1892), .B(n1891), .C(n1890), .Y(n698) );
  NAND2X1 U2206 ( .A(L2_HIT_COUNTER[22]), .B(n1418), .Y(n1893) );
  INVX2 U2207 ( .A(n1893), .Y(n2051) );
  NAND2X1 U2208 ( .A(L1_MISS_COUNTER[22]), .B(n1417), .Y(n1894) );
  INVX2 U2209 ( .A(n1894), .Y(n2050) );
  INVX2 U2210 ( .A(L1_HIT_COUNTER[22]), .Y(n1895) );
  NOR2X1 U2211 ( .A(n1428), .B(n1895), .Y(n750) );
  INVX2 U2212 ( .A(MEM_ACCESS_COUNTER[22]), .Y(n1896) );
  NOR2X1 U2213 ( .A(n1428), .B(n1896), .Y(n782) );
  NAND2X1 U2214 ( .A(CYCLE_COUNTER[22]), .B(n1417), .Y(n1897) );
  INVX2 U2215 ( .A(n1897), .Y(n2049) );
  NAND2X1 U2216 ( .A(L2_MISS_COUNTER[22]), .B(n1417), .Y(n1898) );
  INVX2 U2217 ( .A(n1898), .Y(n2048) );
  AOI22X1 U2218 ( .A(n2051), .B(n1349), .C(n2050), .D(n1345), .Y(n1903) );
  AOI22X1 U2219 ( .A(l1_l2_mem_data[22]), .B(n1357), .C(L1_HIT_COUNTER[22]), 
        .D(n1353), .Y(n1902) );
  AOI22X1 U2220 ( .A(MEM_ACCESS_COUNTER[22]), .B(n1365), .C(n2049), .D(n1361), 
        .Y(n1900) );
  AOI22X1 U2221 ( .A(n2048), .B(n1373), .C(data_out[22]), .D(n1369), .Y(n1899)
         );
  AND2X2 U2222 ( .A(n1900), .B(n1899), .Y(n1901) );
  NAND3X1 U2223 ( .A(n1903), .B(n1902), .C(n1901), .Y(n696) );
  NAND2X1 U2224 ( .A(L2_HIT_COUNTER[23]), .B(n1417), .Y(n1904) );
  INVX2 U2225 ( .A(n1904), .Y(n2047) );
  NAND2X1 U2226 ( .A(L1_MISS_COUNTER[23]), .B(n1417), .Y(n1905) );
  INVX2 U2227 ( .A(n1905), .Y(n2046) );
  INVX2 U2228 ( .A(L1_HIT_COUNTER[23]), .Y(n1906) );
  NOR2X1 U2229 ( .A(n1428), .B(n1906), .Y(n749) );
  INVX2 U2230 ( .A(MEM_ACCESS_COUNTER[23]), .Y(n1907) );
  NOR2X1 U2231 ( .A(n1429), .B(n1907), .Y(n781) );
  NAND2X1 U2232 ( .A(CYCLE_COUNTER[23]), .B(n1417), .Y(n1908) );
  INVX2 U2233 ( .A(n1908), .Y(n2045) );
  NAND2X1 U2234 ( .A(L2_MISS_COUNTER[23]), .B(n1417), .Y(n1909) );
  INVX2 U2235 ( .A(n1909), .Y(n2044) );
  AOI22X1 U2236 ( .A(n2047), .B(n1349), .C(n2046), .D(n1345), .Y(n1914) );
  AOI22X1 U2237 ( .A(l1_l2_mem_data[23]), .B(n1357), .C(L1_HIT_COUNTER[23]), 
        .D(n1353), .Y(n1913) );
  AOI22X1 U2238 ( .A(MEM_ACCESS_COUNTER[23]), .B(n1365), .C(n2045), .D(n1361), 
        .Y(n1911) );
  AOI22X1 U2239 ( .A(n2044), .B(n1373), .C(data_out[23]), .D(n1369), .Y(n1910)
         );
  AND2X2 U2240 ( .A(n1911), .B(n1910), .Y(n1912) );
  NAND3X1 U2241 ( .A(n1914), .B(n1913), .C(n1912), .Y(n694) );
  NAND2X1 U2242 ( .A(L2_HIT_COUNTER[24]), .B(n1417), .Y(n1915) );
  INVX2 U2243 ( .A(n1915), .Y(n2043) );
  NAND2X1 U2244 ( .A(L1_MISS_COUNTER[24]), .B(n1417), .Y(n1916) );
  INVX2 U2245 ( .A(n1916), .Y(n2042) );
  INVX2 U2246 ( .A(L1_HIT_COUNTER[24]), .Y(n1917) );
  NOR2X1 U2247 ( .A(n1428), .B(n1917), .Y(n748) );
  INVX2 U2248 ( .A(MEM_ACCESS_COUNTER[24]), .Y(n1918) );
  NOR2X1 U2249 ( .A(n1428), .B(n1918), .Y(n780) );
  NAND2X1 U2250 ( .A(CYCLE_COUNTER[24]), .B(n1417), .Y(n1919) );
  INVX2 U2251 ( .A(n1919), .Y(n2041) );
  NAND2X1 U2252 ( .A(L2_MISS_COUNTER[24]), .B(n1417), .Y(n1920) );
  INVX2 U2253 ( .A(n1920), .Y(n2040) );
  AOI22X1 U2254 ( .A(n2043), .B(n1349), .C(n2042), .D(n1345), .Y(n1925) );
  AOI22X1 U2255 ( .A(l1_l2_mem_data[24]), .B(n1357), .C(L1_HIT_COUNTER[24]), 
        .D(n1353), .Y(n1924) );
  AOI22X1 U2256 ( .A(MEM_ACCESS_COUNTER[24]), .B(n1365), .C(n2041), .D(n1361), 
        .Y(n1922) );
  AOI22X1 U2257 ( .A(n2040), .B(n1373), .C(data_out[24]), .D(n1369), .Y(n1921)
         );
  AND2X2 U2258 ( .A(n1922), .B(n1921), .Y(n1923) );
  NAND3X1 U2259 ( .A(n1925), .B(n1089), .C(n1923), .Y(n692) );
  NAND2X1 U2260 ( .A(L2_HIT_COUNTER[25]), .B(n1417), .Y(n1926) );
  INVX2 U2261 ( .A(n1926), .Y(n2039) );
  NAND2X1 U2262 ( .A(L1_MISS_COUNTER[25]), .B(n1417), .Y(n1927) );
  INVX2 U2263 ( .A(n1927), .Y(n2038) );
  INVX2 U2264 ( .A(L1_HIT_COUNTER[25]), .Y(n1928) );
  NOR2X1 U2265 ( .A(n1427), .B(n1928), .Y(n747) );
  INVX2 U2266 ( .A(MEM_ACCESS_COUNTER[25]), .Y(n1929) );
  NOR2X1 U2267 ( .A(n1427), .B(n1929), .Y(n779) );
  NAND2X1 U2268 ( .A(CYCLE_COUNTER[25]), .B(n1417), .Y(n1930) );
  INVX2 U2269 ( .A(n1930), .Y(n2037) );
  NAND2X1 U2270 ( .A(L2_MISS_COUNTER[25]), .B(n1417), .Y(n1931) );
  INVX2 U2271 ( .A(n1931), .Y(n2036) );
  AOI22X1 U2272 ( .A(n2039), .B(n1349), .C(n2038), .D(n1345), .Y(n1936) );
  AOI22X1 U2273 ( .A(l1_l2_mem_data[25]), .B(n1357), .C(L1_HIT_COUNTER[25]), 
        .D(n1353), .Y(n1935) );
  AOI22X1 U2274 ( .A(MEM_ACCESS_COUNTER[25]), .B(n1365), .C(n2037), .D(n1361), 
        .Y(n1933) );
  AOI22X1 U2275 ( .A(n2036), .B(n1373), .C(data_out[25]), .D(n1369), .Y(n1932)
         );
  AND2X2 U2276 ( .A(n1933), .B(n1932), .Y(n1934) );
  NAND3X1 U2277 ( .A(n1936), .B(n1090), .C(n1934), .Y(n690) );
  NAND2X1 U2278 ( .A(L2_HIT_COUNTER[26]), .B(n1417), .Y(n1937) );
  INVX2 U2279 ( .A(n1937), .Y(n2035) );
  NAND2X1 U2280 ( .A(L1_MISS_COUNTER[26]), .B(n1417), .Y(n1938) );
  INVX2 U2281 ( .A(n1938), .Y(n2034) );
  INVX2 U2282 ( .A(L1_HIT_COUNTER[26]), .Y(n1939) );
  NOR2X1 U2283 ( .A(n1427), .B(n1939), .Y(n746) );
  INVX2 U2284 ( .A(MEM_ACCESS_COUNTER[26]), .Y(n1940) );
  NOR2X1 U2285 ( .A(n1427), .B(n1940), .Y(n778) );
  NAND2X1 U2286 ( .A(CYCLE_COUNTER[26]), .B(n1417), .Y(n1941) );
  INVX2 U2287 ( .A(n1941), .Y(n2033) );
  NAND2X1 U2288 ( .A(L2_MISS_COUNTER[26]), .B(n1416), .Y(n1942) );
  INVX2 U2289 ( .A(n1942), .Y(n2032) );
  AOI22X1 U2290 ( .A(n2035), .B(n1349), .C(n2034), .D(n1345), .Y(n1947) );
  AOI22X1 U2291 ( .A(l1_l2_mem_data[26]), .B(n1357), .C(L1_HIT_COUNTER[26]), 
        .D(n1353), .Y(n1946) );
  AOI22X1 U2292 ( .A(MEM_ACCESS_COUNTER[26]), .B(n1365), .C(n2033), .D(n1361), 
        .Y(n1944) );
  AOI22X1 U2293 ( .A(n2032), .B(n1373), .C(data_out[26]), .D(n1369), .Y(n1943)
         );
  AND2X2 U2294 ( .A(n1944), .B(n1943), .Y(n1945) );
  NAND3X1 U2295 ( .A(n1947), .B(n1091), .C(n1945), .Y(n688) );
  NAND2X1 U2296 ( .A(L2_HIT_COUNTER[27]), .B(n1416), .Y(n1948) );
  INVX2 U2297 ( .A(n1948), .Y(n2031) );
  NAND2X1 U2298 ( .A(L1_MISS_COUNTER[27]), .B(n1416), .Y(n1949) );
  INVX2 U2299 ( .A(n1949), .Y(n2030) );
  INVX2 U2300 ( .A(L1_HIT_COUNTER[27]), .Y(n1950) );
  NOR2X1 U2301 ( .A(n1427), .B(n1950), .Y(n745) );
  INVX2 U2302 ( .A(MEM_ACCESS_COUNTER[27]), .Y(n1951) );
  NOR2X1 U2303 ( .A(n1427), .B(n1951), .Y(n777) );
  NAND2X1 U2304 ( .A(CYCLE_COUNTER[27]), .B(n1416), .Y(n1952) );
  INVX2 U2305 ( .A(n1952), .Y(n2029) );
  NAND2X1 U2306 ( .A(L2_MISS_COUNTER[27]), .B(n1416), .Y(n1953) );
  INVX2 U2307 ( .A(n1953), .Y(n2028) );
  AOI22X1 U2308 ( .A(n2031), .B(n1349), .C(n2030), .D(n1345), .Y(n1958) );
  AOI22X1 U2309 ( .A(l1_l2_mem_data[27]), .B(n1357), .C(L1_HIT_COUNTER[27]), 
        .D(n1353), .Y(n1957) );
  AOI22X1 U2310 ( .A(MEM_ACCESS_COUNTER[27]), .B(n1365), .C(n2029), .D(n1361), 
        .Y(n1955) );
  AOI22X1 U2311 ( .A(n2028), .B(n1373), .C(data_out[27]), .D(n1369), .Y(n1954)
         );
  AND2X2 U2312 ( .A(n1955), .B(n1954), .Y(n1956) );
  NAND3X1 U2313 ( .A(n1958), .B(n1092), .C(n1956), .Y(n686) );
  NAND2X1 U2314 ( .A(L2_HIT_COUNTER[28]), .B(n1416), .Y(n1959) );
  INVX2 U2315 ( .A(n1959), .Y(n2027) );
  NAND2X1 U2316 ( .A(L1_MISS_COUNTER[28]), .B(n1416), .Y(n1960) );
  INVX2 U2317 ( .A(n1960), .Y(n2026) );
  INVX2 U2318 ( .A(L1_HIT_COUNTER[28]), .Y(n1961) );
  NOR2X1 U2319 ( .A(n1427), .B(n1961), .Y(n744) );
  INVX2 U2320 ( .A(MEM_ACCESS_COUNTER[28]), .Y(n1962) );
  NOR2X1 U2321 ( .A(n1427), .B(n1962), .Y(n776) );
  NAND2X1 U2322 ( .A(CYCLE_COUNTER[28]), .B(n1416), .Y(n1963) );
  INVX2 U2323 ( .A(n1963), .Y(n2025) );
  NAND2X1 U2324 ( .A(L2_MISS_COUNTER[28]), .B(n1416), .Y(n1964) );
  INVX2 U2325 ( .A(n1964), .Y(n2024) );
  AOI22X1 U2326 ( .A(n2027), .B(n1349), .C(n2026), .D(n1345), .Y(n1969) );
  AOI22X1 U2327 ( .A(l1_l2_mem_data[28]), .B(n1357), .C(L1_HIT_COUNTER[28]), 
        .D(n1353), .Y(n1968) );
  AOI22X1 U2328 ( .A(MEM_ACCESS_COUNTER[28]), .B(n1365), .C(n2025), .D(n1361), 
        .Y(n1966) );
  AOI22X1 U2329 ( .A(n2024), .B(n1373), .C(data_out[28]), .D(n1369), .Y(n1965)
         );
  AND2X2 U2330 ( .A(n1966), .B(n1965), .Y(n1967) );
  NAND3X1 U2331 ( .A(n1969), .B(n1093), .C(n1967), .Y(n684) );
  NAND2X1 U2332 ( .A(L2_HIT_COUNTER[29]), .B(n1416), .Y(n1970) );
  INVX2 U2333 ( .A(n1970), .Y(n2023) );
  NAND2X1 U2334 ( .A(L1_MISS_COUNTER[29]), .B(n1416), .Y(n1971) );
  INVX2 U2335 ( .A(n1971), .Y(n2022) );
  INVX2 U2336 ( .A(L1_HIT_COUNTER[29]), .Y(n1972) );
  NOR2X1 U2337 ( .A(n1427), .B(n1972), .Y(n743) );
  INVX2 U2338 ( .A(MEM_ACCESS_COUNTER[29]), .Y(n1973) );
  NOR2X1 U2339 ( .A(n1427), .B(n1973), .Y(n775) );
  NAND2X1 U2340 ( .A(CYCLE_COUNTER[29]), .B(n1416), .Y(n1974) );
  INVX2 U2341 ( .A(n1974), .Y(n2021) );
  NAND2X1 U2342 ( .A(L2_MISS_COUNTER[29]), .B(n1416), .Y(n1975) );
  INVX2 U2343 ( .A(n1975), .Y(n2020) );
  AOI22X1 U2344 ( .A(n2023), .B(n1349), .C(n2022), .D(n1345), .Y(n1980) );
  AOI22X1 U2345 ( .A(l1_l2_mem_data[29]), .B(n1357), .C(L1_HIT_COUNTER[29]), 
        .D(n1353), .Y(n1979) );
  AOI22X1 U2346 ( .A(MEM_ACCESS_COUNTER[29]), .B(n1365), .C(n2021), .D(n1361), 
        .Y(n1977) );
  AOI22X1 U2347 ( .A(n2020), .B(n1373), .C(data_out[29]), .D(n1369), .Y(n1976)
         );
  AND2X2 U2348 ( .A(n1977), .B(n1976), .Y(n1978) );
  NAND3X1 U2349 ( .A(n1980), .B(n1094), .C(n1978), .Y(n682) );
  NAND2X1 U2350 ( .A(L2_HIT_COUNTER[30]), .B(n1416), .Y(n1981) );
  INVX2 U2351 ( .A(n1981), .Y(n2019) );
  NAND2X1 U2352 ( .A(L1_MISS_COUNTER[30]), .B(n1416), .Y(n1982) );
  INVX2 U2353 ( .A(n1982), .Y(n2018) );
  INVX2 U2354 ( .A(L1_HIT_COUNTER[30]), .Y(n1983) );
  NOR2X1 U2355 ( .A(n1427), .B(n1983), .Y(n742) );
  INVX2 U2356 ( .A(MEM_ACCESS_COUNTER[30]), .Y(n1984) );
  NOR2X1 U2357 ( .A(n1427), .B(n1984), .Y(n774) );
  NAND2X1 U2358 ( .A(CYCLE_COUNTER[30]), .B(n1416), .Y(n1985) );
  INVX2 U2359 ( .A(n1985), .Y(n2017) );
  NAND2X1 U2360 ( .A(L2_MISS_COUNTER[30]), .B(n1416), .Y(n1986) );
  INVX2 U2361 ( .A(n1986), .Y(n2016) );
  AOI22X1 U2362 ( .A(n2019), .B(n1349), .C(n2018), .D(n1345), .Y(n1991) );
  AOI22X1 U2363 ( .A(l1_l2_mem_data[30]), .B(n1357), .C(L1_HIT_COUNTER[30]), 
        .D(n1353), .Y(n1990) );
  AOI22X1 U2364 ( .A(MEM_ACCESS_COUNTER[30]), .B(n1365), .C(n2017), .D(n1361), 
        .Y(n1988) );
  AOI22X1 U2365 ( .A(n2016), .B(n1373), .C(data_out[30]), .D(n1369), .Y(n1987)
         );
  AND2X2 U2366 ( .A(n1988), .B(n1987), .Y(n1989) );
  NAND3X1 U2367 ( .A(n1991), .B(n1095), .C(n1989), .Y(n680) );
  NAND2X1 U2368 ( .A(L2_HIT_COUNTER[31]), .B(n1416), .Y(n1992) );
  INVX2 U2369 ( .A(n1992), .Y(n2015) );
  NAND2X1 U2370 ( .A(L1_MISS_COUNTER[31]), .B(n1415), .Y(n1993) );
  INVX2 U2371 ( .A(n1993), .Y(n2014) );
  INVX2 U2372 ( .A(L1_HIT_COUNTER[31]), .Y(n1994) );
  NOR2X1 U2373 ( .A(n1427), .B(n1994), .Y(n741) );
  INVX2 U2374 ( .A(MEM_ACCESS_COUNTER[31]), .Y(n1995) );
  NOR2X1 U2375 ( .A(n1427), .B(n1995), .Y(n773) );
  NAND2X1 U2376 ( .A(CYCLE_COUNTER[31]), .B(n1415), .Y(n1996) );
  INVX2 U2377 ( .A(n1996), .Y(n2013) );
  NAND2X1 U2378 ( .A(L2_MISS_COUNTER[31]), .B(n1415), .Y(n1997) );
  INVX2 U2379 ( .A(n1997), .Y(n2012) );
  AOI22X1 U2380 ( .A(n2015), .B(n1349), .C(n2014), .D(n1345), .Y(n2010) );
  AOI22X1 U2381 ( .A(l1_l2_mem_data[31]), .B(n1357), .C(L1_HIT_COUNTER[31]), 
        .D(n1353), .Y(n2009) );
  AOI22X1 U2382 ( .A(MEM_ACCESS_COUNTER[31]), .B(n1365), .C(n2013), .D(n1361), 
        .Y(n2007) );
  AOI22X1 U2383 ( .A(n2012), .B(n1373), .C(data_out[31]), .D(n1369), .Y(n2006)
         );
  AND2X2 U2384 ( .A(n2007), .B(n2006), .Y(n2008) );
  NAND3X1 U2385 ( .A(n2010), .B(n1096), .C(n2008), .Y(n678) );
  OAI21X1 U2386 ( .A(N549), .B(n2166), .C(n1186), .Y(N550) );
  OAI21X1 U2387 ( .A(n2167), .B(n2165), .C(n1189), .Y(N551) );
  OAI21X1 U2388 ( .A(n2168), .B(n2164), .C(n1192), .Y(N552) );
  OAI21X1 U2389 ( .A(n2169), .B(n2163), .C(n1195), .Y(N553) );
  OAI21X1 U2390 ( .A(n2170), .B(n2162), .C(n1305), .Y(N554) );
  XNOR2X1 U2391 ( .A(remaining_l1_writes[6]), .B(n1305), .Y(N555) );
  OR2X1 U2392 ( .A(n1305), .B(remaining_l1_writes[6]), .Y(n2161) );
  XNOR2X1 U2393 ( .A(remaining_l1_writes[7]), .B(n2161), .Y(N556) );
  INVX2 U2394 ( .A(remaining_l1_writes[5]), .Y(n2162) );
  INVX2 U2395 ( .A(remaining_l1_writes[4]), .Y(n2163) );
  INVX2 U2396 ( .A(remaining_l1_writes[3]), .Y(n2164) );
  INVX2 U2397 ( .A(remaining_l1_writes[2]), .Y(n2165) );
  INVX2 U2398 ( .A(remaining_l1_writes[1]), .Y(n2166) );
  INVX2 U2399 ( .A(remaining_l1_writes[0]), .Y(N549) );
  INVX2 U2400 ( .A(n1186), .Y(n2167) );
  INVX2 U2401 ( .A(n1189), .Y(n2168) );
  INVX2 U2402 ( .A(n1192), .Y(n2169) );
  INVX2 U2403 ( .A(n1195), .Y(n2170) );
  OAI21X1 U2404 ( .A(N560), .B(n2181), .C(n1198), .Y(N561) );
  OAI21X1 U2405 ( .A(n2182), .B(n2180), .C(n1201), .Y(N562) );
  OAI21X1 U2406 ( .A(n2183), .B(n2179), .C(n1204), .Y(N563) );
  OAI21X1 U2407 ( .A(n2184), .B(n2178), .C(n1207), .Y(N564) );
  OAI21X1 U2408 ( .A(n2185), .B(n2177), .C(n1308), .Y(N565) );
  XNOR2X1 U2409 ( .A(remaining_l2_writes[6]), .B(n1308), .Y(N566) );
  OR2X1 U2410 ( .A(n1308), .B(remaining_l2_writes[6]), .Y(n2176) );
  XNOR2X1 U2411 ( .A(remaining_l2_writes[7]), .B(n2176), .Y(N567) );
  INVX2 U2412 ( .A(remaining_l2_writes[5]), .Y(n2177) );
  INVX2 U2413 ( .A(remaining_l2_writes[4]), .Y(n2178) );
  INVX2 U2414 ( .A(remaining_l2_writes[3]), .Y(n2179) );
  INVX2 U2415 ( .A(remaining_l2_writes[2]), .Y(n2180) );
  INVX2 U2416 ( .A(remaining_l2_writes[0]), .Y(N560) );
  INVX2 U2417 ( .A(remaining_l2_writes[1]), .Y(n2181) );
  INVX2 U2418 ( .A(n1198), .Y(n2182) );
  INVX2 U2419 ( .A(n1201), .Y(n2183) );
  INVX2 U2420 ( .A(n1204), .Y(n2184) );
  INVX2 U2421 ( .A(n1207), .Y(n2185) );
  NOR3X1 U2422 ( .A(addr_buffer[23]), .B(addr_buffer[25]), .C(addr_buffer[24]), 
        .Y(n2186) );
  NOR3X1 U2423 ( .A(addr_buffer[18]), .B(addr_buffer[20]), .C(addr_buffer[19]), 
        .Y(n2187) );
  INVX2 U2424 ( .A(n1302), .Y(n2190) );
  INVX2 U2425 ( .A(n1277), .Y(n2191) );
  INVX2 U2426 ( .A(n1314), .Y(n2192) );
  INVX2 U2427 ( .A(n413), .Y(n2194) );
  INVX2 U2428 ( .A(n412), .Y(n2195) );
  INVX2 U2429 ( .A(n409), .Y(n2196) );
  INVX2 U2430 ( .A(n408), .Y(n2197) );
  INVX2 U2431 ( .A(n407), .Y(n2198) );
  INVX2 U2432 ( .A(n406), .Y(n2199) );
  INVX2 U2433 ( .A(n403), .Y(n2200) );
  INVX2 U2434 ( .A(n596), .Y(n2202) );
  INVX2 U2435 ( .A(n599), .Y(n2203) );
  INVX2 U2436 ( .A(n600), .Y(n2204) );
  INVX2 U2437 ( .A(n601), .Y(n2205) );
  INVX2 U2438 ( .A(n602), .Y(n2206) );
  INVX2 U2439 ( .A(n607), .Y(n2207) );
  INVX2 U2440 ( .A(n608), .Y(n2208) );
  INVX2 U2441 ( .A(n1271), .Y(n2209) );
  INVX2 U2442 ( .A(n1294), .Y(n2210) );
  INVX2 U2443 ( .A(n1288), .Y(n2211) );
  INVX2 U2444 ( .A(n1234), .Y(n2212) );
  INVX2 U2445 ( .A(n1183), .Y(n2213) );
  INVX2 U2446 ( .A(n1255), .Y(n2214) );
  INVX2 U2447 ( .A(n1323), .Y(n2216) );
  INVX2 U2448 ( .A(n1213), .Y(n2217) );
  INVX2 U2449 ( .A(remaining_l2_writes[2]), .Y(n2219) );
  INVX2 U2450 ( .A(n641), .Y(n2220) );
  INVX2 U2451 ( .A(n643), .Y(n2221) );
  INVX2 U2452 ( .A(data_buffer[31]), .Y(n2222) );
  INVX2 U2453 ( .A(data_buffer[30]), .Y(n2223) );
  INVX2 U2454 ( .A(data_buffer[29]), .Y(n2224) );
  INVX2 U2455 ( .A(data_buffer[28]), .Y(n2225) );
  INVX2 U2456 ( .A(data_buffer[27]), .Y(n2226) );
  INVX2 U2457 ( .A(data_buffer[26]), .Y(n2227) );
  INVX2 U2458 ( .A(data_buffer[25]), .Y(n2228) );
  INVX2 U2459 ( .A(data_buffer[24]), .Y(n2229) );
  INVX2 U2460 ( .A(data_buffer[23]), .Y(n2230) );
  INVX2 U2461 ( .A(data_buffer[22]), .Y(n2231) );
  INVX2 U2462 ( .A(data_buffer[21]), .Y(n2232) );
  INVX2 U2463 ( .A(data_buffer[20]), .Y(n2233) );
  INVX2 U2464 ( .A(data_buffer[19]), .Y(n2234) );
  INVX2 U2465 ( .A(data_buffer[18]), .Y(n2235) );
  INVX2 U2466 ( .A(data_buffer[17]), .Y(n2236) );
  INVX2 U2467 ( .A(data_buffer[16]), .Y(n2237) );
  INVX2 U2468 ( .A(data_buffer[15]), .Y(n2238) );
  INVX2 U2469 ( .A(data_buffer[14]), .Y(n2239) );
  INVX2 U2470 ( .A(data_buffer[13]), .Y(n2240) );
  INVX2 U2471 ( .A(data_buffer[12]), .Y(n2241) );
  INVX2 U2472 ( .A(data_buffer[11]), .Y(n2242) );
  INVX2 U2473 ( .A(data_buffer[10]), .Y(n2243) );
  INVX2 U2474 ( .A(data_buffer[9]), .Y(n2244) );
  INVX2 U2475 ( .A(data_buffer[8]), .Y(n2245) );
  INVX2 U2476 ( .A(data_buffer[7]), .Y(n2246) );
  INVX2 U2477 ( .A(data_buffer[6]), .Y(n2247) );
  INVX2 U2478 ( .A(data_buffer[5]), .Y(n2248) );
  INVX2 U2479 ( .A(data_buffer[4]), .Y(n2249) );
  INVX2 U2480 ( .A(data_buffer[3]), .Y(n2250) );
  INVX2 U2481 ( .A(data_buffer[2]), .Y(n2251) );
  INVX2 U2482 ( .A(data_buffer[1]), .Y(n2252) );
  INVX2 U2483 ( .A(data_buffer[0]), .Y(n2253) );
  INVX2 U2484 ( .A(l1_rw), .Y(n2256) );
  INVX2 U2485 ( .A(l1_l2_mem_data_buffer[0]), .Y(n2257) );
  INVX2 U2486 ( .A(l1_l2_mem_data_buffer[31]), .Y(n2258) );
  INVX2 U2487 ( .A(l1_l2_mem_data_buffer[30]), .Y(n2259) );
  INVX2 U2488 ( .A(l1_l2_mem_data_buffer[29]), .Y(n2260) );
  INVX2 U2489 ( .A(l1_l2_mem_data_buffer[28]), .Y(n2261) );
  INVX2 U2490 ( .A(l1_l2_mem_data_buffer[27]), .Y(n2262) );
  INVX2 U2491 ( .A(l1_l2_mem_data_buffer[26]), .Y(n2263) );
  INVX2 U2492 ( .A(l1_l2_mem_data_buffer[25]), .Y(n2264) );
  INVX2 U2493 ( .A(l1_l2_mem_data_buffer[24]), .Y(n2265) );
  INVX2 U2494 ( .A(l1_l2_mem_data_buffer[23]), .Y(n2266) );
  INVX2 U2495 ( .A(l1_l2_mem_data_buffer[22]), .Y(n2267) );
  INVX2 U2496 ( .A(l1_l2_mem_data_buffer[21]), .Y(n2268) );
  INVX2 U2497 ( .A(l1_l2_mem_data_buffer[20]), .Y(n2269) );
  INVX2 U2498 ( .A(l1_l2_mem_data_buffer[19]), .Y(n2270) );
  INVX2 U2499 ( .A(l1_l2_mem_data_buffer[18]), .Y(n2271) );
  INVX2 U2500 ( .A(l1_l2_mem_data_buffer[17]), .Y(n2272) );
  INVX2 U2501 ( .A(l1_l2_mem_data_buffer[16]), .Y(n2273) );
  INVX2 U2502 ( .A(l1_l2_mem_data_buffer[15]), .Y(n2274) );
  INVX2 U2503 ( .A(l1_l2_mem_data_buffer[14]), .Y(n2275) );
  INVX2 U2504 ( .A(l1_l2_mem_data_buffer[13]), .Y(n2276) );
  INVX2 U2505 ( .A(l1_l2_mem_data_buffer[12]), .Y(n2277) );
  INVX2 U2506 ( .A(l1_l2_mem_data_buffer[11]), .Y(n2278) );
  INVX2 U2507 ( .A(l1_l2_mem_data_buffer[10]), .Y(n2279) );
  INVX2 U2508 ( .A(l1_l2_mem_data_buffer[9]), .Y(n2280) );
  INVX2 U2509 ( .A(l1_l2_mem_data_buffer[8]), .Y(n2281) );
  INVX2 U2510 ( .A(l1_l2_mem_data_buffer[7]), .Y(n2282) );
  INVX2 U2511 ( .A(l1_l2_mem_data_buffer[6]), .Y(n2283) );
  INVX2 U2512 ( .A(l1_l2_mem_data_buffer[5]), .Y(n2284) );
  INVX2 U2513 ( .A(l1_l2_mem_data_buffer[4]), .Y(n2285) );
  INVX2 U2514 ( .A(l1_l2_mem_data_buffer[3]), .Y(n2286) );
  INVX2 U2515 ( .A(l1_l2_mem_data_buffer[2]), .Y(n2287) );
  INVX2 U2516 ( .A(l1_l2_mem_data_buffer[1]), .Y(n2288) );
  INVX2 U2517 ( .A(transaction_done), .Y(n2289) );
endmodule

