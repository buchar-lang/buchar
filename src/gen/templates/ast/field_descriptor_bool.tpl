    _fields.push_back({
        "{{FIELD_NAME}}",
        [](void* obj, const std::string& txt) {
            {{FIELD_REF}} = (txt == "true");
        },
        [](void* obj, std::string& out) -> bool {
            out = {{FIELD_REF}} ? "true" : "false";
            return true;
        },
        [](void* obj, void* vptr) {
            {{FIELD_REF}} = *static_cast<bool*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &{{FIELD_REF}};
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
