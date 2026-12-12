package com.mimikko.common.utils;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Base64;
import def.bgl;
import def.bgw;
import def.bgy;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.Charset;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* compiled from: AESUtils.java */
/* loaded from: classes.dex */
public class a {
    private static final String TAG = "AESUtils";
    private static final String TYPE = "AES";
    public static final String bIS = "mimikkouiaeskey2016";
    private static final String bLM = "AES/CBC/PKCS5Padding";
    private static final int bLN = 16;
    public static final Charset bLO = Charset.forName("UTF-8");

    public static byte[] V(byte[] bArr) {
        return f(1, bArr);
    }

    public static byte[] W(byte[] bArr) {
        return f(2, bArr);
    }

    @Nullable
    public static String eE(@NonNull String str) {
        byte[] V = V(str.getBytes(bLO));
        if (V == null || V.length <= 0) {
            return null;
        }
        return Base64.encodeToString(V, 2);
    }

    @Nullable
    public static String decrypt(@NonNull String str) {
        byte[] W = W(Base64.decode(str, 2));
        if (W == null || W.length <= 0) {
            return null;
        }
        return new String(W, bLO);
    }

    public static void a(@NonNull InputStream inputStream, @NonNull OutputStream outputStream, int i) throws IOException {
        byte[] f = f(i, w(inputStream));
        if (f != null) {
            outputStream.write(f);
        }
    }

    public static void b(@NonNull InputStream inputStream, @NonNull OutputStream outputStream) throws IOException {
        a(inputStream, outputStream, 1);
    }

    public static void c(@NonNull InputStream inputStream, @NonNull OutputStream outputStream) throws IOException {
        a(inputStream, outputStream, 2);
    }

    public static String u(InputStream inputStream) {
        CipherInputStream v = v(inputStream);
        byte[] w = w(v);
        bgy.b(v);
        if (w == null) {
            return null;
        }
        try {
            return new String(w, bLO);
        } catch (Exception e) {
            bgl.e(TAG, "decryptStringFrom: ", e);
            return null;
        }
    }

    private static CipherInputStream b(InputStream inputStream, int i) {
        Cipher jp2 = jp(i);
        if (jp2 == null) {
            return null;
        }
        return new CipherInputStream(inputStream, jp2);
    }

    public static CipherInputStream v(InputStream inputStream) {
        return b(inputStream, 2);
    }

    public static String b(Context context, File file, String str) {
        CipherInputStream cipherInputStream;
        FileInputStream fileInputStream;
        FileOutputStream fileOutputStream;
        FileOutputStream fileOutputStream2;
        FileOutputStream fileOutputStream3 = null;
        try {
            fileInputStream = new FileInputStream(file);
            try {
                cipherInputStream = v(fileInputStream);
                try {
                    File file2 = new File(bgw.ga(context), "tmp/decrypt." + str);
                    file2.delete();
                    if (!file2.getParentFile().exists()) {
                        file2.getParentFile().mkdirs();
                    }
                    if (file2.createNewFile()) {
                        fileOutputStream2 = new FileOutputStream(file2);
                        try {
                            d(cipherInputStream, fileOutputStream2);
                        } catch (IOException e) {
                            fileOutputStream = fileOutputStream2;
                            e = e;
                            try {
                                e.printStackTrace();
                                bgy.b(cipherInputStream);
                                bgy.b(fileInputStream);
                                bgy.b(fileOutputStream);
                                return null;
                            } catch (Throwable th) {
                                th = th;
                                fileOutputStream3 = fileOutputStream;
                                bgy.b(cipherInputStream);
                                bgy.b(fileInputStream);
                                bgy.b(fileOutputStream3);
                                throw th;
                            }
                        } catch (Throwable th2) {
                            fileOutputStream3 = fileOutputStream2;
                            th = th2;
                            bgy.b(cipherInputStream);
                            bgy.b(fileInputStream);
                            bgy.b(fileOutputStream3);
                            throw th;
                        }
                    } else {
                        fileOutputStream2 = null;
                    }
                    String absolutePath = file2.getAbsolutePath();
                    bgy.b(cipherInputStream);
                    bgy.b(fileInputStream);
                    bgy.b(fileOutputStream2);
                    return absolutePath;
                } catch (IOException e2) {
                    e = e2;
                    fileOutputStream = null;
                } catch (Throwable th3) {
                    th = th3;
                }
            } catch (IOException e3) {
                e = e3;
                cipherInputStream = null;
                fileOutputStream = null;
            } catch (Throwable th4) {
                th = th4;
                cipherInputStream = null;
            }
        } catch (IOException e4) {
            e = e4;
            cipherInputStream = null;
            fileOutputStream = null;
            fileInputStream = null;
        } catch (Throwable th5) {
            th = th5;
            cipherInputStream = null;
            fileInputStream = null;
        }
    }

    private static byte[] f(int i, byte[] bArr) {
        Cipher jp2 = jp(i);
        if (jp2 == null) {
            return null;
        }
        try {
            return jp2.doFinal(bArr);
        } catch (BadPaddingException | IllegalBlockSizeException e) {
            e.printStackTrace();
            bgl.e(TAG, "cipherOperate", e);
            return null;
        }
    }

    private static Cipher jp(int i) {
        try {
            byte[] bArr = new byte[16];
            byte[] bytes = "mimikkouiaeskey2016".getBytes(bLO);
            for (int i2 = 0; i2 < bArr.length; i2++) {
                if (i2 < bytes.length) {
                    bArr[i2] = bytes[i2];
                } else {
                    bArr[i2] = 0;
                }
            }
            Cipher cipher = Cipher.getInstance(bLM);
            cipher.init(i, new SecretKeySpec(bArr, TYPE), new IvParameterSpec(new byte[16]));
            return cipher;
        } catch (Exception e) {
            bgl.e(TAG, "getCipher: ", e);
            return null;
        }
    }

    private static byte[] w(InputStream inputStream) {
        ByteArrayOutputStream byteArrayOutputStream;
        try {
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    byte[] bArr = new byte[4096];
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read != -1) {
                            byteArrayOutputStream.write(bArr, 0, read);
                        } else {
                            byte[] byteArray = byteArrayOutputStream.toByteArray();
                            bgy.b(byteArrayOutputStream);
                            return byteArray;
                        }
                    }
                } catch (IOException e) {
                    e = e;
                    bgl.e(TAG, "getByteArrayFrom: ", e);
                    bgy.b(byteArrayOutputStream);
                    return null;
                }
            } catch (Throwable th) {
                th = th;
                bgy.b(null);
                throw th;
            }
        } catch (IOException e2) {
            e = e2;
            byteArrayOutputStream = null;
        } catch (Throwable th2) {
            th = th2;
            bgy.b(null);
            throw th;
        }
    }

    public static void d(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[4096];
        while (true) {
            int read = inputStream.read(bArr);
            if (read == -1) {
                return;
            } else {
                outputStream.write(bArr, 0, read);
            }
        }
    }
}
