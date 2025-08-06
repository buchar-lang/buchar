// ast_kernel.cpp
#include "ast_kernel.hpp"
#include <algorithm>
#include <cstdlib>

bool BaseASTNode::setFieldStr(const std::string& key, const std::string& text) {
    for (auto& f : getFieldDescriptors()) {
        if (f.name == key) {
            f.setterStr((void*)this, text);
            return true;
        }
    }
    return false;
}

bool BaseASTNode::getFieldStr(const std::string& key, std::string& out) const {
    for (auto& f : getFieldDescriptors()) {
        if (f.name == key) {
            return f.getterStr((void*)const_cast<BaseASTNode*>(this), out);
        }
    }
    return false;
}