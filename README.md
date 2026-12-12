# k-error-errno

K 语言的系统错误映射库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

POSIX 常见 errno 的语义分类和平台原始码保留，区分 Darwin 和 Linux 的 EAGAIN。

## 使用

```k
import error_errno from "kense-labs/k-error-errno@main";
```

[实际接口](error_errno.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为两个平台的 0..39，核对 EAGAIN 和未映射分支。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
