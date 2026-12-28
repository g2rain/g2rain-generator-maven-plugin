# v1.0.9

## 变更

- 生成独立 AddDto、EditDto，区分新增必填与部分更新字段校验。
- 增加新增、修改操作模板及 Converter，完善 API、Controller、Service 生成契约。
- 补充 DTO、操作模板与校验规则的渲染测试。
- 修复 DTO 渲染测试对 Windows CRLF 换行的兼容性。

## 验证

- mvn clean package 通过：38 tests，0 failures，0 errors，0 skipped。
- 已生成插件 JAR、sources JAR、javadoc JAR。
- 未执行隔离数据库独立 generate、Crafter foundry 与生成项目构建，不据此声明 Crafter 1.0.9 与 Generator 1.0.9 已完成兼容验收。
- 本地发布提交和 v1.0.9 标签用于记录候选产物；未执行 Central 签名部署或远端发布。推送标签会触发仓库 release workflow，正式发布前需补齐上述集成验证。

## 升级

插件坐标：com.g2rain:g2rain-generator-maven-plugin:1.0.9。
先在临时目录生成并人工检查新增 DTO、Converter 与操作接口，再合入目标工程。默认保留已有文件，不对既有项目直接启用覆盖。
