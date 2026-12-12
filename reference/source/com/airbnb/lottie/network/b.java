package com.airbnb.lottie.network;

import android.content.Context;
import android.support.annotation.Nullable;
import android.support.annotation.WorkerThread;
import android.support.v4.util.Pair;
import com.airbnb.lottie.e;
import com.airbnb.lottie.f;
import com.airbnb.lottie.g;
import com.airbnb.lottie.m;
import com.airbnb.lottie.n;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.Callable;
import java.util.zip.ZipInputStream;

/* compiled from: NetworkFetcher.java */
/* loaded from: classes.dex */
public class b {
    private final Context kK;
    private final a kL;
    private final String url;

    public static n<f> n(Context context, String str) {
        return new b(context, str).dM();
    }

    public static m<f> o(Context context, String str) {
        return new b(context, str).dN();
    }

    private b(Context context, String str) {
        this.kK = context.getApplicationContext();
        this.url = str;
        this.kL = new a(this.kK, str);
    }

    private n<f> dM() {
        return new n<>(new Callable<m<f>>() { // from class: com.airbnb.lottie.network.b.1
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() throws Exception {
                return b.this.dN();
            }
        });
    }

    @WorkerThread
    public m<f> dN() {
        f dO = dO();
        if (dO != null) {
            return new m<>(dO);
        }
        e.debug("Animation for " + this.url + " not found in cache. Fetching from network.");
        return dP();
    }

    @WorkerThread
    @Nullable
    private f dO() {
        m<f> b;
        Pair<FileExtension, InputStream> dL = this.kL.dL();
        if (dL == null) {
            return null;
        }
        FileExtension fileExtension = dL.first;
        InputStream inputStream = dL.second;
        if (fileExtension == FileExtension.Zip) {
            b = g.b(new ZipInputStream(inputStream), this.url);
        } else {
            b = g.b(inputStream, this.url);
        }
        if (b.getValue() != null) {
            return b.getValue();
        }
        return null;
    }

    @WorkerThread
    private m<f> dP() {
        try {
            return dQ();
        } catch (IOException e) {
            return new m<>((Throwable) e);
        }
    }

    @WorkerThread
    private m dQ() throws IOException {
        FileExtension fileExtension;
        m<f> b;
        e.debug("Fetching " + this.url);
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(this.url).openConnection();
        httpURLConnection.setRequestMethod("GET");
        httpURLConnection.connect();
        if (httpURLConnection.getErrorStream() != null || httpURLConnection.getResponseCode() != 200) {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getErrorStream()));
            StringBuilder sb = new StringBuilder();
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine != null) {
                    sb.append(readLine);
                    sb.append('\n');
                } else {
                    return new m((Throwable) new IllegalArgumentException("Unable to fetch " + this.url + ". Failed with " + httpURLConnection.getResponseCode() + "\n" + ((Object) sb)));
                }
            }
        } else {
            String contentType = httpURLConnection.getContentType();
            char c = 65535;
            int hashCode = contentType.hashCode();
            if (hashCode != -1248325150) {
                if (hashCode == -43840953 && contentType.equals("application/json")) {
                    c = 1;
                }
            } else if (contentType.equals("application/zip")) {
                c = 0;
            }
            if (c == 0) {
                e.debug("Handling zip response.");
                fileExtension = FileExtension.Zip;
                b = g.b(new ZipInputStream(new FileInputStream(this.kL.a(httpURLConnection.getInputStream(), fileExtension))), this.url);
            } else {
                e.debug("Received json response.");
                fileExtension = FileExtension.Json;
                b = g.b(new FileInputStream(new File(this.kL.a(httpURLConnection.getInputStream(), fileExtension).getAbsolutePath())), this.url);
            }
            if (b.getValue() != null) {
                this.kL.a(fileExtension);
            }
            StringBuilder sb2 = new StringBuilder();
            sb2.append("Completed fetch from network. Success: ");
            sb2.append(b.getValue() != null);
            e.debug(sb2.toString());
            return b;
        }
    }
}
