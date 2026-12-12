package com.umeng.commonsdk.internal.utils;

import android.os.Process;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;

/* compiled from: ProcessUtil.java */
/* loaded from: classes2.dex */
public class g {
    private static final String a = "\n";
    private static final byte[] b = "\nexit\n".getBytes();
    private static byte[] c = new byte[32];

    /* JADX WARN: Code restructure failed: missing block: B:32:0x0061, code lost:
    
        if (r9 != null) goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0063, code lost:
    
        c(r9);
        r7 = r7;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00dc, code lost:
    
        if (r7 != null) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00de, code lost:
    
        return null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x00e3, code lost:
    
        return r7.toString();
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00d9, code lost:
    
        if (r9 != null) goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x00cc, code lost:
    
        if (r9 != null) goto L22;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v11, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v12, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v13, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v21, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v24 */
    /* JADX WARN: Type inference failed for: r2v25 */
    /* JADX WARN: Type inference failed for: r2v26 */
    /* JADX WARN: Type inference failed for: r2v27 */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v10, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r3v11, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v13 */
    /* JADX WARN: Type inference failed for: r3v15 */
    /* JADX WARN: Type inference failed for: r3v16 */
    /* JADX WARN: Type inference failed for: r3v17 */
    /* JADX WARN: Type inference failed for: r3v18, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r3v9, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r5v0 */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v11 */
    /* JADX WARN: Type inference failed for: r5v13 */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v15 */
    /* JADX WARN: Type inference failed for: r5v16, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3 */
    /* JADX WARN: Type inference failed for: r5v4 */
    /* JADX WARN: Type inference failed for: r5v5, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r5v6, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r5v7, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r5v9 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String a(String... strArr) {
        OutputStream outputStream;
        ?? r2;
        ?? r3;
        InputStreamReader inputStreamReader;
        ?? r5;
        Throwable th;
        Process process;
        OutputStream outputStream2;
        OutputStream outputStream3;
        OutputStream outputStream4;
        InputStreamReader inputStreamReader2;
        OutputStream outputStream5;
        InputStreamReader inputStreamReader3;
        OutputStream outputStream6;
        OutputStream outputStream7;
        InputStreamReader inputStreamReader4;
        OutputStream outputStream8;
        StringBuilder sb;
        InputStreamReader inputStreamReader5;
        OutputStream outputStream9;
        StringBuilder sb2;
        InputStreamReader inputStreamReader6;
        ?? r22;
        InputStreamReader inputStreamReader7;
        ?? r23;
        StringBuilder sb3;
        StringBuilder sb4;
        StringBuilder sb5;
        try {
            process = new ProcessBuilder(new String[0]).command(strArr).start();
            try {
                outputStream = process.getOutputStream();
            } catch (IOException unused) {
                outputStream = null;
                outputStream3 = outputStream;
                r3 = outputStream3;
                outputStream5 = outputStream3;
                inputStreamReader3 = r3;
                outputStream7 = outputStream5;
                r5 = inputStreamReader3;
                outputStream9 = outputStream7;
                inputStreamReader5 = inputStreamReader3;
                sb2 = r5;
                r23 = outputStream9;
                inputStreamReader7 = inputStreamReader5;
                a(outputStream, r3, r23, inputStreamReader7, r5);
                sb4 = sb2;
                sb3 = sb2;
            } catch (Exception unused2) {
                outputStream = null;
                outputStream2 = outputStream;
                r3 = outputStream2;
                outputStream4 = outputStream2;
                inputStreamReader2 = r3;
                outputStream6 = outputStream4;
                r5 = inputStreamReader2;
                outputStream8 = outputStream6;
                inputStreamReader4 = inputStreamReader2;
                sb = r5;
                r22 = outputStream8;
                inputStreamReader6 = inputStreamReader4;
                a(outputStream, r3, r22, inputStreamReader6, r5);
                sb4 = sb;
                sb3 = sb;
            } catch (Throwable th2) {
                r2 = 0;
                r3 = null;
                inputStreamReader = null;
                r5 = null;
                th = th2;
                outputStream = null;
            }
        } catch (IOException unused3) {
            process = null;
            outputStream = null;
        } catch (Exception unused4) {
            process = null;
            outputStream = null;
        } catch (Throwable th3) {
            outputStream = null;
            r2 = 0;
            r3 = null;
            inputStreamReader = null;
            r5 = null;
            th = th3;
            process = null;
        }
        try {
            r2 = process.getInputStream();
            try {
                r3 = process.getErrorStream();
                try {
                    outputStream.write(b);
                    outputStream.flush();
                    process.waitFor();
                    inputStreamReader = new InputStreamReader(r2);
                } catch (IOException unused5) {
                    inputStreamReader3 = null;
                    outputStream7 = r2;
                    r5 = inputStreamReader3;
                    outputStream9 = outputStream7;
                    inputStreamReader5 = inputStreamReader3;
                    sb2 = r5;
                    r23 = outputStream9;
                    inputStreamReader7 = inputStreamReader5;
                    a(outputStream, r3, r23, inputStreamReader7, r5);
                    sb4 = sb2;
                    sb3 = sb2;
                } catch (Exception unused6) {
                    inputStreamReader2 = null;
                    outputStream6 = r2;
                    r5 = inputStreamReader2;
                    outputStream8 = outputStream6;
                    inputStreamReader4 = inputStreamReader2;
                    sb = r5;
                    r22 = outputStream8;
                    inputStreamReader6 = inputStreamReader4;
                    a(outputStream, r3, r22, inputStreamReader6, r5);
                    sb4 = sb;
                    sb3 = sb;
                } catch (Throwable th4) {
                    r5 = null;
                    th = th4;
                    inputStreamReader = null;
                }
            } catch (IOException unused7) {
                r3 = null;
                outputStream5 = r2;
                inputStreamReader3 = r3;
                outputStream7 = outputStream5;
                r5 = inputStreamReader3;
                outputStream9 = outputStream7;
                inputStreamReader5 = inputStreamReader3;
                sb2 = r5;
                r23 = outputStream9;
                inputStreamReader7 = inputStreamReader5;
                a(outputStream, r3, r23, inputStreamReader7, r5);
                sb4 = sb2;
                sb3 = sb2;
            } catch (Exception unused8) {
                r3 = null;
                outputStream4 = r2;
                inputStreamReader2 = r3;
                outputStream6 = outputStream4;
                r5 = inputStreamReader2;
                outputStream8 = outputStream6;
                inputStreamReader4 = inputStreamReader2;
                sb = r5;
                r22 = outputStream8;
                inputStreamReader6 = inputStreamReader4;
                a(outputStream, r3, r22, inputStreamReader6, r5);
                sb4 = sb;
                sb3 = sb;
            } catch (Throwable th5) {
                inputStreamReader = null;
                r5 = null;
                th = th5;
                r3 = null;
            }
            try {
                r5 = new BufferedReader(inputStreamReader);
                try {
                    try {
                        String readLine = r5.readLine();
                        if (readLine != null) {
                            sb5 = new StringBuilder();
                            try {
                                sb5.append(readLine);
                                sb5.append(a);
                                while (true) {
                                    String readLine2 = r5.readLine();
                                    if (readLine2 == null) {
                                        break;
                                    }
                                    sb5.append(readLine2);
                                    sb5.append(a);
                                }
                            } catch (IOException unused9) {
                                r23 = r2;
                                inputStreamReader7 = inputStreamReader;
                                sb2 = sb5;
                                a(outputStream, r3, r23, inputStreamReader7, r5);
                                sb4 = sb2;
                                sb3 = sb2;
                            } catch (Exception unused10) {
                                r22 = r2;
                                inputStreamReader6 = inputStreamReader;
                                sb = sb5;
                                a(outputStream, r3, r22, inputStreamReader6, r5);
                                sb4 = sb;
                                sb3 = sb;
                            }
                        } else {
                            sb5 = null;
                        }
                        do {
                        } while (r3.read(c) > 0);
                        a(outputStream, r3, r2, inputStreamReader, r5);
                        sb4 = sb5;
                        sb3 = sb5;
                    } catch (Throwable th6) {
                        th = th6;
                        a(outputStream, r3, r2, inputStreamReader, r5);
                        if (process != null) {
                            c(process);
                        }
                        throw th;
                    }
                } catch (IOException unused11) {
                    sb2 = null;
                    r23 = r2;
                    inputStreamReader7 = inputStreamReader;
                } catch (Exception unused12) {
                    sb = null;
                    r22 = r2;
                    inputStreamReader6 = inputStreamReader;
                }
            } catch (IOException unused13) {
                r5 = null;
                outputStream9 = r2;
                inputStreamReader5 = inputStreamReader;
                sb2 = r5;
                r23 = outputStream9;
                inputStreamReader7 = inputStreamReader5;
                a(outputStream, r3, r23, inputStreamReader7, r5);
                sb4 = sb2;
                sb3 = sb2;
            } catch (Exception unused14) {
                r5 = null;
                outputStream8 = r2;
                inputStreamReader4 = inputStreamReader;
                sb = r5;
                r22 = outputStream8;
                inputStreamReader6 = inputStreamReader4;
                a(outputStream, r3, r22, inputStreamReader6, r5);
                sb4 = sb;
                sb3 = sb;
            } catch (Throwable th7) {
                r5 = null;
                th = th7;
            }
        } catch (IOException unused15) {
            outputStream3 = null;
            r3 = outputStream3;
            outputStream5 = outputStream3;
            inputStreamReader3 = r3;
            outputStream7 = outputStream5;
            r5 = inputStreamReader3;
            outputStream9 = outputStream7;
            inputStreamReader5 = inputStreamReader3;
            sb2 = r5;
            r23 = outputStream9;
            inputStreamReader7 = inputStreamReader5;
            a(outputStream, r3, r23, inputStreamReader7, r5);
            sb4 = sb2;
            sb3 = sb2;
        } catch (Exception unused16) {
            outputStream2 = null;
            r3 = outputStream2;
            outputStream4 = outputStream2;
            inputStreamReader2 = r3;
            outputStream6 = outputStream4;
            r5 = inputStreamReader2;
            outputStream8 = outputStream6;
            inputStreamReader4 = inputStreamReader2;
            sb = r5;
            r22 = outputStream8;
            inputStreamReader6 = inputStreamReader4;
            a(outputStream, r3, r22, inputStreamReader6, r5);
            sb4 = sb;
            sb3 = sb;
        } catch (Throwable th8) {
            r3 = null;
            inputStreamReader = null;
            r5 = null;
            th = th8;
            r2 = 0;
        }
    }

    private static void a(OutputStream outputStream, InputStream inputStream, InputStream inputStream2, InputStreamReader inputStreamReader, BufferedReader bufferedReader) {
        if (outputStream != null) {
            try {
                outputStream.close();
            } catch (IOException unused) {
            }
        }
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException unused2) {
            }
        }
        if (inputStream2 != null) {
            try {
                inputStream2.close();
            } catch (IOException unused3) {
            }
        }
        if (inputStreamReader != null) {
            try {
                inputStreamReader.close();
            } catch (IOException unused4) {
            }
        }
        if (bufferedReader != null) {
            try {
                bufferedReader.close();
            } catch (IOException unused5) {
            }
        }
    }

    private static void a(Process process) {
        int b2 = b(process);
        if (b2 != 0) {
            try {
                try {
                    Process.killProcess(b2);
                } catch (Exception unused) {
                }
            } catch (Exception unused2) {
                process.destroy();
            }
        }
    }

    private static int b(Process process) {
        String obj = process.toString();
        try {
            return Integer.parseInt(obj.substring(obj.indexOf("=") + 1, obj.indexOf("]")));
        } catch (Exception unused) {
            return 0;
        }
    }

    private static void c(Process process) {
        if (process != null) {
            try {
                if (process.exitValue() != 0) {
                    a(process);
                }
            } catch (IllegalThreadStateException unused) {
                a(process);
            }
        }
    }
}
