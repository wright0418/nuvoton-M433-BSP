# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID")
  file(MAKE_DIRECTORY "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID")
endif()
file(MAKE_DIRECTORY
  "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/1"
  "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID"
  "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID/tmp"
  "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID/src/ISP_HID+ISP_HID-stamp"
  "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID/src"
  "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID/src/ISP_HID+ISP_HID-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID/src/ISP_HID+ISP_HID-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "D:/Nuvoton/M433_Project/SampleCode/ISP/ISP_HID_PB8/KEIL/tmp/ISP_HID+ISP_HID/src/ISP_HID+ISP_HID-stamp${cfgdir}") # cfgdir has leading slash
endif()
