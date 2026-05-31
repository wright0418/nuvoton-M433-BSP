# groups.cmake

# group System
add_library(Group_System OBJECT
  "${SOLUTION_ROOT}/../../../../Library/Device/Nuvoton/M433/Source/system_M433.c"
)
target_include_directories(Group_System PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_System PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_System_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_System_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_System PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_System PUBLIC
  Group_System_ABSTRACTIONS
)

# group User
add_library(Group_User OBJECT
  "${SOLUTION_ROOT}/../startup_M433_user.s"
  "${SOLUTION_ROOT}/../descriptors.c"
  "${SOLUTION_ROOT}/../main.c"
  "${SOLUTION_ROOT}/../hid_transfer.c"
  "${SOLUTION_ROOT}/../fmc_user.c"
  "${SOLUTION_ROOT}/../isp_user.c"
  "${SOLUTION_ROOT}/../targetdev.c"
  "${SOLUTION_ROOT}/../usbd_user.c"
)
target_include_directories(Group_User PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_INCLUDE_DIRECTORIES>
)
target_compile_definitions(Group_User PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_DEFINITIONS>
)
add_library(Group_User_ABSTRACTIONS INTERFACE)
target_link_libraries(Group_User_ABSTRACTIONS INTERFACE
  ${CONTEXT}_ABSTRACTIONS
)
target_compile_options(Group_User PUBLIC
  $<TARGET_PROPERTY:${CONTEXT},INTERFACE_COMPILE_OPTIONS>
)
target_link_libraries(Group_User PUBLIC
  Group_User_ABSTRACTIONS
)
set(COMPILE_DEFINITIONS
  __MICROLIB
)
cbuild_set_defines(AS_ARM COMPILE_DEFINITIONS)
set_source_files_properties("${SOLUTION_ROOT}/../startup_M433_user.s" PROPERTIES
  COMPILE_FLAGS "${COMPILE_DEFINITIONS}"
)
set_source_files_properties("${SOLUTION_ROOT}/../startup_M433_user.s" PROPERTIES
  COMPILE_OPTIONS "-masm=auto;-x;assembler"
)
