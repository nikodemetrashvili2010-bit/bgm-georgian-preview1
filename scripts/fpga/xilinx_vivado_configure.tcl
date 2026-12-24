
if {! [info exists hw_device]} {
    error "The variable 'hw_device' is expected to be set"
}

# Vivado-ს ახალ ვერსიას open_hw_manager უნდა, ძველებს კი open_hw.
# 2023-ის ვერსია წერს: "WARNING: 'open_hw' is deprecated, please use 'open_hw_manager' instead."
# 2018-ის ვერსია კი open_hw_manager-ს საერთოდ ვერ ცნობს.

if {$fpga_board == "qmtech_kintex_7"} {
    # რატომღაც else-ის ჩვეულებრივი სკრიპტი
    # QMTech Kintex-7 დაფაზე არ მუშაობს,
    # ეს სკრიპტი კი მუშაობს.
    # ამის გარკვევა Xilinx-თან
    # ან Vivado-ს სკრიპტების მცოდნესთან ღირს.

    open_hw
    connect_hw_server
    current_hw_target
    open_hw_target
    current_hw_device
    set_property PROGRAM.FILE fpga_project.bit [current_hw_device]
    program_hw_devices                         [current_hw_device]
    close_hw_target
    close_hw

} else {

    open_hw
    connect_hw_server
    open_hw_target
    set_property PROGRAM.FILE fpga_project.bit [get_hw_devices $hw_device]
    program_hw_devices                         [get_hw_devices $hw_device]
    close_hw_target
    close_hw
}

# ნახეთ https://stackoverflow.com/questions/55495977/automate-the-usage-of-vivado-gui-by-using-tcl-scripts
# ნახეთ https://docs.xilinx.com/r/en-US/ug835-vivado-tcl-commands/program_hw_devices
