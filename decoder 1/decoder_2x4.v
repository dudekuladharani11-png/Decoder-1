module decoder_2x4 (
    input A,
    input B,
    input EN,
    output reg Y0,
    output reg Y1,
    output reg Y2,
    output reg Y3
);

always @(*) begin
    if (EN == 1'b0) begin
        Y0 = 0;
        Y1 = 0;
        Y2 = 0;
        Y3 = 0;
    end
    else begin
        case ({A,B})
            2'b00: begin
                Y0 = 1; Y1 = 0; Y2 = 0; Y3 = 0;
            end
            2'b01: begin
                Y0 = 0; Y1 = 1; Y2 = 0; Y3 = 0;
            end
            2'b10: begin
                Y0 = 0; Y1 = 0; Y2 = 1; Y3 = 0;
            end
            2'b11: begin
                Y0 = 0; Y1 = 0; Y2 = 0; Y3 = 1;
            end
        endcase
    end
end

endmodule