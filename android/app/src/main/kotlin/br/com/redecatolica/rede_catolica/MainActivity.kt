package br.com.redecatolica.rede_catolica

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject
import java.io.BufferedInputStream
import java.io.File
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    private val channelName = "br.com.redecatolica/app_update"
    private val updateExecutor = Executors.newSingleThreadExecutor()
    private val latestReleaseUrl =
        "https://api.github.com/repos/cainalo/rede-catolica/releases/latest"
    private val trustedAssetPrefix =
        "https://github.com/cainalo/rede-catolica/releases/download/"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channelName
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "checkForUpdate" -> checkForUpdate(result)
                "getInstalledBuildNumber" -> result.success(installedBuildNumber())
                "downloadAndInstall" -> {
                    val apkUrl = call.argument<String>("apkUrl")
                    val checksumUrl = call.argument<String>("checksumUrl")
                    if (apkUrl.isNullOrBlank() || checksumUrl.isNullOrBlank()) {
                        result.error(
                            "INVALID_UPDATE",
                            "Os links do APK e da verificação estão ausentes.",
                            null
                        )
                    } else {
                        downloadAndInstall(apkUrl, checksumUrl, result)
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun checkForUpdate(result: MethodChannel.Result) {
        updateExecutor.execute {
            try {
                val connection =
                    (URL(latestReleaseUrl).openConnection() as HttpURLConnection)
                connection.connectTimeout = 15000
                connection.readTimeout = 20000
                connection.requestMethod = "GET"
                connection.setRequestProperty("Accept", "application/vnd.github+json")
                connection.setRequestProperty("User-Agent", "Rede-Catolica-Android")
                connection.setRequestProperty("X-GitHub-Api-Version", "2022-11-28")

                val responseCode = connection.responseCode
                if (responseCode !in 200..299) {
                    throw IllegalStateException(
                        "O serviço de atualizações respondeu com HTTP $responseCode."
                    )
                }

                val releaseText = connection.inputStream.bufferedReader().use {
                    it.readText()
                }
                connection.disconnect()

                val release = JSONObject(releaseText)
                val tag = release.optString("tag_name")
                val tagMatch = Regex("^rede-catolica-(\\d+)$").matchEntire(tag)
                    ?: throw IllegalStateException(
                        "A versão publicada não possui uma identificação válida."
                    )

                // O workflow define BUILD_NUMBER = GITHUB_RUN_NUMBER + 1.
                val availableBuild = tagMatch.groupValues[1].toInt() + 1
                val installedBuild = installedBuildNumber()

                if (availableBuild <= installedBuild) {
                    runOnUiThread { result.success(null) }
                    return@execute
                }

                val assets = release.optJSONArray("assets")
                    ?: throw IllegalStateException(
                        "O lançamento ainda não possui arquivos de instalação."
                    )

                var apkUrl: String? = null
                var checksumUrl: String? = null
                for (index in 0 until assets.length()) {
                    val asset = assets.getJSONObject(index)
                    when (asset.optString("name")) {
                        "Rede-Catolica.apk" ->
                            apkUrl = asset.optString("browser_download_url")
                        "Rede-Catolica.apk.sha256" ->
                            checksumUrl = asset.optString("browser_download_url")
                    }
                }

                val finalApkUrl = apkUrl
                    ?: throw IllegalStateException("O APK não foi encontrado no lançamento.")
                val finalChecksumUrl = checksumUrl
                    ?: throw IllegalStateException(
                        "O arquivo de verificação SHA-256 não foi encontrado."
                    )
                requireTrustedAssetUrl(finalApkUrl)
                requireTrustedAssetUrl(finalChecksumUrl)

                val update = hashMapOf<String, Any>(
                    "buildNumber" to availableBuild,
                    "apkUrl" to finalApkUrl,
                    "checksumUrl" to finalChecksumUrl,
                    "releaseUrl" to release.optString("html_url")
                )
                runOnUiThread { result.success(update) }
            } catch (error: Exception) {
                runOnUiThread {
                    result.error(
                        "UPDATE_CHECK_FAILED",
                        error.message ?: "Não foi possível verificar atualizações.",
                        null
                    )
                }
            }
        }
    }

    private fun downloadAndInstall(
        apkUrl: String,
        checksumUrl: String,
        result: MethodChannel.Result
    ) {
        try {
            requireTrustedAssetUrl(apkUrl)
            requireTrustedAssetUrl(checksumUrl)

            if (Build.VERSION.SDK_INT >= 26 &&
                !packageManager.canRequestPackageInstalls()
            ) {
                val settingsIntent = Intent(
                    Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                    Uri.parse("package:$packageName")
                )
                startActivity(settingsIntent)
                result.success("permission_required")
                return
            }
        } catch (error: Exception) {
            result.error(
                "UPDATE_PERMISSION_FAILED",
                error.message ?: "Não foi possível preparar a instalação.",
                null
            )
            return
        }

        updateExecutor.execute {
            try {
                val updateDirectory = File(cacheDir, "updates")
                if (!updateDirectory.exists() && !updateDirectory.mkdirs()) {
                    throw IllegalStateException(
                        "Não foi possível criar a pasta temporária da atualização."
                    )
                }

                val checksumText = downloadSmallText(checksumUrl)
                val expectedHash = checksumText.trim()
                    .split(Regex("\\s+"))
                    .firstOrNull()
                    ?.lowercase()
                    ?: throw IllegalStateException(
                        "O arquivo SHA-256 está vazio ou inválido."
                    )
                if (!Regex("^[0-9a-f]{64}$").matches(expectedHash)) {
                    throw IllegalStateException(
                        "O código SHA-256 publicado possui formato inválido."
                    )
                }

                val temporaryApk = File(updateDirectory, "Rede-Catolica.apk.part")
                val finalApk = File(updateDirectory, "Rede-Catolica.apk")
                if (temporaryApk.exists()) temporaryApk.delete()

                val connection =
                    (URL(apkUrl).openConnection() as HttpURLConnection)
                connection.connectTimeout = 30000
                connection.readTimeout = 90000
                connection.instanceFollowRedirects = true
                connection.setRequestProperty("User-Agent", "Rede-Catolica-Android")
                connection.setRequestProperty(
                    "Accept",
                    "application/vnd.android.package-archive"
                )

                val responseCode = connection.responseCode
                if (responseCode !in 200..299) {
                    throw IllegalStateException(
                        "O download do APK respondeu com HTTP $responseCode."
                    )
                }
                val expectedLength = connection.contentLengthLong
                if (expectedLength > 200L * 1024L * 1024L) {
                    throw IllegalStateException(
                        "O tamanho do APK excede o limite de segurança."
                    )
                }

                val digest = MessageDigest.getInstance("SHA-256")
                var downloadedBytes = 0L
                BufferedInputStream(connection.inputStream).use { input ->
                    FileOutputStream(temporaryApk).use { output ->
                        val buffer = ByteArray(64 * 1024)
                        while (true) {
                            val count = input.read(buffer)
                            if (count < 0) break
                            digest.update(buffer, 0, count)
                            output.write(buffer, 0, count)
                            downloadedBytes += count
                        }
                        output.fd.sync()
                    }
                }
                connection.disconnect()

                if (downloadedBytes < 1024L * 1024L) {
                    throw IllegalStateException(
                        "O arquivo baixado parece incompleto."
                    )
                }

                val actualHash = digest.digest().joinToString("") {
                    "%02x".format(it)
                }
                if (!actualHash.equals(expectedHash, ignoreCase = true)) {
                    temporaryApk.delete()
                    throw SecurityException(
                        "A verificação SHA-256 falhou. O APK não será instalado."
                    )
                }

                if (finalApk.exists()) finalApk.delete()
                if (!temporaryApk.renameTo(finalApk)) {
                    temporaryApk.copyTo(finalApk, overwrite = true)
                    temporaryApk.delete()
                }

                runOnUiThread {
                    try {
                        openAndroidInstaller(finalApk)
                        result.success("installer_opened")
                    } catch (error: Exception) {
                        result.error(
                            "INSTALLER_FAILED",
                            error.message ?: "Não foi possível abrir o instalador do Android.",
                            null
                        )
                    }
                }
            } catch (error: Exception) {
                runOnUiThread {
                    result.error(
                        "UPDATE_DOWNLOAD_FAILED",
                        error.message ?: "Não foi possível baixar a atualização.",
                        null
                    )
                }
            }
        }
    }

    private fun installedBuildNumber(): Int {
        val packageInfo = packageManager.getPackageInfo(packageName, 0)
        @Suppress("DEPRECATION")
        val legacyVersionCode = packageInfo.versionCode
        return if (Build.VERSION.SDK_INT >= 28) {
            packageInfo.longVersionCode.toInt()
        } else {
            legacyVersionCode
        }
    }

    private fun requireTrustedAssetUrl(url: String) {
        val parsed = Uri.parse(url)
        require(
            parsed.scheme == "https" &&
                parsed.host == "github.com" &&
                parsed.path?.startsWith(
                    "/cainalo/rede-catolica/releases/download/"
                ) == true &&
                url.startsWith(trustedAssetPrefix)
        ) {
            "O endereço do arquivo não pertence ao lançamento oficial da Rede Católica."
        }
    }

    private fun downloadSmallText(url: String): String {
        requireTrustedAssetUrl(url)
        val connection =
            (URL(url).openConnection() as HttpURLConnection)
        connection.connectTimeout = 30000
        connection.readTimeout = 30000
        connection.instanceFollowRedirects = true
        connection.setRequestProperty("User-Agent", "Rede-Catolica-Android")
        val responseCode = connection.responseCode
        if (responseCode !in 200..299) {
            throw IllegalStateException(
                "O download da verificação SHA-256 respondeu com HTTP $responseCode."
            )
        }
        val text = connection.inputStream.bufferedReader().use { it.readText() }
        connection.disconnect()
        if (text.length > 1024) {
            throw IllegalStateException("O arquivo de verificação é maior que o esperado.")
        }
        return text
    }

    private fun openAndroidInstaller(apk: File) {
        val contentUri = FileProvider.getUriForFile(
            this,
            "$packageName.fileprovider",
            apk
        )
        val installIntent = Intent(Intent.ACTION_VIEW).apply {
            setDataAndType(
                contentUri,
                "application/vnd.android.package-archive"
            )
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        try {
            startActivity(installIntent)
        } catch (error: ActivityNotFoundException) {
            throw IllegalStateException(
                "Nenhum instalador de aplicativos foi encontrado neste dispositivo.",
                error
            )
        }
    }

    override fun onDestroy() {
        updateExecutor.shutdown()
        super.onDestroy()
    }
}
