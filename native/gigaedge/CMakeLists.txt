# SPDX-License-Identifier: MIT
cmake_minimum_required(VERSION 3.22)
project(LoreDubEdge LANGUAGES CXX)
include(FetchContent)
find_package(Threads REQUIRED)
if(POLICY CMP0135)
  cmake_policy(SET CMP0135 NEW)
endif()

# Берём из SDK только синтез речи. Для сборки не нужны ASR, LLM и LiteRT.
function(sources name url hash)
  FetchContent_Declare(${name} URL "${url}" URL_HASH "SHA256=${hash}" SOURCE_SUBDIR unused)
  FetchContent_MakeAvailable(${name})
  set(${name} "${${name}_SOURCE_DIR}" PARENT_SCOPE)
endfunction()
sources(sdk https://codeload.github.com/salute-developers/giga-edge-sdk/tar.gz/2b6ffad3c4f07be7a1447f267c1e12009698c6eb
  4ad033e32a38a1a6250e5273239330315a2cf9f044559a0d3b80641e59b82990)
sources(yaml https://codeload.github.com/jbeder/yaml-cpp/tar.gz/a6bbe0e50ac4074f0b9b44188c28cf00caf1a723
  e34592214d738498f2d2b4080c607dc59e5e63602b4b7af8d89bcfcc3f390015)
sources(json https://codeload.github.com/open-source-parsers/jsoncpp/tar.gz/69098a18b9af0c47549d9a271c054d13ca92b006
  3fbaa526f82df57744b3ce59bd00e0fe6fb3feb27ab62d9fd3a105baaaa4c268)
set(release https://github.com/microsoft/onnxruntime/releases/download/v1.22.0)
if(WIN32)
  sources(ort ${release}/onnxruntime-win-x64-1.22.0.zip
    174c616efc0271194488642a72f1a514e01487da4dfe84c49296d66e40ebe0da)
  set(ort_link onnxruntime.lib)
  install(FILES "${ort}/lib/onnxruntime.dll" DESTINATION .)
else()
  sources(ort ${release}/onnxruntime-linux-x64-1.22.0.tgz
    8344d55f93d5bc5021ce342db50f62079daf39aaafb5d311a451846228be49b3)
  set(ort_link libonnxruntime.so)
  install(FILES "${ort}/lib/libonnxruntime.so.1.22.0" DESTINATION . RENAME libonnxruntime.so.1)
endif()

set(root "${sdk}/giga_edge")
file(GLOB inc "${root}/lib/*/include" "${root}/lib/*/internal" "${root}/modules/*/include" "${root}/modules/*/internal")
file(GLOB_RECURSE src "${root}/modules/tts/src/interpreter/backends/vits/*.cpp"
  "${root}/modules/model/src/backends/onnxruntime/*.cpp" "${root}/modules/model/src/interpreter/*.cpp"
  "${root}/lib/data_reader/src/*.cpp" "${root}/lib/config_parser/src/*.cpp"
  "${root}/lib/common/src/*.cpp" "${root}/lib/environment/src/*.cpp")
list(FILTER src EXCLUDE REGEX "/(archive_.*|file_archive_common|in_memory_tar_reader|memory_mapped_tar_reader).cpp$")
file(GLOB parsers "${json}/src/lib_json/*.cpp" "${yaml}/src/*.cpp")
file(COPY "${ort}/include/" DESTINATION "${CMAKE_CURRENT_BINARY_DIR}/onnxruntime")
file(WRITE "${CMAKE_CURRENT_BINARY_DIR}/giga_edge/modules/tts/interpreter/backends.h"
  "#include \"giga_edge/modules/tts/interpreter/backends/vits/interpreter.h\"\n")

# Отключаем активное ожидание и у внутренних сессий синтезатора SDK.
set(interpreter "${root}/modules/model/src/backends/onnxruntime/interpreter.cpp")
list(REMOVE_ITEM src "${interpreter}")
file(READ "${interpreter}" source)
string(REPLACE "session_options_.SetGraphOptimizationLevel"
  "loredub::ConfigureDevice(session_options_);
  session_options_.SetGraphOptimizationLevel" source "${source}")
file(CONFIGURE OUTPUT interpreter.cpp CONTENT "#include \"device.h\"
@source@" @ONLY)

add_executable(loredub_edge main.cpp device.cpp interpreter.cpp ${src} ${parsers}
  "${root}/lib/threadpool/src/threadpool.cpp"
  "${root}/modules/tts/src/interpreter/registry.cpp"
  "${root}/modules/model/src/config_parser/common/interpreter.cpp"
  "${root}/modules/model/src/config_parser/yaml/interpreter.cpp")
target_compile_features(loredub_edge PRIVATE cxx_std_20)
target_compile_definitions(loredub_edge PRIVATE ORT_API_MANUAL_INIT ONNXRUNTIME_ENABLED YAML_CPP_STATIC_DEFINE)
target_include_directories(loredub_edge PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}" "${CMAKE_CURRENT_BINARY_DIR}" "${sdk}" "${root}"
  "${root}/contrib" "${json}/include" "${yaml}/include" ${inc})
target_link_libraries(loredub_edge PRIVATE "${ort}/lib/${ort_link}" Threads::Threads ${CMAKE_DL_LIBS})
if(MSVC)
  target_compile_options(loredub_edge PRIVATE /utf-8 /bigobj /Zc:__cplusplus /Zc:preprocessor /FIalgorithm /FIcstdint)
  target_compile_definitions(loredub_edge PRIVATE NOMINMAX WIN32_LEAN_AND_MEAN _USE_MATH_DEFINES _CRT_SECURE_NO_WARNINGS)
else()
  set_source_files_properties("${yaml}/src/emitterutils.cpp" PROPERTIES COMPILE_OPTIONS "-include;cstdint")
  target_compile_options(loredub_edge PRIVATE -include algorithm -ffunction-sections -fdata-sections)
  target_link_options(loredub_edge PRIVATE -Wl,--gc-sections)
  set_target_properties(loredub_edge PROPERTIES INSTALL_RPATH "$ORIGIN")
endif()
install(TARGETS loredub_edge RUNTIME DESTINATION .)
foreach(name IN ITEMS sdk json yaml ort)
  install(FILES "${${name}}/LICENSE" DESTINATION licenses RENAME "${name}.txt")
endforeach()
install(FILES "${sdk}/NOTICE" "${ort}/ThirdPartyNotices.txt" DESTINATION licenses)
