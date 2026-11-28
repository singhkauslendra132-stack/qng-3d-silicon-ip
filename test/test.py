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
    for pix in (40, 220, 40):
        dut.ui_in.value = pix
        dut.uio_in.value = 4
        await ClockCycles(dut.clk, 1)

    # Stream 3-pixel Right Wavefront Patch
    for pix in (40, 220, 40):
        dut.ui_in.value = pix
        dut.uio_in.value = 6
        await ClockCycles(dut.clk, 1)

    await ClockCycles(dut.clk, 2)
    uio_val = int(dut.uio_out.value)
    dut._log.info(f"QNG-3D Gate-Level Output: uo_out={int(dut.uo_out.value)}, uio_out={uio_val}")
    assert (uio_val & 8) != 0, "valid_out flag must be high"
