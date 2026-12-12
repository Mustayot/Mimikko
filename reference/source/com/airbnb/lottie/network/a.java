package com.airbnb.lottie.network;

import android.content.Context;
import android.support.annotation.Nullable;
import android.support.annotation.WorkerThread;
import android.support.v4.util.Pair;
import com.airbnb.lottie.e;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: NetworkCache.java */
/* loaded from: classes.dex */
class a {
    private final Context kK;
    private final String url;

    a(Context context, String str) {
        this.kK = context.getApplicationContext();
        this.url = str;
    }

    @WorkerThread
    @Nullable
    Pair<FileExtension, InputStream> dL() {
        FileExtension fileExtension;
        try {
            File F = F(this.url);
            if (F == null) {
                return null;
            }
            try {
                FileInputStream fileInputStream = new FileInputStream(F);
                if (F.getAbsolutePath().endsWith(com.mimikko.servant.function.debug.a.dgs)) {
                    fileExtension = FileExtension.Zip;
                } else {
                    fileExtension = FileExtension.Json;
                }
                e.debug("Cache hit for " + this.url + " at " + F.getAbsolutePath());
                return new Pair<>(fileExtension, fileInputStream);
            } catch (FileNotFoundException unused) {
                return null;
            }
        } catch (FileNotFoundException unused2) {
            return null;
        }
    }

    File a(InputStream inputStream, FileExtension fileExtension) throws IOException {
        File file = new File(this.kK.getCacheDir(), a(this.url, fileExtension, true));
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                byte[] bArr = new byte[1024];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read != -1) {
                        fileOutputStream.write(bArr, 0, read);
                    } else {
                        fileOutputStream.flush();
                        return file;
                    }
                }
            } finally {
                fileOutputStream.close();
            }
        } finally {
            inputStream.close();
        }
    }

    void a(FileExtension fileExtension) {
        File file = new File(this.kK.getCacheDir(), a(this.url, fileExtension, true));
        File file2 = new File(file.getAbsolutePath().replace(".temp", ""));
        boolean renameTo = file.renameTo(file2);
        e.debug("Copying temp file to real file (" + file2 + ")");
        if (renameTo) {
            return;
        }
        e.warn("Unable to rename cache file " + file.getAbsolutePath() + " to " + file2.getAbsolutePath() + ".");
    }

    @Nullable
    private File F(String str) throws FileNotFoundException {
        File file = new File(this.kK.getCacheDir(), a(str, FileExtension.Json, false));
        if (file.exists()) {
            return file;
        }
        File file2 = new File(this.kK.getCacheDir(), a(str, FileExtension.Zip, false));
        if (file2.exists()) {
            return file2;
        }
        return null;
    }

    private static String a(String str, FileExtension fileExtension, boolean z) {
        StringBuilder sb = new StringBuilder();
        sb.append("lottie_cache_");
        sb.append(str.replaceAll("\\W+", ""));
        sb.append(z ? fileExtension.extension : fileExtension.tempExtension());
        return sb.toString();
    }
}
