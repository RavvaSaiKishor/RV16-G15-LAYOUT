`default_nettype none

module g15_asic_top (
    input  wire        clk,
    input  wire        rst,

    input  wire        m_req,
    input  wire        m_we,
    input  wire [15:0] m_addr,
    input  wire [15:0] m_wdata,
    input  wire [1:0]  m_be,
    output wire [15:0] m_rdata,
    output wire        m_ready,
    output wire        m_err,

    input  wire [15:0] ram_rdata,

    output wire [4:0]  ext_req,
    output wire        ext_we,
    output wire [15:0] ext_addr,
    output wire [15:0] ext_wdata,
    output wire [1:0]  ext_be,
    input  wire [79:0] ext_rdata,
    input  wire [4:0]  ext_ready,

    output wire        ram_re,
    output wire        ram_we,
    output wire [15:0] ram_addr,
    output wire [15:0] ram_wdata,
    output wire [1:0]  ram_be
);

    wire [5:0] s_req;
    wire [5:0] s_ready;
    wire [15:0] s0_rdata;
    wire [15:0] s1_rdata;
    wire [15:0] s2_rdata;
    wire [15:0] s3_rdata;
    wire [15:0] s4_rdata;
    wire [15:0] s5_rdata;

  wire ram_ready;

   assign s0_rdata = ram_rdata;

      assign s1_rdata = ext_rdata[15:0];
   assign s2_rdata = ext_rdata[31:16];
   assign s3_rdata = ext_rdata[47:32];
     assign s4_rdata = ext_rdata[63:48];
  assign s5_rdata = ext_rdata[79:64];

    assign s_ready = {ext_ready, ram_ready};

    assign ext_req   = s_req[5:1];
      assign ext_we    = m_we;
 assign ext_addr  = m_addr;
    assign ext_wdata = m_wdata;
    assign ext_be    = m_be;

    bus u_bus (
        .m_req(m_req),
        .m_we(m_we),
        .m_addr(m_addr),
        .m_wdata(m_wdata),
        .m_be(m_be),
        .m_rdata(m_rdata),
        .m_ready(m_ready),
        .m_err(m_err),
        .s_req(s_req),
        .s_we(),
        .s_addr(),
        .s_wdata(),
        .s_be(),
        .s0_rdata(s0_rdata),
        .s1_rdata(s1_rdata),
        .s2_rdata(s2_rdata),
        .s3_rdata(s3_rdata),
        .s4_rdata(s4_rdata),
        .s5_rdata(s5_rdata),
        .s_ready(s_ready)
    );

    dmem_ctrl u_dmem_ctrl (
        .clk(clk),
        .rst(rst),
        .req(s_req[0]),
        .we(m_we),
        .addr(m_addr),
        .wdata(m_wdata),
        .be(m_be),
        .ready(ram_ready),
        .mem_re(ram_re),
        .mem_we(ram_we),
        .mem_addr(ram_addr),
        .mem_wdata(ram_wdata),
        .mem_be(ram_be)
    );

endmodule

`default_nettype wire
