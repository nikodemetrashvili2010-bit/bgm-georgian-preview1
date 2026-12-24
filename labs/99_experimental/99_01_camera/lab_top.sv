`include "config.svh"

typedef enum {ov2640_rgb565_1024_768,
              ov5640_rgb565_480_272,
              ov5640_rgb565_800_480,
              ov5640_rgb565_1024_768,
              ov7670_rgb565_640_480} cameras_t;

module lab_top
# (
    parameter           clk_mhz        = 50,
	 parameter cameras_t cam            = ov7670_rgb565_640_480
)
(
   input                       clk,
   input                       rst,
   input                       cmos_clk,          //CMOS-ის გარე clock-ი 
 	inout                       cmos_scl,          //CMOS-ის i2c clock-ი
	inout                       cmos_sda,          //CMOS-ის i2c მონაცემები
	input                       cmos_vsync,        //CMOS-ის vsync
	input                       cmos_href,         //CMOS-ის hsync reference, მონაცემები valid-ია
	input                       cmos_pclk,         //CMOS-ის პიქსელის clock-ი
   output                      cmos_xclk,         //CMOS-ის გარე clock-ი 
	input   [7:0]               cmos_db,           //CMOS-ის მონაცემები
	output                      cmos_rst_n,        //CMOS-ის reset 
	output                      cmos_pwdn,         //CMOS-ის power down
	output reg[15:0]            pdata_o,
	output reg	                hblank,
	output reg                  de_o
);

wire[9:0]                       lut_index;
wire[31:0]                      lut_data;
wire                            i2c_addr_2byte;
reg [15:0] 						     write_data;

localparam logic [15:0] clk_div_cnt = clk_mhz * 10;

assign cmos_xclk = cmos_clk;
assign cmos_pwdn = 1'b0;
assign cmos_rst_n = 1'b1;

//I2C master კონტროლერი
i2c_config i2c_config_m0(
	.rst                        (rst                      ),
	.clk                        (clk                      ),
	.clk_div_cnt                (clk_div_cnt              ),
	.i2c_addr_2byte             (i2c_addr_2byte           ),
	.lut_index                  (lut_index                ),
	.lut_dev_addr               (lut_data[31:24]          ),
	.lut_reg_addr               (lut_data[23:8]           ),
	.lut_reg_data               (lut_data[7:0]            ),
	.error                      (                         ),
	.done                       (                         ),
	.i2c_scl                    (cmos_scl                 ),
	.i2c_sda                    (cmos_sda                 )
);

generate
case(cam)
    ov2640_rgb565_1024_768: begin: b1
        lut_ov2640_rgb565_1024_768 lut_ov2640_rgb565_1024_768_m0(
            .lut_index                  (lut_index                ),
            .lut_data                   (lut_data                 ),
            .i2c_addr_2byte             (i2c_addr_2byte           )
        );
    end: b1
    ov5640_rgb565_480_272: begin: b2
        lut_ov5640_rgb565_480_272 lut_ov5640_rgb565_480_272_m0(
            .lut_index                  (lut_index                ),
            .lut_data                   (lut_data                 ),
            .i2c_addr_2byte             (i2c_addr_2byte           )
        );
    end: b2
    ov5640_rgb565_800_480: begin: b3
        lut_ov5640_rgb565_800_480 lut_ov5640_rgb565_800_480_m0(
            .lut_index                  (lut_index                ),
            .lut_data                   (lut_data                 ),
            .i2c_addr_2byte             (i2c_addr_2byte           )
        );
    end: b3
    ov5640_rgb565_1024_768: begin: b4
        lut_ov5640_rgb565_1024_768 lut_ov5640_rgb565_1024_768_m0(
            .lut_index                  (lut_index                ),
            .lut_data                   (lut_data                 ),
            .i2c_addr_2byte             (i2c_addr_2byte           )
        );
    end: b4
    default: begin: b99
        lut_ov7670_rgb565_640_480 lut_ov7670_rgb565_640_480_m0(
            .lut_index                  (lut_index                ),
            .lut_data                   (lut_data                 ),
            .i2c_addr_2byte             (i2c_addr_2byte           )
        );
    end: b99
endcase
endgenerate

//CMOS სენსორის 8-ბიტიანი მონაცემები 16-ბიტიანად გადაგვყავს
cmos_8_16bit cmos_8_16bit_m0(
	.rst                        (rst                      ),
	.pclk                       (cmos_pclk                ),
	.pdata_i                    (cmos_db                  ),
	.de_i                       (cmos_href                ),
	.pdata_o                    (write_data               ),
	.hblank                     (hblank                   ),
	.de_o                       (de_o                     )
);

assign pdata_o = {write_data[4:0],write_data[10:5],write_data[15:11]};

endmodule