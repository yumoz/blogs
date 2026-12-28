---
title: 01 CMake 宏与库依赖
---

# 01 CMake 宏与库依赖

# 宏

## 常见变量

在 CMake 中，有许多常见的变量可用于配置和管理构建过程。以下是一些常见的变量，包括当前源码路径：

1. `CMAKE_SOURCE_DIR`：当前 CMakeLists.txt 所在的源码目录的根路径。
2. `CMAKE_BINARY_DIR`：构建目录的根路径，即构建生成的可执行文件、库和其他构建输出的存放位置。
3. `CMAKE_CURRENT_SOURCE_DIR`：当前处理的 CMakeLists.txt 所在的源码目录的路径。
4. `CMAKE_CURRENT_BINARY_DIR`：当前处理的 CMakeLists.txt 所在的构建目录的路径。
5. `CMAKE_CURRENT_LIST_DIR`：当前处理的 CMakeLists.txt 所在的路径（源码目录或构建目录）。
6. `CMAKE_CURRENT_LIST_LINE`：当前正在处理的 CMakeLists.txt 的行号。
7. `CMAKE_MODULE_PATH`：一个用于指定额外的 CMake 模块（.cmake 文件）的搜索路径的列表。
8. `CMAKE_INCLUDE_CURRENT_DIR`：如果设置为 `ON`，则在构建过程中自动将当前处理的 CMakeLists.txt 所在的目录添加到包含路径中。
9. `CMAKE_LIBRARY_OUTPUT_DIRECTORY`：库文件的输出目录。
10. `CMAKE_RUNTIME_OUTPUT_DIRECTORY`：可执行文件的输出目录。
11. 'PROJECT_SOURCE_DIR' 子项目工程对应目录；

| 变量/宏 | 所指目录 |
| --- | --- |
| PROJECT_SOURCE_DIR | 工程的根目录 |
| PROJECT_BINARY_DIR | 运行cmake命令的目录，通常为${PROJECT_SOURCE_DIR}/build |
| PROJECT_NAME | 返回通过 project 命令定义的项目名称 |
| CMAKE_CURRENT_SOURCE_DIR | 当前处理的 CMakeLists.txt 所在的路径 |
| CMAKE_CURRENT_BINARY_DIR | target **编译**目录 |
| CMAKE_CURRENT_LIST_DIR | CMakeLists.txt 的完整路径 |
| EXECUTABLE_OUTPUT_PATH | 重新定义目标二进制可执行文件的存放位置 |
| LIBRARY_OUTPUT_PATH | 重新定义目标链接库文件的存放位置 |

以上是一些常用的 CMake 变量，其中包含了当前源码路径相关的变量。您可以在 CMakeLists.txt 文件中使用这些变量来设置路径、配置目录结构以及管理构建过程中的输出位置。

# 动态库相关

## **库依赖**

这里主要着重介绍一下`target_link_libraries`命令的几个关键字：

1. **PRIVATE**
2. **INTERFACE**
3. **PUBLIC**

这三个关键字的主要作用是指定的是目标文件依赖项的使用范围（scope），所以可以专门了解一下。

假设某个项目中存在两个动态链接库：动态链接库`liball.so`、动态链接库`libsub.so`。

对于**PRIVATE**关键字，使用的情形为：`liball.so`**使用**了`libsub.so`，但是`liball.so`并**不对外暴露**`libsub.so`的接口：

```text
target_link_libraries(all PRIVATE sub)
target_include_directories(all PRIVATE sub)
```

对于**INTERFACE**关键字，使用的情形为：`liball.so`**没有使用**`libsub.so`，但是`liball.so`**对外暴露**`libsub.so`的接口，也就是`liball.so`的头文件包含了`libsub.so`的头文件，在其它目标使用`liball.so`的功能的时候，可能必须要使用`libsub.so`的功能：

```text
target_link_libraries(all INTERFACE sub)
target_include_directories(all INTERFACE sub)
```

对于**PUBLIC**关键字（**PUBLIC=PRIVATE+INTERFACE**），使用的情形为：`liball.so`**使用**了`libsub.so`，并且`liball.so`**对外暴露**了`libsub.so`的接口：

```text
target_link_libraries(all PUBLIC sub)
target_include_directories(all PUBLIC sub)
```

## 依赖

添加依赖关系，项目依赖关系；

