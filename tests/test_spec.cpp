#include "isaec/api/binding.hpp"
#include "isaec/api/generated/isaac_api_spec.hpp"
#include "isaec/api/lua_value.hpp"
#include "isaec/api/registry.hpp"

#include "test_harness.hpp"

#include <cstddef>
#include <set>
#include <string>

#if ISAEC_HAS_LUA
extern "C" {
#include <lauxlib.h>
#include <lua.h>
#include <lualib.h>
}
#endif

namespace {

using isaec::api::ApiSpec;
using isaec::api::Binding;

// The surface is generated from the code-derived class table, so these counts
// are the generated surface, not a hand-maintained number: tools/gen-api-spec.py
// rewrites bindings/isaac-api-spec.json and the generated header together.
constexpr std::size_t kExpectedClasses = 67;        // 64 classes + 3 namespaces
constexpr std::size_t kExpectedMethods = 1003;      // 938 class + 65 namespace
constexpr std::size_t kExpectedProperties = 461;    // 434 class + 27 namespace
constexpr std::size_t kExpectedMetamethods = 76;    // every class's metamethod list

}  // namespace

ISAEC_TEST(spec_recovers_the_expected_surface) {
    const auto classes = isaec::api::generated::isaac_api_spec();
    CHECK(classes.size() == kExpectedClasses);

    std::size_t methods = 0;
    std::size_t properties = 0;
    std::size_t metamethods = 0;
    for (const auto& cls : classes) {
        methods += cls.methods.size();
        properties += cls.properties.size();
        metamethods += cls.metamethods.size();
    }
    CHECK(methods == kExpectedMethods);
    CHECK(properties == kExpectedProperties);
    CHECK(metamethods == kExpectedMetamethods);
}

ISAEC_TEST(spec_applies_to_the_binding_core) {
    Binding binding;
    ApiSpec spec;
    spec.source = "isaac-ng.exe registration code";
    spec.classes = isaec::api::generated::isaac_api_spec();

    isaec::api::reset_trampoline_table();
    const std::size_t registered = isaec::api::apply(spec, binding);

    // Methods, properties and metamethods are all registered, each behind the
    // not-implemented trampoline; the table records one entry per registration.
    CHECK(registered == kExpectedMethods + kExpectedProperties + kExpectedMetamethods);
    CHECK(binding.class_count() == kExpectedClasses);
    CHECK(binding.has_class("Entity"));
    CHECK(binding.has_class("EntityPlayer"));
    CHECK(binding.has_class("Vector"));
}

ISAEC_TEST(spec_preserves_recovered_inheritance) {
    Binding binding;
    ApiSpec spec;
    spec.source = "isaac-ng.exe registration code";
    spec.classes = isaec::api::generated::isaac_api_spec();
    isaec::api::apply(spec, binding);

    CHECK(binding.parent_of("EntityPlayer") == std::string("Entity"));
    CHECK(binding.parent_of("Entity") == std::string());

    // EntityPlayer carries 249 of its own methods and inherits Entity's 63.
    const auto inherited = binding.effective_methods("EntityPlayer");
    CHECK(inherited.size() == 312);
    CHECK(inherited.front() < inherited.back());
}

ISAEC_TEST(spec_carries_the_measured_shape_census) {
    const auto classes = isaec::api::generated::isaac_api_spec();
    const isaec::api::ClassSpec* vector = nullptr;
    for (const auto& cls : classes) {
        if (cls.name == "Vector") {
            vector = &cls;
            break;
        }
    }
    CHECK(vector != nullptr);
    if (vector == nullptr) return;

    // The shape census (tools/probe_body_arity.py) measures how many Lua stack
    // slots a closure body touches. argc is an upper bound on the arguments
    // the member can see, not a verified argument count, but the numbers below
    // were read out of the binary by hand and are the census's own values.
    auto argc_of = [&vector](const char* name) -> int {
        for (const auto& m : vector->methods) {
            if (m.name == name) return m.argc;
        }
        return -1;
    };
    auto returns_of = [&vector](const char* name) -> int {
        for (const auto& m : vector->methods) {
            if (m.name == name) return m.returns;
        }
        return -1;
    };

    // Cross, Distance and Dot take the other vector: one visible argument.
    CHECK(argc_of("Cross") == 1);
    CHECK(returns_of("Cross") == 1);
    // Lerp reads three numbers (the factor and the two bounds).
    CHECK(argc_of("Lerp") == 3);
    // Normalize mutates the receiver and returns nothing; Length reads no
    // argument and returns a number.
    CHECK(argc_of("Normalize") == 0);
    CHECK(returns_of("Normalize") == 0);
    CHECK(argc_of("Length") == 0);
    CHECK(returns_of("Length") == 1);
    // Resized allocates a new vector and returns it.
    CHECK(argc_of("Resized") == 1);
    CHECK(returns_of("Resized") == 1);

    // The trampoline table carries the measured shape of each method.
    Binding binding;
    ApiSpec spec;
    spec.source = "isaac-ng.exe registration code";
    spec.classes = classes;
    isaec::api::reset_trampoline_table();
    isaec::api::apply(spec, binding);
    bool found = false;
    for (const auto& info : isaec::api::trampoline_table()) {
        if (info.class_name == "Vector" && info.method_name == "Lerp") {
            found = true;
            CHECK(info.argc == 3);
            CHECK(info.returns == 1);
        }
    }
    CHECK(found);
}

