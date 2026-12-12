package com.tencent.bugly.crashreport.crash.anr;

import com.tencent.bugly.proguard.an;
import def.bgs;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class TraceFileHelper {

    /* compiled from: BUGLY */
    public static class a {
        public long a;
        public String b;
        public long c;
        public Map<String, String[]> d;
    }

    /* compiled from: BUGLY */
    public interface b {
        boolean a(long j);

        boolean a(long j, long j2, String str);

        boolean a(String str, int i, String str2, String str3, boolean z);

        boolean a(String str, long j, long j2);
    }

    public static a readTargetDumpInfo(String str, String str2, final boolean z) {
        if (str == null || str2 == null) {
            return null;
        }
        final a aVar = new a();
        readTraceFile(str2, new b() { // from class: com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.1
            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(String str3, long j, long j2) {
                return true;
            }

            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(String str3, int i, String str4, String str5, boolean z2) {
                an.c("new thread %s", str3);
                if (a.this.a <= 0 || a.this.c <= 0 || a.this.b == null) {
                    return true;
                }
                if (a.this.d == null) {
                    a.this.d = new HashMap();
                }
                a.this.d.put(str3, new String[]{str4, str5, "" + i});
                return true;
            }

            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(long j, long j2, String str3) {
                an.c("new process %s", str3);
                if (!str3.equals(str3)) {
                    return true;
                }
                a.this.a = j;
                a.this.b = str3;
                a.this.c = j2;
                return z;
            }

            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(long j) {
                an.c("process end %d", Long.valueOf(j));
                return a.this.a <= 0 || a.this.c <= 0 || a.this.b == null;
            }
        });
        if (aVar.a <= 0 || aVar.c <= 0 || aVar.b == null) {
            return null;
        }
        return aVar;
    }

    public static a readFirstDumpInfo(String str, final boolean z) {
        if (str == null) {
            an.e("path:%s", str);
            return null;
        }
        final a aVar = new a();
        readTraceFile(str, new b() { // from class: com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.2
            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(String str2, long j, long j2) {
                return true;
            }

            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(String str2, int i, String str3, String str4, boolean z2) {
                an.c("new thread %s", str2);
                if (a.this.d == null) {
                    a.this.d = new HashMap();
                }
                a.this.d.put(str2, new String[]{str3, str4, "" + i});
                return true;
            }

            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(long j, long j2, String str2) {
                an.c("new process %s", str2);
                a.this.a = j;
                a.this.b = str2;
                a.this.c = j2;
                return z;
            }

            @Override // com.tencent.bugly.crashreport.crash.anr.TraceFileHelper.b
            public boolean a(long j) {
                an.c("process end %d", Long.valueOf(j));
                return false;
            }
        });
        if (aVar.a > 0 && aVar.c > 0 && aVar.b != null) {
            return aVar;
        }
        an.e("first dump error %s", aVar.a + " " + aVar.c + " " + aVar.b);
        return null;
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x0146, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x014c, code lost:
    
        if (com.tencent.bugly.proguard.an.a(r0) == false) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x014e, code lost:
    
        r0.printStackTrace();
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x0151, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:?, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void readTraceFile(String str, b bVar) {
        BufferedReader bufferedReader;
        IOException iOException;
        String substring;
        boolean contains;
        String group;
        if (str == null || bVar == null) {
            return;
        }
        File file = new File(str);
        if (file.exists() && bVar.a(str, file.lastModified(), file.length())) {
            BufferedReader bufferedReader2 = null;
            try {
                try {
                    bufferedReader = new BufferedReader(new FileReader(file));
                } catch (Exception e) {
                    e = e;
                }
            } catch (Throwable th) {
                th = th;
                bufferedReader = bufferedReader2;
            }
            try {
                Pattern compile = Pattern.compile("-{5}\\spid\\s\\d+\\sat\\s\\d+-\\d+-\\d+\\s\\d{2}:\\d{2}:\\d{2}\\s-{5}");
                Pattern compile2 = Pattern.compile("-{5}\\send\\s\\d+\\s-{5}");
                Pattern compile3 = Pattern.compile("Cmd\\sline:\\s(\\S+)");
                Pattern compile4 = Pattern.compile("\".+\"\\s(daemon\\s){0,1}prio=\\d+\\stid=\\d+\\s.*");
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat(bgs.cSY, Locale.US);
                while (true) {
                    Object[] a2 = a(bufferedReader, compile);
                    if (a2 == null) {
                        try {
                            bufferedReader.close();
                            return;
                        } catch (IOException e2) {
                            iOException = e2;
                            if (an.a(iOException)) {
                                return;
                            }
                            iOException.printStackTrace();
                        }
                    }
                    String[] split = a2[1].toString().split("\\s");
                    long parseLong = Long.parseLong(split[2]);
                    long time = simpleDateFormat.parse(split[4] + " " + split[5]).getTime();
                    Object[] a3 = a(bufferedReader, compile3);
                    if (a3 == null) {
                        try {
                            bufferedReader.close();
                            return;
                        } catch (IOException e3) {
                            if (an.a(e3)) {
                                return;
                            }
                            e3.printStackTrace();
                            return;
                        }
                    }
                    Matcher matcher = compile3.matcher(a3[1].toString());
                    matcher.find();
                    matcher.group(1);
                    if (!bVar.a(parseLong, time, matcher.group(1))) {
                        try {
                            bufferedReader.close();
                            return;
                        } catch (IOException e4) {
                            if (an.a(e4)) {
                                return;
                            }
                            e4.printStackTrace();
                            return;
                        }
                    }
                    do {
                        Object[] a4 = a(bufferedReader, compile4, compile2);
                        if (a4 == null) {
                            break;
                        }
                        if (a4[0] == compile4) {
                            String obj = a4[1].toString();
                            Matcher matcher2 = Pattern.compile("\".+\"").matcher(obj);
                            matcher2.find();
                            String group2 = matcher2.group();
                            substring = group2.substring(1, group2.length() - 1);
                            contains = obj.contains("NATIVE");
                            Matcher matcher3 = Pattern.compile("tid=\\d+").matcher(obj);
                            matcher3.find();
                            group = matcher3.group();
                        } else if (!bVar.a(Long.parseLong(a4[1].toString().split("\\s")[2]))) {
                            try {
                                bufferedReader.close();
                                return;
                            } catch (IOException e5) {
                                if (an.a(e5)) {
                                    return;
                                }
                                e5.printStackTrace();
                                return;
                            }
                        }
                    } while (bVar.a(substring, Integer.parseInt(group.substring(group.indexOf("=") + 1)), a(bufferedReader), b(bufferedReader), contains));
                    bufferedReader.close();
                    return;
                }
            } catch (Exception e6) {
                e = e6;
                bufferedReader2 = bufferedReader;
                if (!an.a(e)) {
                    e.printStackTrace();
                }
                an.d("trace open fail:%s : %s", e.getClass().getName(), "" + e.getMessage());
                if (bufferedReader2 != null) {
                    try {
                        bufferedReader2.close();
                    } catch (IOException e7) {
                        iOException = e7;
                        if (an.a(iOException)) {
                            return;
                        }
                        iOException.printStackTrace();
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                Throwable th3 = th;
                if (bufferedReader == null) {
                    throw th3;
                }
                try {
                    bufferedReader.close();
                    throw th3;
                } catch (IOException e8) {
                    if (an.a(e8)) {
                        throw th3;
                    }
                    e8.printStackTrace();
                    throw th3;
                }
            }
        }
    }

    protected static Object[] a(BufferedReader bufferedReader, Pattern... patternArr) throws IOException {
        if (bufferedReader == null || patternArr == null) {
            return null;
        }
        while (true) {
            String readLine = bufferedReader.readLine();
            if (readLine == null) {
                return null;
            }
            for (Pattern pattern : patternArr) {
                if (pattern.matcher(readLine).matches()) {
                    return new Object[]{pattern, readLine};
                }
            }
        }
    }

    protected static String a(BufferedReader bufferedReader) throws IOException {
        StringBuffer stringBuffer = new StringBuffer();
        for (int i = 0; i < 3; i++) {
            String readLine = bufferedReader.readLine();
            if (readLine == null) {
                return null;
            }
            stringBuffer.append(readLine + "\n");
        }
        return stringBuffer.toString();
    }

    protected static String b(BufferedReader bufferedReader) throws IOException {
        StringBuffer stringBuffer = new StringBuffer();
        while (true) {
            String readLine = bufferedReader.readLine();
            if (readLine == null || readLine.trim().length() <= 0) {
                break;
            }
            stringBuffer.append(readLine + "\n");
        }
        return stringBuffer.toString();
    }
}
