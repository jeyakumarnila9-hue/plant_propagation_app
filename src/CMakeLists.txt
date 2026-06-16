cmake_minimum_required(VERSION 3.13.1)

# 1. Define your project workspace name and languages
project(plant_classifier_native LANGUAGES C CXX)

# 2. Include the helper utility scripts provided by Edge Impulse
# This gives us access to the RECURSIVE_FIND_FILE_APPEND command
include(edge-impulse-sdk/cmake/utils.cmake)

# 3. Automatically find all C and C++ source files inside your folders
RECURSIVE_FIND_FILE_APPEND(MODEL_SOURCE "tflite-model" "*.cpp")
RECURSIVE_FIND_FILE_APPEND(SDK_SOURCE "edge-impulse-sdk" "*.cpp")
RECURSIVE_FIND_FILE_APPEND(SDK_C_SOURCE "edge-impulse-sdk" "*.c")

# 4. Compile everything into a shared library named 'app' so Flutter can find it
add_library(app SHARED
        wrapper.cpp
        ${MODEL_SOURCE}
        ${SDK_SOURCE}
        ${SDK_C_SOURCE}
)

# 5. Point the compiler to where all the header (.h) configuration files are hidden
target_include_directories(app PRIVATE
        .
        model-parameters
        tflite-model
        edge-impulse-sdk
        edge-impulse-sdk/classifier
        edge-impulse-sdk/third_party/flatbuffers/include
        edge-impulse-sdk/third_party/ruy
        edge-impulse-sdk/third_party/gemmlowp
)

# 6. Turn off microcontroller-specific requirements (like energy meters)
target_compile_definitions(app PRIVATE EI_CLASSIFIER_NO_WATT_CHIP=1)