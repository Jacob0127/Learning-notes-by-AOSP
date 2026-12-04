# 遇到的问题

目标应用进程没有出现在Profiler里，这是因为Android14及以上默认不再向Profiler暴露普通应用进程。

从 Android 14 开始，Google 改变了调试构建（userdebug）的默认行为，使其更接近普通用户设备的安全策略。**只有明确声明为“可调试”（debuggable）或“可分析”（profileable）的应用进程，才会出现在 Profiler 的列表中**。

# 解决方法

## 方案一：你的APP有源码

1. 使用Debug变体
2. 检查Manifest：如果 Debug 变体下仍然看不到，检查 `AndroidManifest.xml` 的 `<application>` 标签下，是否被意外设置了 `android:debuggable="false"`。正常情况下不需要手动加这个属性。
3. 对于 Release 变体：如果你需要分析 Release 版性能，必须在 `<application>` 内添加 `<profileable android:shell="true"/>`。添加后重新构建安装，进程就会出现。

## 方案二：没有源码

执行以下命令：

```shell
adb shell setprop persist.debug.dalvik.vm.jdwp.enabled 1
adb reboot
```

这个属性会强制系统允许调试器/分析器附加到应用进程，从而让 Profiler 重新看到它们。