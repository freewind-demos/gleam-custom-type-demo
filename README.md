# Gleam 自定义类型

## 简介

本 Demo 展示 Gleam 语言中自定义类型的定义和使用方法。

Gleam 的自定义类型（Custom Types）是一种强大的类型定义功能，相当于其他语言中的枚举（Enum）或结构体（Struct）。

## 基本原理

自定义类型允许你定义自己的类型，包含多个变体（Variants），每个变体可以有自己的字段。

## 启动和使用

### 运行环境

- Gleam 1.0+

### 运行

```bash
gleam run
```

## 教程

### 定义自定义类型

使用 `type` 关键字定义自定义类型：

```gleam
pub type User {
  Admin(name: String, permissions: List(String))
  Guest(name: String)
  Anonymous
}
```

这个类型有三个变体：
- `Admin` - 管理员，有名字和权限列表
- `Guest` - 访客，只有名字
- `Anonymous` - 匿名用户，无信息

### 创建类型实例

```gleam
let admin = Admin(name: "Alice", permissions: ["read", "write"])
let guest = Guest(name: "Bob")
let anon = Anonymous
```

### 模式匹配处理

结合 `case` 表达式处理不同变体：

```gleam
fn describe_user(user: User) -> String {
  case user {
    Admin(name:, permissions:) ->
      "管理员: " <> name
    Guest(name:) -> "访客: " <> name
    Anonymous -> "匿名用户"
  }
}
```

## 关键代码详解

```gleam
import gleam/io
import gleam/string

// 定义自定义类型
pub type User {
  Admin(name: String, permissions: List(String))
  Guest(name: String)
  Anonymous
}

pub fn main() -> Nil {
  // 创建不同类型的值
  let admin = Admin(name: "Alice", permissions: ["read", "write"])
  let guest = Guest(name: "Bob")
  let anon = Anonymous

  // 使用自定义类型
  io.println(describe_user(admin))
  io.println(describe_user(guest))
  io.println(describe_user(anon))
}

fn describe_user(user: User) -> String {
  case user {
    Admin(name:, permissions:) ->
      "管理员: " <> name <> ", 权限: " <> string.join(permissions, ", ")
    Guest(name:) -> "访客: " <> name
    Anonymous -> "匿名用户"
  }
}
```

## 总结

- 使用 `type` 关键字定义自定义类型
- 变体可以包含字段（类似其他语言的结构体）
- 使用模式匹配处理不同变体
- 自定义类型是 Gleam 编程的核心特性
