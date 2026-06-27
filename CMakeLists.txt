cmake_minimum_required(VERSION 3.16)
project(PacketAnalyzer VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(COMMON_DPI_SOURCES
    src/pcap_reader.cpp
    src/packet_parser.cpp
    src/sni_extractor.cpp
    src/types.cpp
)

# Basic packet parser/inspector
add_executable(packet_analyzer
    src/main.cpp
    src/pcap_reader.cpp
    src/packet_parser.cpp
)
target_include_directories(packet_analyzer PRIVATE ${CMAKE_SOURCE_DIR}/include)

# Single-threaded DPI
add_executable(dpi_simple
    src/main_working.cpp
    ${COMMON_DPI_SOURCES}
)
target_include_directories(dpi_simple PRIVATE ${CMAKE_SOURCE_DIR}/include)

# Multi-threaded DPI engine
add_executable(dpi_engine
    src/dpi_mt.cpp
    ${COMMON_DPI_SOURCES}
)
target_include_directories(dpi_engine PRIVATE ${CMAKE_SOURCE_DIR}/include)

if(MSVC)
    target_compile_options(packet_analyzer PRIVATE /W4)
    target_compile_options(dpi_simple PRIVATE /W4)
    target_compile_options(dpi_engine PRIVATE /W4)
else()
    target_compile_options(packet_analyzer PRIVATE -Wall -Wextra -Wpedantic)
    target_compile_options(dpi_simple PRIVATE -Wall -Wextra -Wpedantic)
    target_compile_options(dpi_engine PRIVATE -Wall -Wextra -Wpedantic)
endif()
