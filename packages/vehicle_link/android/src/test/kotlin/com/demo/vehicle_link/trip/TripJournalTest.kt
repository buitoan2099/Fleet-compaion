package com.demo.vehicle_link.trip

import java.io.File
import java.nio.file.Files
import kotlin.test.AfterTest
import kotlin.test.BeforeTest
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertNull

class TripJournalTest {
    private lateinit var dir: File

    @BeforeTest
    fun setUp() {
        dir = Files.createTempDirectory("journal").toFile()
    }

    @AfterTest
    fun tearDown() {
        dir.deleteRecursively()
    }

    private fun journal() = TripJournal.forTrip(dir, "t1")
    private fun file() = File(dir, "t1.journal")

    private fun TripJournal.write(n: Int) = repeat(n) {
        append(10.0 + it * 0.001, 106.0, 8.5, null, 4.0, 1_000L * (it + 1))
    }

    @Test
    fun `ghi roi doc du theo thu tu seq`() {
        val j = journal()
        j.write(10)
        j.close()

        val points = journal().readAfter(0, 100)
        assertEquals((1L..10L).toList(), points.map { it.seq })
        assertEquals(8.5, points[0].speedMps)
        assertNull(points[0].headingDeg)
        assertEquals(1_000L, points[0].timestampMs)
    }

    @Test
    fun `lastTimestampMs theo diem cuoi, doc lai tu file`() {
        assertNull(journal().lastTimestampMs)
        val j = journal()
        j.write(3)
        assertEquals(3_000L, j.lastTimestampMs)
        j.close()
        // Process mới (sau khi bị kill) đọc lại từ file → ước lượng lúc dừng ghi.
        assertEquals(3_000L, journal().lastTimestampMs)
    }

    @Test
    fun `doc tu afterSeq va gioi han limit`() {
        val j = journal()
        j.write(10)
        assertEquals(listOf(4L, 5L, 6L), j.readAfter(3, 3).map { it.seq })
    }

    @Test
    fun `dong cuoi ghi do bi bo`() {
        journal().apply { write(10); close() }
        val text = file().readText()
        file().writeText(text.dropLast(8)) // cắt giữa dòng 10, mất "\n"

        assertEquals(9, journal().readAfter(0, 100).size)
    }

    @Test
    fun `dong sai CRC bi bo, cac dong khac giu`() {
        journal().apply { write(10); close() }
        val lines = file().readLines().toMutableList()
        lines[4] = lines[4].replaceFirst("10.004", "10.005") // sửa dữ liệu dòng seq 5
        file().writeText(lines.joinToString("\n", postfix = "\n"))

        val seqs = journal().readAfter(0, 100).map { it.seq }
        assertEquals((1L..10L).filter { it != 5L }, seqs)
    }

    @Test
    fun `mo lai journal thi seq noi tiep`() {
        journal().apply { write(3); close() }
        val reopened = journal()
        assertEquals(3, reopened.lastSeq)
        assertEquals(4, reopened.append(10.0, 106.0, null, null, null, 9_000).seq)
    }

    @Test
    fun `file chua ton tai thi rong`() {
        assertEquals(0, journal().lastSeq)
        assertEquals(emptyList(), journal().readAfter(0, 10))
    }
}
