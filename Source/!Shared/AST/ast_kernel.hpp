// ast_kernel.hpp
#ifndef AST_KERNEL_HPP
#define AST_KERNEL_HPP

#include <string>
#include <vector>
#include <functional>
#include <type_traits>
#include <utility>

// -----------------------------------------------------------------------------
// 1) FieldDescriptor: supports both string-based and typed set/get
// -----------------------------------------------------------------------------
struct FieldDescriptor {
    std::string                                         name;
    std::function<void(void*, const std::string&)>      setterStr;
    std::function<bool(void*, std::string&)>            getterStr;
    std::function<void(void*, void*)>                   setterAny;
    std::function<bool(void*, void*&)>                  getterAny;
};

// -----------------------------------------------------------------------------
// 2) BaseASTNode base class
// -----------------------------------------------------------------------------
class BaseASTNode {
public:
    virtual ~BaseASTNode() = default;

    // This pure virtual method in ExprAST forces subclasses to supply their own
    // descriptor lists. By deriving from ReflectableAST<Derived>, we automatically
    // fulfill this contract through CRTP. Without CRTP, ExprAST wouldn't know how
    // to construct each derived class's field list on its own.
    virtual const std::vector<FieldDescriptor>& getFieldDescriptors() const = 0;

    // string-based (existing)
    bool setFieldStr(const std::string& key, const std::string& text);
    bool getFieldStr(const std::string& key, std::string& out) const;

    // typed set/get
    template<typename T>
    bool setField(const std::string& key, const T& value) {
        for (auto& f : getFieldDescriptors()) {
            if (f.name == key) {
                if constexpr(std::is_same_v<T, std::string>) {
                    return setFieldStr(key, value);
                } else if constexpr(std::is_arithmetic_v<T>) {
                    return setFieldStr(key, std::to_string(value));
                } else {
                    f.setterAny((void*)this, (void*)std::addressof(value));
                    return true;
                }
            }
        }
        return false;
    }

    template<typename T>
    bool getField(const std::string& key, T& out) const {
        for (auto& f : getFieldDescriptors()) {
            if (f.name != key) continue;

            if constexpr(std::is_same_v<T, std::string>) {
                return getFieldStr(key, out);
            }
            else if constexpr(std::is_arithmetic_v<T>) {
                std::string tmp;
                if (!getFieldStr(key, tmp)) return false;
                if constexpr(std::is_integral_v<T>)
                    out = static_cast<T>(std::stoll(tmp));
                else
                    out = static_cast<T>(std::stold(tmp));
                return true;
            }
            else {
                // pointer‐or‐object case
                void* rawPtr = nullptr;
                if (!f.getterAny(const_cast<BaseASTNode*>(this), rawPtr))
                    return false;

                if constexpr (std::is_pointer_v<T>) {
                    // rawPtr is already a T (e.g. BaseASTNode*)
                    out = static_cast<T>(rawPtr);
                }
                else {
                    // non‐pointer user type
                    out = *static_cast<T*>(rawPtr);
                }
                return true;
            }
        }
        return false;
    }
};

// -----------------------------------------------------------------------------
// 3) ReflectableASTNode CRTP helper
// -----------------------------------------------------------------------------
template<typename Derived>
class ReflectableASTNode : public BaseASTNode {
public:
    const std::vector<FieldDescriptor>& getFieldDescriptors() const override {
        return Derived::fieldList();
    }
    static const std::vector<FieldDescriptor>& fieldList() {
        static std::vector<FieldDescriptor> _fields;
        if (_fields.empty()) Derived::initFieldDescriptors(_fields);
        return _fields;
    }
};

#endif //AST_KERNEL_HPP