```
# 添加依赖，依赖内容为CMake生成的目标
add_dependencies(test myMath)
add_dependencies(CmakeDemo hello world)
```

## 单个头文件和单个库文件

```cmake
# FindLogger
# --------
#
# Find the Logger libraries
#
# Result Variables
# ^^^^^^^^^^^^^^^^
#
# The following variables will be defined:
#
# ``Logger_FOUND`` True if Logger found on the local system
#
# ``Logger_INCLUDE_DIRS`` Location of Logger header files
#
# ``Logger_LIBRARY_DIRS`` Location of Logger libraries
#
# ``Logger_LIBRARIES`` List of the Logger libraries found
#

include(${CMAKE_ROOT}/Modules/FindPackageHandleStandardArgs.cmake)
include(${CMAKE_ROOT}/Modules/SelectLibraryConfigurations.cmake)
include(${CMAKE_ROOT}/Modules/CMakeFindDependencyMacro.cmake)

#include(FindPackageHandleStandardArgs)

find_package(PkgConfig)
set(Baumer_FOUND TRUR)
set(Logger_VERSION "1.0.0")

if (DEFINED ENV{USR_LOCAL})
    set(USR_LOCAL "$ENV{USR_LOCAL}" CACHE STRING "")
else()
    set(USR_LOCAL /usr/local CACHE STRING "")
endif()

set(Logger_INCLUDE_DIRS ${USR_LOCAL}/include/logger.h CACHE STRING "")

set(Logger_LIBRARY_DIRS ${USR_LOCAL}/lib CACHE STRING "")
set(Logger_LIBRARIES ${USR_LOCAL}/lib/logger.so CACHE STRING "")

find_package_handle_standard_args(Logger REQUIRED_VARS Logger_LIBRARIES Logger_LIBRARY_DIRS Logger_INCLUDE_DIRS)
mark_as_advanced(Logger_INCLUDE_DIR Logger_LIBRARY)
```

## 以多个头文件和多个库文件为例

