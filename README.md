# 宠运 · PetRelay

高端宠物托运服务预约平台微信原生小程序。视觉方向采用暖白留白、墨色信息层级与克制香槟金，所有展示数据来自 `utils/mock.js` 并经 `utils/request.js` 统一获取。

## 导入开发者工具
1. 克隆或下载仓库。
2. 微信开发者工具选择“导入项目”，目录选择仓库根目录。
3. 使用个人测试号，或在 `project.config.json` 配置自己的 AppID。
4. 本地 mock 支持预览页面与流程；支付、手机号授权、上传及实时轨迹属于接入占位，正式发布前接入服务端并按微信平台要求配置。

## 生成 ZIP
macOS/Linux: `sh scripts/package.sh`
Windows PowerShell: `./scripts/package.ps1`
