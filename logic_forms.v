`timescale 1ns/1ps

module logic_forms(x1, x2, x3, f_mdnf, f_mknf);
    input x1, x2, x3;
    output f_mdnf, f_mknf;

    wire nx2_nand, nx3_nand;
    wire t1_nand, t2_nand;

    wire nx1_nor, nx2_nor, nx3_nor;
    wire s1_nor, s2_nor;

    // MDNF:
    // f = !x3*x2*x1 OR x3*!x2*x1
    nand(nx2_nand, x2, x2);
    nand(nx3_nand, x3, x3);

    nand(t1_nand, x1, x2, nx3_nand);
    nand(t2_nand, x1, nx2_nand, x3);

    nand(f_mdnf, t1_nand, t2_nand);

    // MKNF:
    // f = x1 * (x2 OR x3) * (!x2 OR !x3)
    nor(nx1_nor, x1, x1);

    nor(s1_nor, x2, x3);

    nor(nx2_nor, x2, x2);
    nor(nx3_nor, x3, x3);
    nor(s2_nor, nx2_nor, nx3_nor);

    nor(f_mknf, nx1_nor, s1_nor, s2_nor);
endmodule
