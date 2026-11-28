import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

@cocotb.test()
async def test_qng_3d_silicon(dut):
    clock = Clock(dut.clk, 20, units="ns")
    cocotb.start_soon(clock.start())

    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 2)

    # Stream 3-pixel Left Wavefront Patch
    left_pixels = [40, 220, 40]
    for pix in left_pixels:
        dut.ui_in.value = pix
        dut.uio_in.value = 0b00000100
        await ClockCycles(dut.clk, 1)

    # Stream 3-pixel Right Wavefront Patch
    right_pixels = [40, 220, 40]
    for pix in right_pixels:
        dut.ui_in.value = pix
        dut.uio_in.value = 0b00000110
        await ClockCycles(dut.clk, 1)

    await ClockCycles(dut.clk, 3)
    uio_val = int(dut.uio_out.value)
    dut._log.info(f"QNG-3D Gate-Level Output: uo_out={int(dut.uo_out.value)}, uio_out={bin(uio_val)}")
    assert (uio_val & 0b00001000) != 0, "valid_out flag must be high"
