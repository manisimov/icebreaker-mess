sources := buttons_leds.v
top := buttons
project_name := buttons

.PHONY: clean prog
all: $(project_name).bin

$(project_name).json: $(sources)
	yosys -p "synth_ice40 -top $(top) -json $(project_name).json" $(sources)

$(project_name).asc: $(project_name).json icebreaker.pcf
	nextpnr-ice40 --up5k --package sg48 --pcf icebreaker.pcf --json $< --asc $@

$(project_name).bin: $(project_name).asc
	icepack  $< $@

prog: $(project_name).bin
	sudo iceprog $<

clean:
	rm -rf *.json *.asc *.bin