```cmake
# FindBaumer
# --------
#
# Find the Baumer libraries
#
# Result Variables
# ^^^^^^^^^^^^^^^^
#
# The following variables will be defined:
#
# ``Baumer_FOUND`` True if Baumer found on the local system
#
# ``Baumer_INCLUDE_DIRS`` Location of Baumer header files
#
# ``Baumer_LIBRARY_DIRS`` Location of Baumer libraries
#
# ``Baumer_LIBRARIES`` List of the Baumer libraries found
#

include(${CMAKE_ROOT}/Modules/FindPackageHandleStandardArgs.cmake)
include(${CMAKE_ROOT}/Modules/SelectLibraryConfigurations.cmake)
include(${CMAKE_ROOT}/Modules/CMakeFindDependencyMacro.cmake)

find_package(PkgConfig)
set(Baumer_FOUND TRUR)
set(Baumer_VERSION "1.0.0")

if (DEFINED ENV{VCPKG_ROOT} AND DEFINED ENV{VCPKG_DEFAULT_TRIPLET})
    set(Baumer_ROOT_DIR "$ENV{VCPKG_ROOT}/installed/$ENV{VCPKG_DEFAULT_TRIPLET}" CACHE STRING "")
endif()

if (DEFINED ENV{CMAKE_PREFIX_PATH})
  set(Baumer_ROOT_DIR $ENV{CMAKE_PREFIX_PATH})
endif()

# ---------------- find header files ----------------
# define macro func to find headers
macro(Baumer_FIND_INCLUDE varname foldername headername)
  if(NOT Baumer_${varname}_INCLUDE_DIR)
    find_path(
      Baumer_${varname}_INCLUDE_DIR
      NAMES ${foldername}/${headername}
      PATHS ${Baumer_ROOT_DIR}/include /usr/local/include)
    list(APPEND Baumer_INCLUDE_DIRS ${Baumer_${varname}_INCLUDE_DIR})
  endif()
endmacro(Baumer_FIND_INCLUDE)

# call macro func to find headers
Baumer_FIND_INCLUDE(bgapi2_ext            bgapi2_ext      bgapi2_ext.h)
Baumer_FIND_INCLUDE(bgapi2_ext_addons     bgapi2_ext      bgapi2_ext_addons.h)
Baumer_FIND_INCLUDE(bgapi2_ext_sc         bgapi2_ext_sc   bgapi2_ext_sc.h)
Baumer_FIND_INCLUDE(bgapi2_def            bgapi2_genicam  bgapi2_def.h)
Baumer_FIND_INCLUDE(bgapi2_featurenames   bgapi2_genicam  bgapi2_featurenames.h)
Baumer_FIND_INCLUDE(bgapi2_genicam        bgapi2_genicam  bgapi2_genicam.hpp)

if (UNIX)
  Baumer_FIND_INCLUDE(bgapi2_genicam      bgapi2_genicam  bgapi2_genicam.h)
  Baumer_FIND_INCLUDE(bgapi2_types        bgapi2_genicam  bgapi2_types.h)
endif()

set(Baumer_INCLUDE_DIRS ${Baumer_INCLUDE_DIRS} CACHE STRING "")
message("Baumer_INCLUDE_DIRS: " ${Baumer_INCLUDE_DIRS})

# ---------------- find library files----------------
# define macro func to find libs
macro(Baumer_FIND_LIBRARY libname)
  if(NOT Baumer_${varname}_LIBRARY)
     find_library(
       Baumer_${libname}_LIBRARY
       NAMES ${libname}
       PATHS ${Baumer_ROOT_DIR}/lib /usr/local/lib)
     get_filename_component(Baumer_${libname}_LIBRARY_DIR ${Baumer_${libname}_LIBRARY} DIRECTORY)
     list(APPEND Baumer_LIBRARY_DIRS ${Baumer_${libname}_LIBRARY_DIR})
     list(APPEND Baumer_LIBRARIES ${Baumer_${libname}_LIBRARY})
  endif()
endmacro(Baumer_FIND_LIBRARY)

# call macro func to find libs
if(WIN32)
    Baumer_FIND_LIBRARY(bgapi2_ext.lib)
    Baumer_FIND_LIBRARY(bgapi2_ext_sc.lib)
    Baumer_FIND_LIBRARY(bgapi2_genicam.lib)
elseif(UNIX)
    Baumer_FIND_LIBRARY(libbgapi2_ext.so)
    Baumer_FIND_LIBRARY(libbgapi2_ext_sc.so)
    Baumer_FIND_LIBRARY(libbgapi2_genicam.so)
    Baumer_FIND_LIBRARY(libbgapi2_gige.so)
    Baumer_FIND_LIBRARY(libbgapi2_img.so)
    Baumer_FIND_LIBRARY(libbgapi2_usb.so)
    Baumer_FIND_LIBRARY(libGCBase_gcc54_v3_2.so)
    Baumer_FIND_LIBRARY(libGenApi_gcc54_v3_2.so)
    Baumer_FIND_LIBRARY(libLog_gcc54_v3_2.so)
    Baumer_FIND_LIBRARY(liblog4cpp_gcc54_v3_2.so)
    Baumer_FIND_LIBRARY(libMathParser_gcc54_v3_2.so)
    Baumer_FIND_LIBRARY(libNodeMapData_gcc54_v3_2.so)
    Baumer_FIND_LIBRARY(libXmlParser_gcc54_v3_2.so)
endif(WIN32)

message("Baumer_LIBRARY_DIRS: " ${Baumer_LIBRARY_DIRS})
message("Baumer_LIBRARIES: " ${Baumer_LIBRARIES})

set(Baumer_LIBRARY_DIRS ${Baumer_LIBRARY_DIRS} CACHE STRING "")
set(Baumer_LIBRARIES ${Baumer_LIBRARIES} CACHE STRING "")

find_package_handle_standard_args(Baumer REQUIRED_VARS Baumer_LIBRARIES Baumer_LIBRARY_DIRS Baumer_INCLUDE_DIRS)
mark_as_advanced(Baumer_INCLUDE_DIRS Baumer_LIBRARIES)
```

# 技巧

## 文件隐藏-隐藏ui_*.h

如果你想要在CMake项目中避免在IDE中显示由`uic`生成的`ui_*.h`文件，除了使用`set_source_files_properties`命令之外，还有其他一些方法可以考虑：

1. **忽略特定文件**：
   在某些IDE中，如Visual Studio，你可以通过在项目文件中添加一个`.vcxproj`过滤器来忽略特定文件。这通常涉及到编辑项目文件或使用IDE提供的工具来排除文件。
