`default_nettype none

module dmem_ctrl (
    input  wire        clk,
    input  wire        rst,

    input  wire        req,
    input  wire        we,
    input  wire [15:0] addr,
    input  wire [15:0] wdata,
    input  wire [1:0]  be,

    output wire        ready,

    output wire        mem_re,
    output wire        mem_we,
    output wire [15:0] mem_addr,
    output wire [15:0] mem_wdata,
    output wire [1:0]  mem_be
);

    reg rd_pend;

    assign ready    = req && (we || rd_pend);

    assign mem_re   = req && !we && !rd_pend;
    assign mem_we   = req && we;

    assign mem_addr  = addr;
    assign mem_wdata = wdata;
    assign mem_be    = be;

    always @(posedge clk) begin
        if (rst) begin
            rd_pend <= 1'b0;
        end
        else if (req && !we) begin
            if (!rd_pend)
                rd_pend <= 1'b1;
            else
                rd_pend <= 1'b0;
        end
        else begin
            rd_pend <= 1'b0;
        end
    end

endmodule

`default_nettype wire
