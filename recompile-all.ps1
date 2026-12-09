cd $PSScriptRoot -ErrorAction Stop

# Core
cd "$PSScriptRoot/core" -ErrorAction Stop
mkdir build -Force
cd build -ErrorAction Stop
cmake ..
cmake --build . --config Release

# Assembler
cd "$PSScriptRoot/asm" -ErrorAction Stop
mkdir build -Force
cd build -ErrorAction Stop
cmake ..
cmake --build . --config Release

# Runtime
cd "$PSScriptRoot/runtime" -ErrorAction Stop
mkdir build -Force
cd build -ErrorAction Stop
cmake ..
cmake --build . --config Release

# Debugger
cd "$PSScriptRoot/debugger" -ErrorAction Stop
mkdir build -Force
cd build -ErrorAction Stop
cmake ..
cmake --build . --config Release

# Return to parent
cd $PSScriptRoot -ErrorAction Stop

# Copy assembler to RTL test binaries
cp ./asm/build/Release/emcu-asm.exe ./rtl/test_binaries/emcu-asm.exe -Force