package com.gymmane.app

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import com.google.zxing.BarcodeFormat
import com.google.zxing.BinaryBitmap
import com.google.zxing.DecodeHintType
import com.google.zxing.MultiFormatReader
import com.google.zxing.PlanarYUVLuminanceSource
import com.google.zxing.ReaderException
import com.google.zxing.Result
import com.google.zxing.common.HybridBinarizer

class CodeReader {
    private val stripes = reader(BarcodeFormat.EAN_13, BarcodeFormat.EAN_8, BarcodeFormat.UPC_A, BarcodeFormat.UPC_E)
    private val squares = reader(BarcodeFormat.QR_CODE)
    private var turned = ByteArray(0)

    fun find(light: ByteArray, width: Int, height: Int): Result? =
        look(stripes, light, width, height)
            ?: look(stripes, turn(light, width, height), height, width)
            ?: look(squares, light, width, height)

    private fun reader(vararg formats: BarcodeFormat) = MultiFormatReader().apply {
        setHints(mapOf(DecodeHintType.POSSIBLE_FORMATS to formats.toList(), DecodeHintType.TRY_HARDER to true))
    }

    private fun look(reader: MultiFormatReader, light: ByteArray, width: Int, height: Int): Result? {
        val source = PlanarYUVLuminanceSource(light, width, height, 0, 0, width, height, false)
        return try {
            reader.decodeWithState(BinaryBitmap(HybridBinarizer(source)))
        } catch (e: ReaderException) {
            null
        } catch (e: RuntimeException) {
            null
        } finally {
            reader.reset()
        }
    }

    private fun turn(light: ByteArray, width: Int, height: Int): ByteArray {
        if (turned.size != width * height) turned = ByteArray(width * height)
        val out = turned
        var at = 0
        for (x in 0 until width) {
            var from = (height - 1) * width + x
            for (y in 0 until height) {
                out[at++] = light[from]
                from -= width
            }
        }
        return out
    }

    companion object {
        private val product = Regex("(?i)[/?&](?:01|gtin)[/=]\\d{8,14}(?:\\D|$)|^(?:]Q3|]d2)?\\x1d?\\(?01\\)?\\d{14}")

        fun isProduct(found: Result): Boolean =
            found.barcodeFormat != BarcodeFormat.QR_CODE || product.containsMatchIn(found.text ?: "")

        fun answer(found: Result): Map<String, String> =
            mapOf("end" to "code", "text" to found.text, "format" to found.barcodeFormat.name)

        fun readPhoto(path: String): Map<String, String>? {
            val size = BitmapFactory.Options().apply { inJustDecodeBounds = true }
            BitmapFactory.decodeFile(path, size)
            val long = maxOf(size.outWidth, size.outHeight)
            if (long <= 0) return null
            val steps = listOf(1600, 3200, 800).map { side ->
                var step = 1
                while (long / step > side) step *= 2
                step
            }.distinct()
            val reader = CodeReader()
            for (step in steps) {
                val picture = BitmapFactory.decodeFile(path, BitmapFactory.Options().apply { inSampleSize = step }) ?: return null
                val found = reader.find(lightOf(picture), picture.width, picture.height)
                picture.recycle()
                if (found != null && isProduct(found)) return answer(found)
            }
            return null
        }

        private fun lightOf(picture: Bitmap): ByteArray {
            val width = picture.width
            val row = IntArray(width)
            val out = ByteArray(width * picture.height)
            var at = 0
            for (y in 0 until picture.height) {
                picture.getPixels(row, 0, width, 0, y, width, 1)
                for (p in row) {
                    val r = p shr 16 and 0xff
                    val g = p shr 8 and 0xff
                    val b = p and 0xff
                    out[at++] = ((r + 2 * g + b) shr 2).toByte()
                }
            }
            return out
        }
    }
}
