`timescale 1ns/1ps

module decoder_2x4_tb;

reg A;
reg B;
reg EN;

wire Y0;
wire Y1;
wire Y2;
wire Y3;

decoder_2x4 uut (
    .A(A),
    .B(B),
    .EN(EN),
    .Y0(Y0),
    .Y1(Y1),
    .Y2(Y2),
    .Y3(Y3)
);

initial begin
    $display("EN A B | Y0 Y1 Y2 Y3");
    $display("---------------------");

    EN = 0; A = 0; B = 0; #10;
    $display("%b  %b %b |  %b  %b  %b  %b", EN,A,B,Y0,Y1,Y2,Y3);

    EN = 1; A = 0; B = 0; #10;
    $display("%b  %b %b |  %b  %b  %b  %b", EN,A,B,Y0,Y1,Y2,Y3);

    EN = 1; A = 0; B = 1; #10;
    $display("%b  %b %b |  %b  %b  %b  %b", EN,A,B,Y0,Y1,Y2,Y3);

    EN = 1; A = 1; B = 0; #10;
    $display("%b  %b %b |  %b  %b  %b  %b", EN,A,B,Y0,Y1,Y2,Y3);

    EN = 1; A = 1; B = 1; #10;
    $display("%b  %b %b |  %b  %b  %b  %b", EN,A,B,Y0,Y1,Y2,Y3);

    $finish;
end

endmodule