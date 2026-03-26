cmake_minimum_required(VERSION 3.10)
project(Shurufa)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Define the library as a shared library (DLL)
add_library(shurufa SHARED 
    src/main.cpp
    src/shurufa.cpp
    src/CandidateWindow.cpp
    src/StatusBar.cpp
    src/PinyinEngine.cpp
    src/TranslationEngine.cpp
    src/shurufa.def
)

# Link against necessary Windows libraries for TSF and UI
target_link_libraries(shurufa PRIVATE 
    msctf.lib
    user32.lib
    gdi32.lib
    gdiplus.lib
    ole32.lib
    uuid.lib
    psapi.lib
)

# Output name for the DLL
set_target_properties(shurufa PROPERTIES OUTPUT_NAME "shurufa")
