    _fields.push_back({
        "{{FIELD_NAME}}",
        [](void* obj, const std::string& txt) {
            {{FIELD_REF}} = static_cast<std::int64_t>(std::stoll(txt));
        },
        [](void* obj, std::string& out) -> bool {
            out = std::to_string({{FIELD_REF}});
            return true;
        },
        [](void* obj, void* vptr) {
            {{FIELD_REF}} = *static_cast<std::int64_t*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &{{FIELD_REF}};
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