2. **使用CMake的`target_sources`命令**：
   你可以在`target_sources`命令中仅添加你希望显示在IDE中的源文件，而排除`ui_*.h`文件。这样，虽然这些文件仍然会被编译，但它们不会出现在IDE的项目视图中。

`cmake
# 添加可执行文件或库，并排除ui_*.h文件
target_sources(MyApp PRIVATE
main.cpp
other_source.cpp
# 不包含 ui_*.h 文件
)`

1. **在IDE中手动排除文件**：
   在某些IDE中，如Qt Creator或Visual Studio，你可以在项目视图中右键点击文件，然后选择“排除”或“从项目中移除”，这样文件就不会出现在项目视图中。
2. **使用`set_target_properties`命令**：
   对于特定的目标，你可以使用`set_target_properties`命令来设置`FOLDER`属性，将源文件组织到特定的逻辑文件夹中，而将`ui_*.h`文件放在一个名为“Generated Files”或其他不易察觉的文件夹中。

`cmake
set_target_properties(MyApp PROPERTIES FOLDER "MyApp")
set_target_properties(ui_mainwindow.h PROPERTIES FOLDER "Generated Files")`

1. **使用CMake的`source_group`命令**：
   `source_group`命令可以用来在IDE中将文件组织到逻辑分组中。你可以创建一个名为“Generated Files”的分组，并将`ui_*.h`文件添加到这个分组。

`cmake
file(GLOB UI_HEADERS "${CMAKE_CURRENT_BINARY_DIR}/ui_*.h")
source_group("Generated Files" FILES ${UI_HEADERS})`

请注意，不同的IDE可能有不同的方法来处理这些情况，上述方法可能需要根据你使用的IDE进行调整。此外，一些IDE可能不支持所有这些方法，或者可能需要特定的插件或扩展来实现类似的功能。

## 如何设置启动项

在 CMake 中，设置启动项（也称为起始项目或默认目标）通常是通过指定一个可执行文件或自定义目标来完成的。这个启动项将是当你运行构建系统时默认构建的目标。在大多数情况下，你不需要手动设置启动项，因为当你只添加一个可执行文件时，CMake 会默认将其作为启动项。

如果你有多个可执行文件或自定义目标，并且想要指定其中一个作为启动项，你可以使用 `set_property` 命令来设置默认目标。以下是一个示例：

```cmake
# 假设你有一个名为 "MyApp" 的可执行文件
add_executable(MyApp main.cpp)

# 设置 "MyApp" 作为默认启动项
set_property(TARGET MyApp PROPERTY VS_STARTUP_PROJECT MyProject)
```

在这个例子中，`MyApp` 是你希望作为启动项的可执行文件的目标名称。`MyProject` 是你的 CMake 项目名称，它通常是在 `project` 命令中指定的。

如果你在使用 Visual Studio 并且有多个项目（例如，库和可执行文件），你可以在 `CMakeLists.txt` 文件中使用 `project` 命令来设置项目名称，然后在 `set_property` 命令中引用这个名称。

请注意，这个设置主要适用于 Visual Studio。对于其他构建系统或IDE，如 Makefile 或 Xcode，CMake 可能不会提供直接的方式来设置启动项。在这些情况下，你通常需要在 IDE 的项目配置中手动设置启动项。

如果你的项目中有多个可执行文件，并且你想要让 CMake 生成的所有可执行文件都成为启动项的候选，你可以使用 `add_custom_target` 来创建一个包含所有可执行文件的自定义目标，并将其设置为启动项：

```cmake
# 添加多个可执行文件
add_executable(MyApp1 main1.cpp)
add_executable(MyApp2 main2.cpp)
add_executable(MyApp3 main3.cpp)

# 创建一个自定义目标，依赖于所有可执行文件
add_custom_target(AllApps DEPENDS MyApp1 MyApp2 MyApp3)

# 设置 "AllApps" 作为默认启动项
set_property(TARGET AllApps PROPERTY VS_STARTUP_PROJECT MyProject)
```

在这个例子中，`AllApps` 是一个自定义目标，它依赖于 `MyApp1`、`MyApp2` 和 `MyApp3`。这样，当你在 IDE 中构建 `AllApps` 时，它将自动构建所有这些应用程序。

## 构建模式与宏指定

```
# 限制构建类型为 Debug 和 Release
set(CMAKE_CONFIGURATION_TYPES "Debug;Release")
```

