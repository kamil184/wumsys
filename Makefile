# yosys-config hardcodes the cross compiler used to build the OSS CAD Suite,
# so only take the flags from it and compile with the local toolchain.
CXX ?= clang++
YOSYS_FLAGS := $(shell yosys-config --cxxflags --ldflags)
PLUGINS := wumsys.so
SRCS := $(wildcard src/*.cc)

all: $(PLUGINS)

wumsys.so: $(SRCS)
	$(CXX) -O2 -shared -o $@ $(SRCS) $(YOSYS_FLAGS)

test: wumsys.so
	python3 tests/run.py

clean:
	rm -f $(PLUGINS)

.PHONY: all test clean
