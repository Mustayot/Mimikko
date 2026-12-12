/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.le
 * 原始类名 : DiskLruCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/le.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.BufferedWriter;
import java.io.Closeable;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* compiled from: DiskLruCache.java */
/* loaded from: classes3.dex */
public final class DiskLruCache implements Closeable {
    static final long ANY_SEQUENCE_NUMBER = -1;
    private static final String CLEAN = "CLEAN";
    private static final String DIRTY = "DIRTY";
    static final String JOURNAL_FILE = "journal";
    static final String JOURNAL_FILE_BACKUP = "journal.bkp";
    static final String JOURNAL_FILE_TEMP = "journal.tmp";
    static final String MAGIC = "libcore.io.DiskLruCache";
    private static final String READ = "READ";
    private static final String REMOVE = "REMOVE";
    static final String VERSION_1 = "1";
    private final int appVersion;
    private Writer avQ;
    private final File directory;
    private final File journalFile;
    private final File journalFileBackup;
    private final File journalFileTmp;
    private long maxSize;
    private int redundantOpCount;
    private final int valueCount;
    private long size = 0;
    private final LinkedHashMap<String, c> lruEntries = new LinkedHashMap<>(0, 0.75f, true);
    private long nextSequenceNumber = 0;
    final ThreadPoolExecutor avR = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue(), new R());
    private final Callable<Void> avS = new Callable<Void>() { // from class: def.le.1
        @Override // java.util.concurrent.Callable
        public Void call() throws Exception {
            synchronized (le.this) {
                if (le.this.avQ == null) {
                    return null;
                }
                le.this.trimToSize();
                if (le.this.journalRebuildRequired()) {
                    le.this.rebuildJournal();
                    le.this.redundantOpCount = 0;
                }
                return null;
            }
        }
    };

    private le(File file, int i, int i2, long j) {
        this.directory = file;
        this.appVersion = i;
        this.journalFile = new File(file, JOURNAL_FILE);
        this.journalFileTmp = new File(file, JOURNAL_FILE_TEMP);
        this.journalFileBackup = new File(file, JOURNAL_FILE_BACKUP);
        this.valueCount = i2;
        this.maxSize = j;
    }

    public static le a(File file, int i, int i2, long j) throws IOException {
        if (j <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        if (i2 <= 0) {
            throw new IllegalArgumentException("valueCount <= 0");
        }
        File file2 = new File(file, JOURNAL_FILE_BACKUP);
        if (file2.exists()) {
            File file3 = new File(file, JOURNAL_FILE);
            if (file3.exists()) {
                file2.delete();
            } else {
                a(file2, file3, false);
            }
        }
        le leVar = new DiskLruCache(file, i, i2, j);
        if (leVar.journalFile.exists()) {
            try {
                leVar.readJournal();
                leVar.processJournal();
                return leVar;
            } catch (IOException e) {
                System.out.println("DiskLruCache " + file + " is corrupt: " + e.getMessage() + ", removing");
                leVar.delete();
            }
        }
        file.mkdirs();
        le leVar2 = new DiskLruCache(file, i, i2, j);
        leVar2.rebuildJournal();
        return leVar2;
    }

    private void readJournal() throws IOException {
        lf lfVar = new StrictLineReader(new FileInputStream(this.journalFile), lg.US_ASCII);
        try {
            String readLine = lfVar.readLine();
            String readLine2 = lfVar.readLine();
            String readLine3 = lfVar.readLine();
            String readLine4 = lfVar.readLine();
            String readLine5 = lfVar.readLine();
            if (!MAGIC.equals(readLine) || !"1".equals(readLine2) || !Integer.toString(this.appVersion).equals(readLine3) || !Integer.toString(this.valueCount).equals(readLine4) || !"".equals(readLine5)) {
                throw new IOException("unexpected journal header: [" + readLine + ", " + readLine2 + ", " + readLine4 + ", " + readLine5 + "]");
            }
            int i = 0;
            while (true) {
                try {
                    readJournalLine(lfVar.readLine());
                    i++;
                } catch (EOFException unused) {
                    this.redundantOpCount = i - this.lruEntries.size();
                    if (lfVar.wv()) {
                        rebuildJournal();
                    } else {
                        this.avQ = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.journalFile, true), lg.US_ASCII));
                    }
                    lg.closeQuietly(lfVar);
                    return;
                }
            }
        } catch (Throwable th) {
            lg.closeQuietly(lfVar);
            throw th;
        }
    }

    private void readJournalLine(String str) throws IOException {
        String substring;
        int indexOf = str.indexOf(32);
        if (indexOf == -1) {
            throw new IOException("unexpected journal line: " + str);
        }
        int i = indexOf + 1;
        int indexOf2 = str.indexOf(32, i);
        if (indexOf2 == -1) {
            substring = str.substring(i);
            if (indexOf == REMOVE.length() && str.startsWith(REMOVE)) {
                this.lruEntries.remove(substring);
                return;
            }
        } else {
            substring = str.substring(i, indexOf2);
        }
        c cVar = this.lruEntries.get(substring);
        if (cVar == null) {
            cVar = new DefaultTaskExecutor(substring);
            this.lruEntries.put(substring, cVar);
        }
        if (indexOf2 != -1 && indexOf == CLEAN.length() && str.startsWith(CLEAN)) {
            String[] split = str.substring(indexOf2 + 1).split(" ");
            cVar.readable = true;
            cVar.avW = null;
            cVar.setLengths(split);
            return;
        }
        if (indexOf2 != -1 || indexOf != DIRTY.length() || !str.startsWith(DIRTY)) {
            if (indexOf2 == -1 && indexOf == READ.length() && str.startsWith(READ)) {
                return;
            }
            throw new IOException("unexpected journal line: " + str);
        }
        cVar.avW = new ArchTaskExecutor(cVar);
    }

    private void processJournal() throws IOException {
        i(this.journalFileTmp);
        Iterator<c> it = this.lruEntries.values().iterator();
        while (it.hasNext()) {
            c next = it.next();
            int i = 0;
            if (next.avW == null) {
                while (i < this.valueCount) {
                    this.size += next.lengths[i];
                    i++;
                }
            } else {
                next.avW = null;
                while (i < this.valueCount) {
                    i(next.cm(i));
                    i(next.cn(i));
                    i++;
                }
                it.remove();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void rebuildJournal() throws IOException {
        if (this.avQ != null) {
            this.avQ.close();
        }
        BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.journalFileTmp), lg.US_ASCII));
        try {
            bufferedWriter.write(MAGIC);
            bufferedWriter.write("\n");
            bufferedWriter.write("1");
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.appVersion));
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.valueCount));
            bufferedWriter.write("\n");
            bufferedWriter.write("\n");
            for (c cVar : this.lruEntries.values()) {
                if (cVar.avW != null) {
                    bufferedWriter.write("DIRTY " + cVar.key + '\n');
                } else {
                    bufferedWriter.write("CLEAN " + cVar.key + cVar.wt() + '\n');
                }
            }
            bufferedWriter.close();
            if (this.journalFile.exists()) {
                a(this.journalFile, this.journalFileBackup, true);
            }
            a(this.journalFileTmp, this.journalFile, false);
            this.journalFileBackup.delete();
            this.avQ = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.journalFile, true), lg.US_ASCII));
        } catch (Throwable th) {
            bufferedWriter.close();
            throw th;
        }
    }

    private static void i(File file) throws IOException {
        if (file.exists() && !file.delete()) {
            throw new IOException();
        }
    }

    private static void a(File file, File file2, boolean z) throws IOException {
        if (z) {
            i(file2);
        }
        if (!file.renameTo(file2)) {
            throw new IOException();
        }
    }

    public synchronized d aQ(String str) throws IOException {
        checkNotClosed();
        c cVar = this.lruEntries.get(str);
        if (cVar == null) {
            return null;
        }
        if (!cVar.readable) {
            return null;
        }
        for (File file : cVar.cleanFiles) {
            if (!file.exists()) {
                return null;
            }
        }
        this.redundantOpCount++;
        this.avQ.append((CharSequence) READ);
        this.avQ.append(' ');
        this.avQ.append((CharSequence) str);
        this.avQ.append('\n');
        if (journalRebuildRequired()) {
            this.avR.submit(this.avS);
        }
        return new TaskExecutor(str, cVar.sequenceNumber, cVar.cleanFiles, cVar.lengths);
    }

    public b aR(String str) throws IOException {
        return b(str, -1L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized b b(String str, long j) throws IOException {
        checkNotClosed();
        c cVar = this.lruEntries.get(str);
        if (j != -1 && (cVar == null || cVar.sequenceNumber != j)) {
            return null;
        }
        if (cVar == null) {
            cVar = new DefaultTaskExecutor(str);
            this.lruEntries.put(str, cVar);
        } else if (cVar.avW != null) {
            return null;
        }
        b bVar = new ArchTaskExecutor(cVar);
        cVar.avW = bVar;
        this.avQ.append((CharSequence) DIRTY);
        this.avQ.append(' ');
        this.avQ.append((CharSequence) str);
        this.avQ.append('\n');
        this.avQ.flush();
        return bVar;
    }

    public File getDirectory() {
        return this.directory;
    }

    public synchronized long getMaxSize() {
        return this.maxSize;
    }

    public synchronized void setMaxSize(long j) {
        this.maxSize = j;
        this.avR.submit(this.avS);
    }

    public synchronized long size() {
        return this.size;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a(b bVar, boolean z) throws IOException {
        c cVar = bVar.avU;
        if (cVar.avW != bVar) {
            throw new IllegalStateException();
        }
        if (z && !cVar.readable) {
            for (int i = 0; i < this.valueCount; i++) {
                if (!bVar.written[i]) {
                    bVar.abort();
                    throw new IllegalStateException("Newly created entry didn't create value for index " + i);
                }
                if (!cVar.cn(i).exists()) {
                    bVar.abort();
                    return;
                }
            }
        }
        for (int i2 = 0; i2 < this.valueCount; i2++) {
            File cn = cVar.cn(i2);
            if (z) {
                if (cn.exists()) {
                    File cm = cVar.cm(i2);
                    cn.renameTo(cm);
                    long j = cVar.lengths[i2];
                    long length = cm.length();
                    cVar.lengths[i2] = length;
                    this.size = (this.size - j) + length;
                }
            } else {
                i(cn);
            }
        }
        this.redundantOpCount++;
        cVar.avW = null;
        if (cVar.readable | z) {
            cVar.readable = true;
            this.avQ.append((CharSequence) CLEAN);
            this.avQ.append(' ');
            this.avQ.append((CharSequence) cVar.key);
            this.avQ.append((CharSequence) cVar.wt());
            this.avQ.append('\n');
            if (z) {
                long j2 = this.nextSequenceNumber;
                this.nextSequenceNumber = 1 + j2;
                cVar.sequenceNumber = j2;
            }
        } else {
            this.lruEntries.remove(cVar.key);
            this.avQ.append((CharSequence) REMOVE);
            this.avQ.append(' ');
            this.avQ.append((CharSequence) cVar.key);
            this.avQ.append('\n');
        }
        this.avQ.flush();
        if (this.size > this.maxSize || journalRebuildRequired()) {
            this.avR.submit(this.avS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean journalRebuildRequired() {
        return this.redundantOpCount >= 2000 && this.redundantOpCount >= this.lruEntries.size();
    }

    public synchronized boolean remove(String str) throws IOException {
        checkNotClosed();
        c cVar = this.lruEntries.get(str);
        if (cVar != null && cVar.avW == null) {
            for (int i = 0; i < this.valueCount; i++) {
                File cm = cVar.cm(i);
                if (cm.exists() && !cm.delete()) {
                    throw new IOException("failed to delete " + cm);
                }
                this.size -= cVar.lengths[i];
                cVar.lengths[i] = 0;
            }
            this.redundantOpCount++;
            this.avQ.append((CharSequence) REMOVE);
            this.avQ.append(' ');
            this.avQ.append((CharSequence) str);
            this.avQ.append('\n');
            this.lruEntries.remove(str);
            if (journalRebuildRequired()) {
                this.avR.submit(this.avS);
            }
            return true;
        }
        return false;
    }

    public synchronized boolean isClosed() {
        return this.avQ == null;
    }

    private void checkNotClosed() {
        if (this.avQ == null) {
            throw new IllegalStateException("cache is closed");
        }
    }

    public synchronized void flush() throws IOException {
        checkNotClosed();
        trimToSize();
        this.avQ.flush();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() throws IOException {
        if (this.avQ == null) {
            return;
        }
        Iterator it = new ArrayList(this.lruEntries.values()).iterator();
        while (it.hasNext()) {
            c cVar = (c) it.next();
            if (cVar.avW != null) {
                cVar.avW.abort();
            }
        }
        trimToSize();
        this.avQ.close();
        this.avQ = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void trimToSize() throws IOException {
        while (this.size > this.maxSize) {
            remove(this.lruEntries.entrySet().iterator().next().getKey());
        }
    }

    public void delete() throws IOException {
        close();
        lg.deleteContents(this.directory);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String f(InputStream inputStream) throws IOException {
        return lg.a(new InputStreamReader(inputStream, lg.UTF_8));
    }

    /* compiled from: DiskLruCache.java */
    public final class TaskExecutor {
        private final File[] avX;
        private final String key;
        private final long[] lengths;
        private final long sequenceNumber;

        private d(String str, long j, File[] fileArr, long[] jArr) {
            this.key = str;
            this.sequenceNumber = j;
            this.avX = fileArr;
            this.lengths = jArr;
        }

        public b wu() throws IOException {
            return le.this.b(this.key, this.sequenceNumber);
        }

        public File cl(int i) {
            return this.avX[i];
        }

        public String getString(int i) throws IOException {
            return le.f(new FileInputStream(this.avX[i]));
        }

        public long getLength(int i) {
            return this.lengths[i];
        }
    }

    /* compiled from: DiskLruCache.java */
    public final class ArchTaskExecutor {
        private final c avU;
        private boolean avV;
        private final boolean[] written;

        private b(c cVar) {
            this.avU = cVar;
            this.written = cVar.readable ? null : new boolean[le.this.valueCount];
        }

        private InputStream ck(int i) throws IOException {
            synchronized (le.this) {
                if (this.avU.avW != this) {
                    throw new IllegalStateException();
                }
                if (!this.avU.readable) {
                    return null;
                }
                try {
                    return new FileInputStream(this.avU.cm(i));
                } catch (FileNotFoundException unused) {
                    return null;
                }
            }
        }

        public String getString(int i) throws IOException {
            InputStream ck = ck(i);
            if (ck != null) {
                return le.f(ck);
            }
            return null;
        }

        public File cl(int i) throws IOException {
            File cn;
            synchronized (le.this) {
                if (this.avU.avW != this) {
                    throw new IllegalStateException();
                }
                if (!this.avU.readable) {
                    this.written[i] = true;
                }
                cn = this.avU.cn(i);
                if (!le.this.directory.exists()) {
                    le.this.directory.mkdirs();
                }
            }
            return cn;
        }

        public void e(int i, String str) throws IOException {
            OutputStreamWriter outputStreamWriter = null;
            try {
                OutputStreamWriter outputStreamWriter2 = new OutputStreamWriter(new FileOutputStream(cl(i)), lg.UTF_8);
                try {
                    outputStreamWriter2.write(str);
                    lg.closeQuietly(outputStreamWriter2);
                } catch (Throwable th) {
                    th = th;
                    outputStreamWriter = outputStreamWriter2;
                    lg.closeQuietly(outputStreamWriter);
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        }

        public void commit() throws IOException {
            le.this.a(this, true);
            this.avV = true;
        }

        public void abort() throws IOException {
            le.this.a(this, false);
        }

        public void abortUnlessCommitted() {
            if (this.avV) {
                return;
            }
            try {
                abort();
            } catch (IOException unused) {
            }
        }
    }

    /* compiled from: DiskLruCache.java */
    private final class DefaultTaskExecutor {
        private b avW;
        File[] cleanFiles;
        File[] dirtyFiles;
        private final String key;
        private final long[] lengths;
        private boolean readable;
        private long sequenceNumber;

        private c(String str) {
            this.key = str;
            this.lengths = new long[le.this.valueCount];
            this.cleanFiles = new File[le.this.valueCount];
            this.dirtyFiles = new File[le.this.valueCount];
            StringBuilder sb = new StringBuilder(str);
            sb.append('.');
            int length = sb.length();
            for (int i = 0; i < le.this.valueCount; i++) {
                sb.append(i);
                this.cleanFiles[i] = new File(le.this.directory, sb.toString());
                sb.append(".tmp");
                this.dirtyFiles[i] = new File(le.this.directory, sb.toString());
                sb.setLength(length);
            }
        }

        public String wt() throws IOException {
            StringBuilder sb = new StringBuilder();
            for (long j : this.lengths) {
                sb.append(' ');
                sb.append(j);
            }
            return sb.toString();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setLengths(String[] strArr) throws IOException {
            if (strArr.length != le.this.valueCount) {
                throw invalidLengths(strArr);
            }
            for (int i = 0; i < strArr.length; i++) {
                try {
                    this.lengths[i] = Long.parseLong(strArr[i]);
                } catch (NumberFormatException unused) {
                    throw invalidLengths(strArr);
                }
            }
        }

        private IOException invalidLengths(String[] strArr) throws IOException {
            throw new IOException("unexpected journal line: " + Arrays.toString(strArr));
        }

        public File cm(int i) {
            return this.cleanFiles[i];
        }

        public File cn(int i) {
            return this.dirtyFiles[i];
        }
    }

    /* compiled from: DiskLruCache.java */
    private static final class R implements ThreadFactory {
        private a() {
        }

        @Override // java.util.concurrent.ThreadFactory
        public synchronized Thread newThread(Runnable runnable) {
            Thread thread;
            thread = new Thread(runnable, "glide-disk-lru-cache-thread");
            thread.setPriority(1);
            return thread;
        }
    }
}
