# Stripe Card — WHMCS 8.13 官方 Stripe 账单优先支付方案

> 本目录存放 WLX 对 **WHMCS 8.13 官方 Stripe 网关**的兼容方案及自定义 Hooks。**不包含、也不修改 WHMCS 官方 Stripe 网关本体**（官方模块应由 WHMCS 正式安装包提供）。
>
> **状态：测试候选方案**。PHP 语法已核对，尚未在生产或完整 WHMCS/Stripe 测试环境完成端到端验证。正式上线前先使用 Stripe 测试环境及独立测试站点。

## 解决的问题

1. **购物车直接填写银行卡结账时手续费缺失**：原先的手续费 Hook 在创建账单、更改网关或打开账单页时执行，但购物车内即时卡支付可能已先初始化支付，造成金额不同步。
2. **账单页收手续费正常**：保持官方 `stripe` 网关，改用“购物车只生成账单 → 添加手续费 → 改回 Stripe → 用户到账单页输入卡资料付款”的流程。
3. **账单页面出现多余的 WLX Card Payment (Invoice First)**：v1.1 `ClientAreaPageViewInvoice` Hook 隐藏占位网关（Six 的 `gatewaydropdown` 与 Twenty-One 的 `availableGateways`），**只过滤页面显示，不停用占位网关**。

## 文件结构

```text
Stripe Card/
├── README.md                                      # 本说明
├── docs/安装与排障.md                              # 完整安装、验证和回滚步骤
├── includes/hooks/wlx_stripe_fee.php             # 现有 Stripe 手续费 Hook 的归档副本
├── includes/hooks/wlx_stripe_invoice_first.php   # 账单优先支付 Hook，v1.1
└── modules/gateways/wlxstripeinvoice.php          # 只用于购物车、不处理资金的占位网关
```

## 核心流程

```text
购物车选择 Credit / Debit Card (Pay on Invoice)
  → 提交订单，生成发票（占位网关 wlxstripeinvoice）
  → AfterShoppingCartCheckout 调用 wlx_stripe_fee_handle($invoiceId, 'stripe')
  → 确认手续费账单项存在
  → 切换发票/订单/服务付款方式到官方 stripe
  → 自动跳转 viewinvoice.php?id=…
  → 客户在账单页通过官方 Stripe 付款
```

原费率配置（来自此次归档的用户 Hook，仅适用于其设置的 USD 币种）：**固定 USD 0.50 + 3.90%**，默认最低/最高均不启用（配置为 `0.00`），手续费名称为 `Payment Processing Fee (Credit Card)`。实际执行前请确认法律、卡组织及 Stripe 合同是否允许加收手续费。

## 安装简述

1. **备份数据库和原有文件。** 将 `modules/gateways/wlxstripeinvoice.php` 复制到 WHMCS 的 `modules/gateways/`，将 `includes/hooks/wlx_stripe_invoice_first.php` 复制到 `includes/hooks/`。
2. 原生产环境**已经存在手续费 Hook**的，不要再安装第二份同类 Hook，否则可能重复扣费；仓库的 `wlx_stripe_fee.php` 是当次原始代码备份，新部署时才考虑按需安装。
3. 在 WHMCS 后台启用 `WLX Card Payment (Invoice First)`，勾选“在订单表单中显示”，建议展示名为 `Credit / Debit Card (Pay on Invoice)`；同时保持官方 Stripe 网关启用。
4. 将 **设置 → 系统设置 → 常规设置 → 订购 → 下单后自动跳转** 设为 **自动跳转至账单**，不是自动跳转至支付网关。
5. 清除模板缓存；在测试环境完成一次下单、核实手续费、Stripe 测试付款及后续续费付款方式。

详细的前置条件、其他网关、模板兼容、日志、故障处理与回滚见 [安装与排障](docs/安装与排障.md)。

## 重要限制与故障处理

- 前端隐藏官方 Stripe 结账入口基于标准购物车 DOM (`#frmCheckout`、`input[name="paymentmethod"]`)，自定义主题须做回归测试。
- 占位网关 `wlxstripeinvoice` **不会收款**；当转换失败时保持该网关并记录活动日志 `[WLX Invoice First]`，切勿直接强制改成 Stripe 而不核对账单费用。
- 单独的手续费 Hook 通过 `[WLX Stripe Fee]` 记录同步异常，且只对配置币种（当前 `USD`）计算。
- `AfterShoppingCartCheckout` 可能晚于订单邮件生成，**邮件金额存在旧值风险**，需要实测邮件和财务对账。
- 使用余额抵扣、保存卡自动支付、定期账单、域名与附加服务须单独测试；若完全使用余额付款，不应对未走卡渠道的部分假定收取 Stripe 手续费。
- v1.1 只隐藏账单页面下拉框中的占位网关，其他页面/接口不一定隐藏。不要在后台禁用占位网关的结账显示选项，否则购物车流程会失效。
- 不要向 GitHub 上传 Stripe Secret API Key、Webhook Secret、真实银行卡资料、`.env`、客户隐私或凭据截图。若凭据已暴露，应在 Stripe 后台轮换。

## 更新记录

- **2026-10-19 / v1.0**：引入购物车占位网关及 `AfterShoppingCartCheckout` 转换，让官方 Stripe 只在账单页收款。
- **2026-10-19 / v1.1**：过滤账单付款方式下拉框里的 `WLX Card Payment (Invoice First)`，兼容 Six / Twenty-One 两种模板数据结构。

**备注：** 代码基于本次会话中实际提供的原始手续费 Hook 与先前制作的 v1.1 文件归档，未反编译或复制官方 Stripe 支付模块。
