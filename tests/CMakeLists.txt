set(ISAEC_TEST_SRC
    test_main.cpp
    test_binding.cpp
    test_spec.cpp
    test_vector.cpp
    test_color.cpp
    test_posvel.cpp
    test_rng.cpp
    test_bitset128.cpp
    test_field_class.cpp
    test_codec.cpp
    test_archive.cpp
    test_anm2.cpp
    test_anm2_player.cpp
    test_framebuffer.cpp
    test_rooms.cpp
    test_input.cpp
    test_sandbox.cpp
)

# Only meaningful when there is a decoder to test. A build with
# ISAEC_WITH_PNG=OFF would otherwise assert against a stub that always fails.
if(ISAEC_PNG_FOUND)
  list(APPEND ISAEC_TEST_SRC test_image.cpp)
endif()

add_executable(isaec_tests ${ISAEC_TEST_SRC})

target_include_directories(isaec_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(isaec_tests PRIVATE isaec_core isaec_lua)

if(ISAEC_PNG_FOUND)
  target_compile_definitions(isaec_tests PRIVATE ISAEC_TEST_PNG=1)
endif()

add_test(NAME isaec_tests COMMAND isaec_tests)