在这个示例中，`set(CMAKE_CONFIGURATION_TYPES "Debug;Release")` 命令设置了可用的构建类型。这意味着当你使用 CMake 生成构建系统时（例如使用 `cmake ..` 命令），你将只能选择 Debug 或 Release 配置。

如果你在使用支持多配置生成的 IDE（如 Visual Studio），这个设置将确保 IDE 只提供这两种配置选项。对于生成 Makefile 或其他构建系统的生成器，这个设置将影响可用的构建类型。

请注意，如果你的项目中使用了任何条件判断构建类型的代码（例如使用 `$<CONFIG>` 语法），确保这些代码只对 Debug 和 Release 两种情况进行处理。

此外，如果你的项目需要特定的 Debug 和 Release 配置，你可以使用 `add_definitions` 或 `target_compile_definitions` 命令为不同的构建类型添加编译定义：

```cmake
# 为 Debug 构建类型添加编译定义
add_compile_definitions(_DEBUG)

# 为 Release 构建类型添加编译定义
if(CMAKE_BUILD_TYPE MATCHES Release)
  add_compile_definitions(NDEBUG)
  # 可以在这里添加其他 Release 特定的编译定义或优化
endif()
```

在这个示例中，`_DEBUG` 是在 Debug 模式下定义的一个宏，而 `NDEBUG` 是在 Release 模式下定义的一个宏，通常用于控制调试代码的编译。通过在 `if(CMAKE_BUILD_TYPE MATCHES Release)` 条件块中添加编译定义，你可以确保它们只在相应的构建类型中生效。

## 指定导出库后缀

可以把所有编译器、环境的写成一个if语句。

```cmake
# 为 Debug 和 Release 配置的库文件设置后缀
set_target_properties(VideoProcess PROPERTIES
  DEBUG_POSTFIX "_d"
  RELEASE_POSTFIX ""
)
```

## 调用脚本

### win

在 CMake 中执行 `.bat` 文件，你可以使用 `add_custom_command` 或 `add_custom_target` 命令，并在 `COMMAND` 参数中指定 `.bat` 文件的路径。CMake 会调用命令行来运行这个批处理文件。

以下是一个使用 `add_custom_command` 执行 `.bat` 文件的示例：

```cmake
# 定义一个自定义命令来执行 .bat 文件
add_custom_command(
  TARGET MyTarget POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E chdir %MyTargetDir% "myscript.bat"
  COMMENT "Executing myscript.bat after building MyTarget"
)

# 确保你的 .bat 文件位于 MyTargetDir 目录下
# 如果 .bat 文件位于其他位置，你需要提供完整的路径
```

在这个例子中，`MyTarget` 是你的 CMake 目标（例如，可执行文件或库）。`POST_BUILD` 指定了自定义命令的执行时机，即在目标构建完成后。`COMMAND` 指定了要执行的命令，这里使用了 `cmake -E chdir` 命令来改变当前工作目录到目标的目录（`%MyTargetDir%` 是一个 CMake 预定义变量，它指向目标文件所在的目录），然后执行 `myscript.bat`。

如果你的 `.bat` 文件位于不同的目录，你需要提供完整的路径或者使用 `CMAKE_COMMAND` 来确保正确的 `cmake` 命令行工具被调用，如下所示：

```cmake
add_custom_command(
  TARGET MyTarget POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E chdir "C:/path/to/bat/directory" "myscript.bat"
  COMMENT "Executing myscript.bat after building MyTarget"
)
```

此外，如果你想要在构建过程中创建一个自定义目标来运行 `.bat` 文件，可以使用 `add_custom_target` 命令：

```cmake
# 创建一个自定义目标来执行 .bat 文件
add_custom_target(
  run_myscript
  COMMAND ${CMAKE_COMMAND} -E chdir "C:/path/to/bat/directory" "myscript.bat"
  COMMENT "Executing myscript.bat"
)
```

在这个例子中，`run_myscript` 是自定义目标的名称。你可以通过 `make run_myscript`（或者在 IDE 中选择相应的目标）来执行这个目标，它将运行 `myscript.bat` 文件。

请确保你的 `.bat` 文件在执行时具有正确的权限，并且所有必要的环境变量都已经设置。如果你的 `.bat` 文件需要在特定的配置下运行（例如，Debug 或 Release），你可能需要在 `add_custom_command` 或 `add_custom_target` 中添加条件判断。

