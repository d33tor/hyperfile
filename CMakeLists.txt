cmake_minimum_required(VERSION 3.25)

project(Hyperfile
  VERSION 0.1.0
  DESCRIPTION "Fast file management"
  LANGUAGES CXX
)

find_package(spdlog CONFIG REQUIRED)
find_package(fmt CONFIG REQUIRED)
find_package(ftxui CONFIG REQUIRED)

add_executable(hyperfile
  src/main.cpp
)

target_link_libraries(hyperfile PRIVATE
  spdlog::spdlog
  fmt::fmt
  ftxui::screen
  ftxui::dom
  ftxui::component
)

set_target_properties(hyperfile PROPERTIES
  CXX_STANDARD 23
  CXX_STANDARD_REQUIRED YES
  CXX_EXTENSIONS NO
)

target_compile_options(hyperfile PRIVATE
  $<$<CXX_COMPILER_ID:Clang,AppleClang,GNU>:-Wall;-Wextra;-Wpedantic>
  $<$<CXX_COMPILER_ID:MSVC>:/W4>
)
