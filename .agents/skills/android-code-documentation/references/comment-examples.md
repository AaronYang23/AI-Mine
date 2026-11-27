# 注释正反例

## 不推荐：复述代码

```kotlin
// 将 loading 设置为 true
uiState.value = uiState.value.copy(isLoading = true)
```

## 推荐：说明原因

```kotlin
// 请求期间禁用重复提交，避免同一订单被重复创建。
uiState.value = uiState.value.copy(isSubmitting = true)
```

## 不推荐：空泛 TODO

```kotlin
// TODO: 后续优化
```

## 推荐：描述目标

```kotlin
// TODO: 接入分页加载；当列表滚动到最后一页时再请求下一页，避免一次性加载全部记录。
```

## 不推荐：重复方法名

```kotlin
/** 刷新用户信息。 */
fun refreshUserInfo()
```

如果方法行为简单且名称清晰，可以不写注释。

## 推荐：补充调用契约

```kotlin
/**
 * 刷新用户信息。
 *
 * 调用期间允许保留旧数据；失败时通过 [uiState] 暴露错误状态，
 * 不会主动清空上一次成功加载的用户信息。
 */
suspend fun refreshUserInfo()
```
