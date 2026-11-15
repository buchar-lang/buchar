    _fields.push_back({
        "{{FIELD_NAME}}",
        [](void* obj, const std::string& txt) {
            {{FIELD_REF}} = std::strtod(txt.c_str(), nullptr);
        },
        [](void* obj, std::string& out) -> bool {
            char _buf[32];
            auto [_p, _ec] = std::to_chars(_buf, _buf + sizeof(_buf), static_cast<double>({{FIELD_REF}}));
            *_p = '\0';
            out = _buf;
            return true;
        },
        [](void* obj, void* vptr) {
            {{FIELD_REF}} = *static_cast<double*>(vptr);
        },
        [](void* obj, void*& vptr) -> bool {
            vptr = &{{FIELD_REF}};
            return true;
        }
    });
    _fields.back().role = ::bucle::ast::FieldRole::Scalar;
