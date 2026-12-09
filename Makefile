#
# Makefile
# =============================================================================
# Urban bus routing microservice prototype (V port). Version 0.0.3
# =============================================================================
# A daemon written in V, designed and intended to be run as a microservice,
# implementing a simple urban bus routing prototype.
# =============================================================================
# (See the LICENSE file at the top of the source tree.)
#

BIN_DIR = bin
SRC_DIR = .

DMON = busd
EXEC = $(BIN_DIR)/$(DMON)
DEPS = $(SRC_DIR)

# Specify flags and other vars here.
V      = v
VFLAGS = -o $(EXEC)

RMFLAGS = -vR

# Making the target (the microservice executable).
$(EXEC): $(DEPS)
	$(V) $(VFLAGS) $(DEPS)

.PHONY: all clean

all: $(EXEC)

clean:
	$(RM) $(RMFLAGS) $(BIN_DIR)

# vim:set nu et ts=4 sw=4:
