# 学习flutter过程，接下来为ai提供的一些内容

# add Andriod SDK

先下载android studio

- 打开 Android Studio → More Actions → SDK Manager
- 安装 Android SDK（建议 API 34 或 35）
- 安装 Android SDK Command-line Tools
- 安装 Android SDK Platform-Tools（含 adb）

```sh
 
flutter config --android-sdk "C:\Users\Daniel\AppData\Local\Android\Sdk"
```

# add ndk

这是正常的，**NDK 正在下载中**。28.2.13676358 版本大约 **1-2GB**，根据网络速度可能需要 **10-30 分钟**。

### 方案 1：使用国内镜像源（推荐）

**Ctrl + C 取消**，然后配置国内镜像：

修改 `android/build.gradle.kts`：
```kotlin
allprojects {
    repositories {
        maven { url = uri("https://maven.aliyun.com/repository/google") }
        maven { url = uri("https://maven.aliyun.com/repository/public") }
        google()
        mavenCentral()
    }
}
```

修改 `android/gradle.properties`，添加：
```properties
systemProp.http.proxyHost=mirrors.cloud.tencent.com
systemProp.https.proxyHost=mirrors.cloud.tencent.com
```

### 方案 2：手动下载 NDK（最快）

1. **浏览器下载**（比 Gradle 快）：
   - 打开 https://developer.android.com/ndk/downloads
   - 下载 **Windows 64-bit** 版本（或特定版本 28.2.13676358）

2. **解压到目录**：
   ```
   C:\Users\Daniel\AppData\Local\Android\Sdk\ndk\28.2.13676358\
   ```

3. 重新运行 `flutter run`

### 方案 3：使用已有 NDK 版本（跳过下载）

如果你之前安装过其他 NDK 版本：

```powershell
# 查看已有 NDK
ls C:\Users\Daniel\AppData\Local\Android\Sdk\ndk\
```

然后修改 `android/app/build.gradle.kts`，指定已有版本：
```kotlin
android {
    ndkVersion = "25.1.8937393"  // 改成你已有的版本
}
```

# git add

这些自动生成的文件应该保持 `LF` 格式，不随操作系统改变。在仓库根目录创建/修改 `.gitattributes` 文件：

```gitattributes
# 自动处理行尾符
* text=auto

# Flutter 生成的文件保持 LF
.metadata text eol=lf
pubspec.lock text eol=lf
linux/** text eol=lf
macos/** text eol=lf
windows/** text eol=lf
**/generated_plugin_registrant.* text eol=lf
**/generated_plugins.cmake text eol=lf
**/GeneratedPluginRegistrant.* text eol=lf
```

然后执行：
```bash
# 刷新 Git 对行尾符的处理
git add --renormalize .
git commit -m "Normalize line endings for Flutter generated files"
```
