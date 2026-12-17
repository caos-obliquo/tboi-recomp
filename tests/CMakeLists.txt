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
    test_wav.cpp
    test_asset_provider.cpp
    test_anm2.cpp
    test_anm2_player.cpp
    test_framebuffer.cpp
    test_rooms.cpp
    test_null_renderer.cpp
    ${CMAKE_SOURCE_DIR}/src/platform/null_renderer.cpp
    test_input.cpp
    test_sandbox.cpp
    test_room_move.cpp
    test_room_scene.cpp
    test_room_game.cpp
    test_smoke_run.cpp
    test_audio.cpp
    ${CMAKE_SOURCE_DIR}/src/platform/null_audio.cpp
)

# The SDL audio backend needs a sound to be absent, not a sound card: the tests
# drive it through pull() and, when a device exists, the dummy SDL driver.
if(ISAEC_AUDIO_FOUND)
  list(APPEND ISAEC_TEST_SRC test_sdl_audio.cpp ${CMAKE_SOURCE_DIR}/src/platform/sdl_audio.cpp)
endif()

# Only meaningful when there is a decoder to test. A build with
# ISAEC_WITH_PNG=OFF would otherwise assert against a stub that always fails.
if(ISAEC_PNG_FOUND)
  list(APPEND ISAEC_TEST_SRC test_image.cpp)
endif()

# The SDL2 backend is the only renderer that can produce real pixels on a
# developer host, so it is the one the backend contract is measured against.
# The test forces SDL_VIDEODRIVER=dummy at run time, so CI needs no display.
# A host without SDL2 simply does not build these cases; the headless backend
# and the software compositor still cover the rest.
if(ISAEC_SDL_FOUND)
  list(APPEND ISAEC_TEST_SRC
    test_sdl_renderer.cpp
    ${CMAKE_SOURCE_DIR}/src/platform/sdl_renderer.cpp)
endif()

add_executable(isaec_tests ${ISAEC_TEST_SRC})

target_include_directories(isaec_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(isaec_tests PRIVATE isaec_core isaec_lua)

if(ISAEC_SDL_FOUND OR ISAEC_AUDIO_FOUND)
  target_link_libraries(isaec_tests PRIVATE SDL2::SDL2)
endif()

if(ISAEC_PNG_FOUND)
  target_compile_definitions(isaec_tests PRIVATE ISAEC_TEST_PNG=1)
endif()

add_test(NAME isaec_tests COMMAND isaec_tests)
