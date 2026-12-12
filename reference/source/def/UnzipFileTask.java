/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bla
 * 原始类名 : UnzipFileTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bla.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import com.mimikko.servant.service.filesystem.task.FileTaskInfo;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.Observer;
import DoubleSupplier.reactivex.disposables.CompositeDisposable;
import DoubleSupplier.reactivex.disposables.Disposable;
import DoubleSupplier.reactivex.schedulers.Schedulers;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Enumeration;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* compiled from: UnzipFileTask.java */
/* loaded from: classes3.dex */
public class UnzipFileTask extends com.mimikko.servant.service.filesystem.task.a {
    private static final String TAG = "UnzipFileTask";
    private a djs;

    @Override // com.mimikko.servant.service.filesystem.task.a
    public void pause() {
    }

    public bla(@NonNull Context context, FileTaskInfo fileTaskInfo) {
        super(context, fileTaskInfo);
        this.djs = new R();
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void ayx() {
        super.ayx();
        onStart();
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void onStart() {
        Observable.just(ayz()).observeOn(Schedulers.io()).subscribe(this.djs);
    }

    @Override // com.mimikko.servant.service.filesystem.task.a, def.blc
    public void onCancel() {
        this.djs.cancel();
        super.onCancel();
    }

    public long jJ(String str) throws IOException {
        ZipFile zipFile;
        try {
            zipFile = new ZipFile(str);
            try {
                Enumeration<? extends ZipEntry> entries = zipFile.entries();
                long j = 0;
                while (entries.hasMoreElements()) {
                    j += entries.nextElement().getSize();
                }
                zipFile.close();
                return j;
            } catch (Throwable th) {
                th = th;
                if (zipFile != null) {
                    zipFile.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            zipFile = null;
        }
    }

    public long a(ZipInputStream zipInputStream) throws IOException {
        long j = 0;
        while (true) {
            try {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry != null) {
                    if (!nextEntry.isDirectory()) {
                        j += nextEntry.getSize();
                    }
                    zipInputStream.closeEntry();
                } else {
                    try {
                        break;
                    } catch (IOException e) {
                    }
                }
            } finally {
                try {
                    zipInputStream.close();
                } catch (IOException e2) {
                    e2.printStackTrace();
                }
            }
        }
        return j;
    }

    /* compiled from: UnzipFileTask.java */
    private class R implements Observer<FileTaskInfo> {
        private CompositeDisposable disposables;

        private a() {
            this.disposables = new CompositeDisposable();
        }

        @Override // io.reactivex.Observer
        public void onSubscribe(Disposable disposable) {
            this.disposables.add(disposable);
        }

        @Override // io.reactivex.Observer
        /* renamed from: g, reason: merged with bridge method [inline-methods] */
        public void onNext(FileTaskInfo fileTaskInfo) {
            ZipInputStream zipInputStream;
            long jJ;
            try {
                bgl.d(bla.TAG, " UnzipObserver onNext taskInfo " + fileTaskInfo.toString());
                long j = 0;
                if (fileTaskInfo.getUrl().startsWith(auh.bPQ)) {
                    String replaceFirst = fileTaskInfo.getUrl().replaceFirst(auh.bPQ, "");
                    jJ = bla.this.a(new ZipInputStream(bla.this.mContext.getAssets().open(replaceFirst)));
                    zipInputStream = new ZipInputStream(bla.this.mContext.getAssets().open(replaceFirst));
                } else {
                    zipInputStream = new ZipInputStream(new FileInputStream(fileTaskInfo.getUrl()));
                    jJ = bla.this.jJ(fileTaskInfo.getUrl());
                }
                fileTaskInfo.cP(jJ);
                bla.this.onPrepareComplete();
                while (true) {
                    ZipEntry nextEntry = zipInputStream.getNextEntry();
                    if (nextEntry != null) {
                        String name = nextEntry.getName();
                        if (nextEntry.isDirectory()) {
                            new File(fileTaskInfo.ayB() + File.separator + name.substring(0, name.length() - 1)).mkdirs();
                        } else {
                            File file = new File(fileTaskInfo.ayB() + File.separator + name);
                            if (!file.getParentFile().exists()) {
                                file.getParentFile().mkdirs();
                            }
                            if (file.exists()) {
                                file.delete();
                            }
                            if (file.createNewFile()) {
                                FileOutputStream fileOutputStream = new FileOutputStream(file);
                                byte[] bArr = new byte[8192];
                                while (true) {
                                    int read = zipInputStream.read(bArr);
                                    if (read == -1) {
                                        break;
                                    }
                                    j += read;
                                    fileOutputStream.write(bArr, 0, read);
                                    fileOutputStream.flush();
                                    bla.this.y(j, jJ);
                                }
                                fileOutputStream.close();
                            }
                        }
                        zipInputStream.closeEntry();
                    } else {
                        zipInputStream.close();
                        return;
                    }
                }
            } catch (Exception e) {
                bgl.e(bla.TAG, "unZipError", e);
                bla.this.onError(e);
            }
        }

        @Override // io.reactivex.Observer
        public void onError(Throwable th) {
            bgl.e(bla.TAG, "unZipError onError", th);
            bla.this.onError(th);
        }

        @Override // io.reactivex.Observer
        public void onComplete() {
            bla.this.onComplete();
        }

        public void cancel() {
            this.disposables.clear();
        }
    }
}