## 设置输出路径

- 设置可执行文件输出路径

```
SET(EXECUTABLE_OUTPUT_PATH ${PROJECT_SOURCE_DIR}/../bin)
```

- 设置静态库输出路径

```
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/../bin)
```

- 设置动态库输出路径，放在最后

```
SET_TARGET_PROPERTIES(dllname PROPERTIES RUNTIME_OUTPUT_DIRECTORY ../bin)
```

- 上面两条语句分别设置了Debug版本和Release版本下库文件的后缀名

```
set(CMAKE_DEBUG_POSTFIX "_d")    set(CMAKE_RELEASE_POSTFIX "_r")
```

- 设置了Debug版本和Release版本下可执行文件的后缀名

```
set_target_properties(${TARGET_NAME} PROPERTIES DEBUG_POSTFIX "_d")
set_target_properties(${TARGET_NAME} PROPERTIES RELEASE_POSTFIX "_r")
```

设置单个目标输出路径

```
set_target_properties(${target_name}
        PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/libs"
        LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/libs"
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/libs"
        FOLDER "lib")
```

## .cmake

如果希望所有的cmake配置跟随项目源码走，也可以将FindXXX.cmake放在指定的目录，比如当前项目的`cmake`目录下，随后需要在项目的CMakeList.txt里告知FindXXX.cmake所在目录，即：`list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_LIST_DIR}/cmake")`

# 命令

## Message

在CMake中，`message`命令用于在配置过程中向用户输出信息。这个命令可以输出不同级别的消息，包括`STATUS`、`WARNING`、`AUTHOR_WARNING`、`FATAL_ERROR`和`SEND_ERROR`。这些级别分别对应不同类型的信息和错误，可以帮助用户了解CMake配置过程中的情况。

以下是`message`命令的一些基本用法：

1. **输出一般信息** (`STATUS`):
   `cmake
   message(STATUS "This is a status message.")`
   这将输出一个普通的信息，通常用于提供配置过程中的进度更新或一般信息。
2. **输出警告** (`WARNING`):
   `cmake
   message(WARNING "This is a warning message.")`
   这将输出一个警告，通常用于提示用户某些条件可能不是最佳实践，但不会停止配置过程。
3. **输出作者警告** (`AUTHOR_WARNING`):
   `cmake
   message(AUTHOR_WARNING "This is an author warning message.")`
   作者警告是CMake 3.20引入的新级别，它类似于警告，但用于指示可能需要作者注意的问题，而不是影响最终用户的问题。
4. **输出致命错误** (`FATAL_ERROR`):
   `cmake
   message(FATAL_ERROR "This is a fatal error message.")`
   这将输出一个致命错误消息，并停止CMake配置过程。这通常用于指示配置失败，因为某些必需的条件没有满足。
5. **发送错误** (`SEND_ERROR`):
   `cmake
   message(SEND_ERROR "This is a send error message.")`
   `SEND_ERROR`是CMake 3.21引入的新级别，它的行为类似于`FATAL_ERROR`，但不会立即停止配置过程。相反，它会将错误发送到CMake的诊断通道，允许配置过程继续，直到遇到另一个致命错误或到达配置的末尾。

使用`message`命令时，你可以输出任何文本信息，包括变量的值或其他CMake命令的结果。例如：

```cmake
set(MY_VARIABLE "Hello, CMake!")
message(STATUS "My variable is: ${MY_VARIABLE}")
```

这将输出`MY_VARIABLE`变量的值。使用`message`命令可以帮助调试CMakeLists.txt文件，并提供有关配置过程的有用信息。

## file

在 CMake 中，如果你想递归地搜索项目中所有子文件夹中的 `*.h` 文件，你可以使用 `file(GLOB_RECURSE)` 命令。这个命令会递归地查找与给定模式匹配的所有文件。

以下是一个示例，展示了如何使用 `file(GLOB_RECURSE)` 命令来查找所有的 `*.h` 文件：

```cmake
# 递归查找所有的 *.h 文件
file(GLOB_RECURSE HEADER_FILES "${CMAKE_CURRENT_SOURCE_DIR}" "*.h")

# 现在 HEADER_FILES 变量包含了所有的 *.h 文件路径
# 你可以使用这些文件路径作为 add_executable 或 add_library 的参数
add_executable(MyApp ${HEADER_FILES} other_source_files.cpp)
# 或者
# add_library(MyLibrary ${HEADER_FILES} other_source_files.cpp)
```

