# Android 系统签名 (JKS/Keystore) 生成与转换指南

## 📌 背景

在 Android 开发中，如果想让应用安装到 `/system/app` 或 `/system/priv-app/` 目录下，或者让应用获得系统级权限（例如声明了 `android:sharedUserId="android.uid.system"`），常规的 Debug 或普通 Release 签名是无效的。

这类应用必须使用**系统签名文件**（Platform 签名）进行签名，否则系统会拒绝安装。由于绝大多数商用设备无法获取 Root 权限直接 Push 系统应用，因此配置系统签名是三方开发实现系统级功能的必经之路。

系统签名的核心在于两个原始文件：

- `platform.pk8`：私钥文件（用于签名）。
- `platform.x509.pem`：公钥证书文件（用于验证）。

为了方便 Android Studio 或 Gradle 使用，我们需要将这两个原始文件转换为 Java 标准的密钥库格式：**`.jks`** 或 **`.keystore`**。

------

## 🛠️ 一、 生成 JKS / Keystore 文件

### 1. 寻找原始签名文件

通常，这两个文件位于 AOSP 源码的以下目录中：

- `build/target/product/security/`
- *注意：如果是展讯 (Unisoc)、MTK 等厂商定制项目，可能会在 `device/` 或 `vendor/` 目录下覆盖默认密钥，请以项目实际使用的为准。*

### 2. 使用工具转换

我们需要使用 `keytool-importkeypair` 脚本来完成转换。

> 下载地址：[AtomGit - keytool-importkeypair](https://gitcode.com/gh_mirrors/ke/keytool-importkeypair)

将 `platform.pk8` 和 `platform.x509.pem` 放到该脚本所在目录，执行以下命令：

**生成 JKS 文件：**

```
./keytool-importkeypair -k my_system.jks -p 123456 -pk8 platform.pk8 -cert platform.x509.pem -alias platform
```



**生成 Keystore 文件：**

```
./keytool-importkeypair -k my_system.keystore -p 123456 -pk8 platform.pk8 -cert platform.x509.pem -alias platform
```



**参数说明：**

- `-k`: 生成的目标文件名（`.jks` 或 `.keystore`）。
- `-p`: 设置的密码（如 `123456`）。
- `-pk8`: 指定私钥文件。
- `-cert`: 指定公钥证书。
- `-alias`: 给密钥起的别名（通常用 `platform` 或 `key0`）。

------

## 🔄 二、 JKS 与 Keystore 的互相转换

`.jks` 和 `.keystore` 本质上是不同的密钥库格式（JKS 对应 Java KeyStore，Keystore 通常指 PKCS12 格式）。如果需要互相转换，请使用 Java 原生的 `keytool` 命令，**无需借助第三方脚本**。

### 1. JKS 转 Keystore (PKCS12)

```
keytool -importkeystore \
  -srckeystore my_system.jks -srcstoretype JKS \
  -destkeystore my_system.keystore -deststoretype PKCS12
```



*(执行时会提示输入源 JKS 的密码和目标 Keystore 的新密码)*

### 2. Keystore 转 JKS

```
keytool -importkeystore \
  -srckeystore my_system.keystore -srcstoretype PKCS12 \
  -destkeystore my_system.jks -deststoretype JKS
```



------

## 🔍 三、 验证签名文件

转换完成后，建议验证生成的密钥库是否包含了正确的系统签名。使用以下命令查看密钥库详情：

```
keytool -list -v -keystore my_system.jks
```



**验证要点：**
在输出信息中找到 `Certificate fingerprints`（证书指纹）部分，查看其 `SHA256` 或 `SHA1` 值。可与原始 `platform.x509.pem` 提取的指纹进行比对，确认无误即可。

------

## 💻 四、 在 Android Studio 中配置

拿到 `.jks` 文件后，在 App 模块的 `build.gradle` 中配置系统签名：

```
android {
    signingConfigs {
        systemSign {
            storeFile file("你的路径/my_system.jks")
            storePassword "123456"
            keyAlias "platform"
            keyPassword "123456"
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.systemSign
            // ... 其他配置
        }
    }
}
```