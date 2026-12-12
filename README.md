# k-fs-path

K 语言的跨平台路径库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

POSIX 词法路径规范化、拼接和相对路径计算，不访问文件系统。

## 使用

```k
import fs_path from "kense-labs/k-fs-path@main";
```

[实际接口](fs_path.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0..9 个普通层级后追加 0..9 个父目录，检验绝对路径不能越根及幂等性。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