在这个示例中，`${CMAKE_CURRENT_SOURCE_DIR}` 是当前源文件目录的路径，`*.h` 是一个模式，它匹配任何带有 `.h` 后缀的文件。`file(GLOB_RECURSE)` 命令会查找当前目录及其所有子目录下所有匹配该模式的文件，并将它们存储在变量 `HEADER_FILES` 中。

然后，你可以使用 `add_executable` 或 `add_library` 命令将这些头文件和其他源文件一起添加到你的项目中。请注意，虽然头文件通常不直接编译，但它们会被编译器用于处理源文件中的包含指令。因此，将头文件添加到可执行文件或库目标中是有意义的，尤其是当你想要确保它们被正确地包含在IDE的项目视图中时。

如果你只想递归地查找特定目录中的 `*.h` 文件，你可以指定一个不同的路径：

```cmake
file(GLOB_RECURSE HEADER_FILES "${CMAKE_SOURCE_DIR}/include" "*.h")
```

在这个例子中，`"${CMAKE_SOURCE_DIR}/include"` 是你想要开始递归搜索的目录。这将只匹配该目录及其子目录中的 `*.h` 文件。

## 目录组织 - source_group()

先看看官方给出的命令说明: source_group() 用于定义生成 IDE 工程时的源码分组 (source groups). 有两种创建方式:

```
source_group(<name> [FILES <src>...] [REGULAR_EXPRESSION <regex>])
source_group(TREE <root> [PREFIX <prefix>] [FILES <src>...])
```

用于定义工程中的源码属于哪个目录组, 主要用于 Visual Studio 中. 有以下选项:

- TREE CMake 会自动检测 \ 文件路径来确定需要创建的 source groups, 使得工程中的目录结构和实际文件在磁盘上的目录结构一致. 根据 \ 指定的根路径将 \ 中的路径截断为相对路径;
- PREFIX 在 \ 路径中的 Source group 和文件会被放在 \ group 中;
- FILES 将显式指定的所有源文件都放在 \ group 中, 如果是相对路径, 则是以当前源码路径为参考;
- REGULAR_EXPRESSION 可以匹配到正则表达式的源码文件会被放在 \ group 中. 如果某个源码文件可以和多个组进行匹配, 则该文件会被归到最后一个组; 如果某个源码文件没有和任一个组匹配上, 则该文件会被归到正则表达式的最后一个组.

\ 和 \ 中可以使用两个反斜杆 ‘\’ 符号来指定子 group.

目录组织问题（筛选器）

https://blog.csdn.net/technologyleader/article/details/125260395;

```
cmake_minimum_required(VERSION 2.8.9)
project(TEST)

set(SOURCES
main/main.h
main/main.cpp
)
set(MATHSRC
math/kalman.h
math/kalman.cpp
)
set(MATSRC
math/matrix/quat.h
math/matrix/quat.cpp
)
set(UAVSRC
uav/control.h
uav/control.cpp
)
source_group(main FILES ${SOURCES})
source_group(math FILES ${MATHSRC})
source_group(math\\matrix FILES ${MATSRC})
source_group(uav FILES ${UAVSRC})

add_executable(MAIN ${SOURCES} ${MATHSRC} ${MATSRC} ${UAVSRC})
```

对工程进行分类 - set_target_properties()

同类工程在一个的文件夹内，十分整洁. 可以使用 set_target_properties( )函数实现:

```cmake
# 创建一个自定义目标，用于组织所有构建目标
# 折叠 ZERO_CHECK
set_property(GLOBAL PROPERTY USE_FOLDERS ON)
set(PREDEFINED_TARGETS_FOLDER "CustomTargets") # 折叠到默认目录
# set_property(GLOBAL PROPERTY PREDEFINED_TARGETS_FOLDER "_CMakePredefinedTargets") # 折叠到指定目录
# 折叠all_build和ZERO_CHECK 到默认或指定筛选器中
##################################################################################
# 1. 打开允许创建文件夹的开关
set_property(GLOBAL PROPERTY USE_FOLDERS ON)
# 2. 把工程加到文件夹中 !!!!!!
set_target_properties(hk_camera_test PROPERTIES FOLDER "CMakeTargets")
# 3. 给 cmake 自动创建的工程重新命名, 默认名为 "CMakePredefinedTargets"
set_property(GLOBAL PROPERTY PREDEFINED_TARGETS_FOLDER "CMakeTargets")
```

