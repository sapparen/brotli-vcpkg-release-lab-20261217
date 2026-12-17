cmake_minimum_required(VERSION 3.20)
project(brotli_vcpkg_release_lab LANGUAGES C)

add_executable(brotli_lab main.c)

if(NOT EXISTS "${CMAKE_SOURCE_DIR}/vcpkg/vcpkg-marker.txt")
  message(FATAL_ERROR "The vcpkg bootstrap did not create vcpkg/vcpkg-marker.txt")
endif()

install(TARGETS brotli_lab RUNTIME DESTINATION bin)
install(FILES "${CMAKE_SOURCE_DIR}/vcpkg/vcpkg-marker.txt"
        DESTINATION bin RENAME release-marker.txt)