ISAEC_TEST(spec_registers_every_method_and_property_as_resolvable) {
    Binding binding;
    ApiSpec spec;
    spec.source = "isaac-ng.exe registration code";
    spec.classes = isaec::api::generated::isaac_api_spec();
    isaec::api::apply(spec, binding);

    std::set<std::string> seen;
    for (const auto& cls : spec.classes) {
        for (const auto& method : cls.methods) {
            const std::string full = cls.name + ":" + method.name;
            CHECK(seen.insert(full).second);
        }
        for (const auto& prop : cls.properties) {
            const std::string full = cls.name + ":" + prop.name;
            CHECK(seen.insert(full).second);
        }
    }
    CHECK(seen.size() == kExpectedMethods + kExpectedProperties);

    // A property resolves through resolve_property, never through resolve():
    // Vector.X has a getter and a setter, Vector.Length is a method.
    CHECK(binding.resolve("Vector", "Length") != nullptr);
    CHECK(binding.resolve_property("Vector", "X").getter != nullptr);
    CHECK(binding.resolve_property("Vector", "X").kind()
          == isaec::api::PropertyKind::ReadWrite);
    CHECK(binding.resolve("Vector", "X") == nullptr);
    CHECK(binding.resolve_property("Vector", "Length").getter == nullptr);

    // Vector carries seven metamethods in the spec; they resolve under their
    // own key and are not visible as ordinary methods.
    CHECK(binding.resolve_metamethod("Vector", "__add") != nullptr);
    CHECK(binding.resolve_metamethod("Vector", "__gc") != nullptr);
    CHECK(binding.resolve_metamethod("Vector", "__tostring") != nullptr);
    CHECK(binding.resolve_metamethod("Vector", "Length") == nullptr);
    CHECK(binding.resolve("Vector", "__add") == nullptr);

    isaec::api::reset_trampoline_table();
    isaec::api::apply(spec, binding);
    const auto& trampolines = isaec::api::trampoline_table();
    CHECK(trampolines.size()
          == kExpectedMethods + kExpectedProperties + kExpectedMetamethods);
    // Trampolines are recorded methods-first, then properties, so the first
    // entry is the first class that has a method: BitSet128.Get.
    CHECK(trampolines.front().class_name == "BitSet128");
    CHECK(trampolines.front().method_name == "Get");
    // The metamethod entries are recorded last.
    CHECK(trampolines.back().class_name == "intValues");
    CHECK(trampolines.back().method_name == "__len");
}

#if ISAEC_HAS_LUA
ISAEC_TEST(spec_installs_a_raising_metamethod_on_the_class_table) {
    lua_State* L = luaL_newstate();
    REQUIRE(L != nullptr);
    luaL_openlibs(L);

    Binding binding;
    binding.attach(L);

    ApiSpec spec;
    spec.source = "test";
    spec.classes.push_back(isaec::api::ClassSpec{
        "Foo", "", {}, {},
        {isaec::api::MetamethodSpec{"__len", 0, 1}},
    });

    isaec::api::reset_trampoline_table();
    CHECK(isaec::api::apply(spec, binding) == 1);

    // The class table is the instance metatable, so __len is dispatched by Lua
    // itself and the stub still fails loudly with the class and key named.
    lua_getfield(L, LUA_REGISTRYINDEX, "Foo");
    REQUIRE(lua_istable(L, -1));
    lua_createtable(L, 0, 0);
    lua_insert(L, -2);
    lua_setmetatable(L, -2);
    lua_setglobal(L, "foo");

    CHECK(luaL_dostring(L, "return pcall(function() return #foo end)") == LUA_OK);
    CHECK(lua_toboolean(L, -2) == 0);
    const std::string error = lua_tostring(L, -1) != nullptr ? lua_tostring(L, -1) : "";
    CHECK(error.find("Foo:__len is not implemented") != std::string::npos);
    lua_pop(L, 1);
    lua_close(L);
}
#endif