## install

install用于指定在安装时运行的规则。它可以用来安装很多内容，可以包括目标二进制、动态库、静态库以及文件、目录、脚本等：

```
install(TARGETS <target>... [...])
install({FILES | PROGRAMS} <file>... [...])
install(DIRECTORY <dir>... [...])
install(SCRIPT <file> [...])
install(CODE <code> [...])
install(EXPORT <export-name> [...])
```

一般复制或文件夹,//将生成的文件夹下内容全部拷贝到，指定目标目录；

install(DIRECTORY ${PROJECT_BINARY_DIR}/bin DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
拷贝文件到指定目录：

install(FILES ${PROJECT_BINARY_DIR}/bin/Release/NTBone.dll DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
拷贝程序到指定目录：

```
#-- Installing: /home/spring/GitHub/Linux_Code_Test/
#Samples_CMake/messy_usage/install/build.sh
install(PROGRAMS build.sh DESTINATION ${CMAKE_CURRENT_SOURCE_DIR}/install)
```

指定运行时加载的路径

SET(CMAKE_BUILD_WITH_INSTALL_RPATH TRUE)

SET(CMAKE_INSTALL_RPATH "\${ORIGIN}/lib") #指定运行时动态库的加载路径,ORIGIN指运行文件所在目录；

为生成的target配置安装目录 `CMAKE_INSTALL_PREFIX`

```
SET(CMAKE_INSTALL_PREFIX <你要安装的路径>)
install(TARGETS MyLib
        EXPORT MyLibTargets
        LIBRARY DESTINATION lib  # 动态库安装路径
        ARCHIVE DESTINATION lib  # 静态库安装路径
        RUNTIME DESTINATION bin  # 可执行文件安装路径
        PUBLIC_HEADER DESTINATION include  # 头文件安装路径
        )
```

LIBRARY, ARCHIVE, RUNTIME, PUBLIC_HEADER是可选的，可以根据需要进行选择。 DESTINATION后面的路径可以自行制定，根目录默认为CMAKE_INSTALL_PREFIX,可以试用set方法进行指定，如果使用默认值的话，Unix系统的默认值为 /usr/local, Windows的默认值为 c:/Program Files/${PROJECT_NAME}。比如字linux系统下若LIBRARY的安装路径指定为lib,即为/usr/local/lib。所以要安装mymath mymathapp我们可以这样写。

## 拷贝

```
#设置变量
set(OPENCV_DLL_DIR ${CMAKE_CURRENT_SOURCE_DIR}/deps/OpenCV/bin)
# 设置输出目录
set(OUTPUT_PATH "${CMAKE_CURRENT_SOURCE_DIR}/../CMakeProjectTestDebug/")
set(EXECUTABLE_OUTPUT_PATH "${OUTPUT_PATH}/bin/")
set(LIBRARY_OUTPUT_PATH "${OUTPUT_PATH}/lib/")
# 拷贝文件到exe所在的目录
# 1 拷贝文件夹里的文件
file(COPY ${OPENCV_DLL_DIR}/ DESTINATION ${EXECUTABLE_OUTPUT_PATH})
# 2 拷贝bin文件
file(COPY ${OPENCV_DLL_DIR} DESTINATION ${EXECUTABLE_OUTPUT_PATH})
```

如：

```
file(COPY /opt/fs/lib/libfs.so DESTINATION lib libfs.so)
```

```
注意：copy 是 配置 cmake 时就会执行；可用于拷贝代码到一个目录，不适合拷贝生成文件
将所有符号链接和libfoo.so.1.2.3本身安装到lib中
```

也可以使用安装代替拷贝;

## FindPackage

# 示例

## 示例1

> ```cmake
> PROJECT( name )
>
> ADD_EXECUTABLE(main main.cpp context.cpp patten.cpp patten.hpp )
>
> target_link_libraries(
> DealWithMould
> ${VTK_LIBRARIES}
> )
>
> target_link_libraries(myProject hello)
> ```

# 参考资料

- [Mastering CMake — Mastering CMake](https://cmake.org/cmake/help/book/mastering-cmake/index.html)；
- 《CMake构建实战：项目开发卷》作者：许宏旭；
- 《Modern CMake for C++》
