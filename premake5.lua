workspace "Hazel"
	platforms { "x64" }
	startproject "Sandbox"

	configurations
	{
		"Debug",
		"Release"
	}

	multiprocessorcompile "on"

outputdir = "%{cfg.buildcfg}-%{cfg.platform}"

IncludeDir = {}
IncludeDir["spdlog"] = "Hazel/vendor/spdlog/include"

project "Hazel"
	location "Hazel"
	kind "SharedLib"
	language "C++"
	cppdialect "C++20"

	targetdir ("bin/" .. outputdir .. "/%{prj.name}")
	objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

	files
	{
		"Hazel/src/**.h",
		"Hazel/src/**.cpp"
	}

	includedirs
	{
		"Hazel/src/Hazel",
		IncludeDir["spdlog"]
	}

	defines
	{
		"HZ_PLATFORM_WINDOWS",
		"HZ_BUILD_DLL"
	}

	buildoptions { "/utf-8" }

	characterset "Unicode"
	systemversion "latest"

	filter "configurations:Debug"
		symbols "on"
		runtime "Debug"

	filter "configurations:Release"
		optimize "on"
		runtime "Release"

project "Sandbox"
	location "Sandbox"
	kind "ConsoleApp"
	language "C++"
	cppdialect "C++20"

	targetdir ("bin/" .. outputdir .. "/%{prj.name}")
	objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

	files
	{
		"Sandbox/*.h",
		"Sandbox/*.cpp"
	}

	includedirs
	{
		"Hazel/src/Hazel",
		IncludeDir["spdlog"]
	}

	links
	{
		"Hazel"
	}

	defines
	{
		"HZ_PLATFORM_WINDOWS"
	}

	buildoptions { "/utf-8" }

	characterset "Unicode"
	systemversion "latest"

	filter "configurations:Debug"
		symbols "on"
		runtime "Debug"

	filter "configurations:Release"
		optimize "on"
		runtime "Release"
filter {}

postbuildcommands
{
	'{COPYFILE} "%{wks.location}/bin/' .. outputdir .. '/Hazel/Hazel.dll" "%{cfg.targetdir}"'
}