#if ISAEC_HAS_LUA
ISAEC_TEST(spec_raising_closures_name_their_own_member) {
    lua_State* L = luaL_newstate();
    REQUIRE(L != nullptr);
    luaL_openlibs(L);

    Binding binding;
    binding.attach(L);

    // Two classes, so the second registration is distinguishable from the
    // first: every raising closure must report the member it was installed
    // for, not whatever was registered last.
    ApiSpec spec;
    spec.source = "test";
    spec.classes.push_back(isaec::api::ClassSpec{
        "First", "", {isaec::api::MethodSpec{"OnlyMethod", 0, 0, false}}, {},
        {isaec::api::MetamethodSpec{"__len", 0, 1}},
    });
    spec.classes.push_back(isaec::api::ClassSpec{
        "Second", "", {isaec::api::MethodSpec{"OtherMethod", 0, 0, false}},
        // Registered but not probed: a plain table instance resolves a missing
        // key through __index and never reaches the __propget dispatcher, which
        // only the value-class path uses. Its presence still makes the property
        // the last member installed, so the regression below is sharper.
        {isaec::api::PropertySpec{"OnlyProp", "get_OnlyProp", ""}},
        {isaec::api::MetamethodSpec{"__len", 0, 1}},
    });

    isaec::api::reset_trampoline_table();
    isaec::api::apply(spec, binding);

    lua_getfield(L, LUA_REGISTRYINDEX, "First");
    REQUIRE(lua_istable(L, -1));
    lua_createtable(L, 0, 0);
    lua_insert(L, -2);
    lua_setmetatable(L, -2);
    lua_setglobal(L, "first");

    struct Probe {
        const char* script;
        const char* expected;
    };
    const Probe probes[] = {
        {"return pcall(function() return first:OnlyMethod() end)",
         "First:OnlyMethod is not implemented"},
        {"return pcall(function() return #first end)",
         "First:__len is not implemented"},
    };
    for (const auto& probe : probes) {
        REQUIRE(luaL_dostring(L, probe.script) == LUA_OK);
        CHECK(lua_toboolean(L, -2) == 0);
        const std::string error =
            lua_tostring(L, -1) != nullptr ? lua_tostring(L, -1) : "";
        CHECK(error.find(probe.expected) != std::string::npos);
        lua_pop(L, 2);
    }
    lua_close(L);
}
#endif

#if ISAEC_HAS_LUA
ISAEC_TEST(spec_metamethods_reach_value_class_instances) {
    lua_State* L = luaL_newstate();
    REQUIRE(L != nullptr);
    luaL_openlibs(L);

    Binding binding;
    binding.attach(L);

    ApiSpec spec;
    spec.source = "test";
    spec.classes.push_back(isaec::api::ClassSpec{
        "Vector", "", {}, {}, {isaec::api::MetamethodSpec{"__len", 0, 1}},
    });

    isaec::api::reset_trampoline_table();
    REQUIRE(isaec::api::apply(spec, binding) == 1);

    // A value class creates a second metatable, the one Lua dispatches
    // operators from. #v has to reach the raising stub through it.
    isaec::api::ValueClass::install(L, "Vector");
    isaec::api::ValueClass::push(L, "Vector", 8);
    lua_setglobal(L, "v");

    CHECK(luaL_dostring(L, "return pcall(function() return #v end)") == LUA_OK);
    CHECK(lua_toboolean(L, -2) == 0);
    const std::string error = lua_tostring(L, -1) != nullptr ? lua_tostring(L, -1) : "";
    CHECK(error.find("Vector:__len is not implemented") != std::string::npos);
    lua_pop(L, 2);
    lua_close(L);
}

ISAEC_TEST(spec_gc_stub_does_not_raise_from_the_collector) {
    lua_State* L = luaL_newstate();
    REQUIRE(L != nullptr);
    luaL_openlibs(L);

    Binding binding;
    binding.attach(L);

    ApiSpec spec;
    spec.source = "test";
    spec.classes.push_back(isaec::api::ClassSpec{
        "Bar", "", {}, {}, {isaec::api::MetamethodSpec{"__gc", 0, 0}},
    });

    isaec::api::reset_trampoline_table();
    REQUIRE(isaec::api::apply(spec, binding) == 1);

    // apply() must leave __gc as the harmless trampoline: the collector calls
    // whatever the class table holds, so a raising closure here would throw
    // from inside a collection. Calling it directly proves which one it is.
    lua_getfield(L, LUA_REGISTRYINDEX, "Bar");
    lua_getfield(L, -1, "__gc");
    lua_remove(L, -2);
    CHECK(lua_pcall(L, 0, 0, 0) == LUA_OK);
    lua_pop(L, 1);

    isaec::api::ValueClass::install(L, "Bar");
    isaec::api::ValueClass::push(L, "Bar", 8);
    lua_setglobal(L, "b");
    lua_pushnil(L);
    lua_setglobal(L, "b");  // drop the last reference so the finalizer runs

    CHECK(luaL_dostring(L, "return pcall(function() collectgarbage('collect') end)")
          == LUA_OK);
    CHECK(lua_toboolean(L, -1) == 1);
    lua_pop(L, 1);
    lua_close(L);
}
#endif
