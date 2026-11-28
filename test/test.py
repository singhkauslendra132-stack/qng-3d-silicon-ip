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

    for pix in:
        dut.ui_in.value = pix
        dut.uio_in.value = 0b00000100
        await ClockCycles(dut.clk, 1)

    for pix in:
        dut.ui_in.value = pix
        dut.uio_in.value = 0b00000110
        await ClockCycles(dut.clk, 1)

    await ClockCycles(dut.clk, 2)
    uio_val = int(dut.uio_out.value)
    assert (uio_val & 0b00001000) != 0, "valid_out flag should be high!"
