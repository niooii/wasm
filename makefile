ASSEMBLER = as
LINKER = ld

ASMFLAGS = -g

SRC_DIR = src
INCLUDE_DIR = include
BUILD_DIR = build

# get all the source file and ssuch
SRCS = $(wildcard $(SRC_DIR)/*.s)
OBJS = $(SRCS:$(SRC_DIR)/%.s=$(BUILD_DIR)/%.o)

TARGET = wasm

$(BUILD_DIR)/$(TARGET): $(OBJS)
	$(LINKER) -o $@ $^

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.s | $(BUILD_DIR)
	$(ASSEMBLER) $(ASMFLAGS) -I$(INCLUDE_DIR) -o $@ $<

$(BUILD_DIR):
	mkdir -p $@

clean:
	rm -rf $(BUILD_DIR) $(TARGET)

.PHONY: clean
