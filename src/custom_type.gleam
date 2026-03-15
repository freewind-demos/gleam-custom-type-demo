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

  io.println("=== Demo 完成 ===")
}

fn describe_user(user: User) -> String {
  case user {
    Admin(name:, permissions:) ->
      "管理员: " <> name <> ", 权限: " <> string.join(permissions, ", ")
    Guest(name:) -> "访客: " <> name
    Anonymous -> "匿名用户"
  }
}
