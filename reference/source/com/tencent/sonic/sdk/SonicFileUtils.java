package com.tencent.sonic.sdk;

import android.text.TextUtils;
import com.tencent.sonic.sdk.SonicDataHelper;
import com.tencent.sonic.sdk.SonicResourceDataHelper;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* loaded from: classes2.dex */
public class SonicFileUtils {
    private static final String DATA_EXT = ".data";
    private static final String HEADER_EXT = ".header";
    private static final String HTML_EXT = ".html";
    private static final String TAG = "SonicSdk_SonicFileUtils";
    private static final String TEMPLATE_EXT = ".tpl";
    private static final double THRESHOLD_OF_CACHE_MAX_PERCENT = 0.8d;
    private static final double THRESHOLD_OF_CACHE_MIN_PERCENT = 0.25d;

    static String getSonicCacheDirPath() {
        String absolutePath = SonicEngine.getInstance().getRuntime().getSonicCacheDir().getAbsolutePath();
        if (absolutePath.endsWith(File.separator)) {
            return absolutePath;
        }
        return absolutePath + File.separator;
    }

    static String getSonicResourceCachePath() {
        String absolutePath = SonicEngine.getInstance().getRuntime().getSonicResourceCacheDir().getAbsolutePath();
        if (absolutePath.endsWith(File.separator)) {
            return absolutePath;
        }
        return absolutePath + File.separator;
    }

    static String getSonicTemplatePath(String str) {
        return getSonicCacheDirPath() + str + TEMPLATE_EXT;
    }

    static String getSonicDataPath(String str) {
        return getSonicCacheDirPath() + str + DATA_EXT;
    }

    static String getSonicHeaderPath(String str) {
        return getSonicCacheDirPath() + str + HEADER_EXT;
    }

    static String getSonicHtmlPath(String str) {
        return getSonicCacheDirPath() + str + HTML_EXT;
    }

    public static String getSonicResourcePath(String str) {
        return getSonicResourceCachePath() + str;
    }

    public static String getSonicResourceHeaderPath(String str) {
        return getSonicResourceCachePath() + str + HEADER_EXT;
    }

    static boolean deleteSonicFiles(String str) {
        File file = new File(getSonicHtmlPath(str));
        boolean delete = file.exists() ? file.delete() : true;
        File file2 = new File(getSonicTemplatePath(str));
        if (file2.exists()) {
            delete &= file2.delete();
        }
        File file3 = new File(getSonicDataPath(str));
        if (file3.exists()) {
            delete &= file3.delete();
        }
        File file4 = new File(getSonicHeaderPath(str));
        return file4.exists() ? delete & file4.delete() : delete;
    }

    static boolean deleteResourceFiles(String str) {
        File file = new File(getSonicResourcePath(str));
        boolean delete = file.exists() ? file.delete() : true;
        File file2 = new File(getSonicHeaderPath(str));
        return file2.exists() ? delete & file2.delete() : delete;
    }

    static boolean verifyData(String str, String str2) {
        return (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || !str2.equals(SonicUtils.getSHA1(str))) ? false : true;
    }

    public static boolean verifyData(byte[] bArr, String str) {
        return (bArr == null || TextUtils.isEmpty(str) || !str.equals(SonicUtils.getSHA1(bArr))) ? false : true;
    }

    static String readFile(File file) {
        InputStreamReader inputStreamReader;
        Throwable th;
        BufferedInputStream bufferedInputStream;
        InputStreamReader inputStreamReader2;
        String str;
        StringBuilder sb;
        String str2 = null;
        if (file == null || !file.exists() || !file.canRead()) {
            return null;
        }
        try {
            try {
                bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            inputStreamReader = null;
            th = th3;
            bufferedInputStream = null;
        }
        try {
            inputStreamReader2 = new InputStreamReader(bufferedInputStream);
            try {
                int length = (int) file.length();
                if (length > 12288) {
                    char[] cArr = new char[4096];
                    StringBuilder sb2 = new StringBuilder(12288);
                    while (true) {
                        int read = inputStreamReader2.read(cArr);
                        if (-1 == read) {
                            break;
                        }
                        sb2.append(cArr, 0, read);
                    }
                    str2 = sb2.toString();
                } else {
                    char[] cArr2 = new char[length];
                    str2 = new String(cArr2, 0, inputStreamReader2.read(cArr2));
                }
                try {
                    bufferedInputStream.close();
                } catch (Exception e) {
                    SonicUtils.log(TAG, 6, "readFile close error:(" + file.getName() + ") " + e.getMessage());
                }
            } catch (Throwable th4) {
                th = th4;
                SonicUtils.log(TAG, 6, "readFile error:(" + file.getName() + ") " + th.getMessage());
                if (bufferedInputStream != null) {
                    try {
                        bufferedInputStream.close();
                    } catch (Exception e2) {
                        SonicUtils.log(TAG, 6, "readFile close error:(" + file.getName() + ") " + e2.getMessage());
                    }
                }
                if (inputStreamReader2 != null) {
                    try {
                        inputStreamReader2.close();
                    } catch (Exception e3) {
                        e = e3;
                        str = TAG;
                        sb = new StringBuilder();
                        sb.append("readFile close error:(");
                        sb.append(file.getName());
                        sb.append(") ");
                        sb.append(e.getMessage());
                        SonicUtils.log(str, 6, sb.toString());
                        return str2;
                    }
                }
                return str2;
            }
            try {
                inputStreamReader2.close();
            } catch (Exception e4) {
                e = e4;
                str = TAG;
                sb = new StringBuilder();
                sb.append("readFile close error:(");
                sb.append(file.getName());
                sb.append(") ");
                sb.append(e.getMessage());
                SonicUtils.log(str, 6, sb.toString());
                return str2;
            }
        } catch (Throwable th5) {
            inputStreamReader = null;
            th = th5;
            if (bufferedInputStream != null) {
                try {
                    bufferedInputStream.close();
                } catch (Exception e5) {
                    SonicUtils.log(TAG, 6, "readFile close error:(" + file.getName() + ") " + e5.getMessage());
                }
            }
            if (inputStreamReader != null) {
                try {
                    inputStreamReader.close();
                    throw th;
                } catch (Exception e6) {
                    SonicUtils.log(TAG, 6, "readFile close error:(" + file.getName() + ") " + e6.getMessage());
                    throw th;
                }
            }
            throw th;
        }
        return str2;
    }

    public static byte[] readFileToBytes(File file) {
        byte[] bArr;
        BufferedInputStream bufferedInputStream;
        byte[] bArr2;
        BufferedInputStream bufferedInputStream2 = null;
        if (file == null || !file.exists() || !file.canRead()) {
            return null;
        }
        try {
            try {
                bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            } catch (Throwable th) {
                th = th;
            }
            try {
                try {
                    int length = (int) file.length();
                    if (length > 12288) {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        byte[] bArr3 = new byte[4096];
                        while (true) {
                            int read = bufferedInputStream.read(bArr3);
                            if (read == -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr3, 0, read);
                        }
                        bArr2 = byteArrayOutputStream.toByteArray();
                    } else {
                        bArr2 = new byte[length];
                        try {
                            bufferedInputStream.read(bArr2);
                        } catch (Throwable th2) {
                            th = th2;
                            bufferedInputStream2 = bufferedInputStream;
                            bArr = bArr2;
                            SonicUtils.log(TAG, 6, "readFile error:(" + file.getName() + ") " + th.getMessage());
                            if (bufferedInputStream2 == null) {
                                return bArr;
                            }
                            try {
                                bufferedInputStream2.close();
                                return bArr;
                            } catch (Exception e) {
                                SonicUtils.log(TAG, 6, "readFile close error:(" + file.getName() + ") " + e.getMessage());
                                return bArr;
                            }
                        }
                    }
                    try {
                        bufferedInputStream.close();
                    } catch (Exception e2) {
                        SonicUtils.log(TAG, 6, "readFile close error:(" + file.getName() + ") " + e2.getMessage());
                    }
                    return bArr2;
                } catch (Throwable th3) {
                    th = th3;
                    bArr = null;
                    bufferedInputStream2 = bufferedInputStream;
                }
            } catch (Throwable th4) {
                th = th4;
                bufferedInputStream2 = bufferedInputStream;
                if (bufferedInputStream2 != null) {
                    try {
                        bufferedInputStream2.close();
                    } catch (Exception e3) {
                        SonicUtils.log(TAG, 6, "readFile close error:(" + file.getName() + ") " + e3.getMessage());
                    }
                }
                throw th;
            }
        } catch (Throwable th5) {
            th = th5;
            bArr = null;
        }
    }

    static boolean writeFile(String str, String str2) {
        return writeFile(str.getBytes(), str2);
    }

    static boolean writeFile(byte[] bArr, String str) {
        File file = new File(str);
        FileOutputStream fileOutputStream = null;
        try {
            try {
                if (!file.exists() && !file.createNewFile()) {
                    return false;
                }
                FileOutputStream fileOutputStream2 = new FileOutputStream(file);
                try {
                    fileOutputStream2.write(bArr);
                    fileOutputStream2.flush();
                    try {
                        fileOutputStream2.close();
                    } catch (Throwable th) {
                        SonicUtils.log(TAG, 6, "writeFile close error:(" + str + ") " + th.getMessage());
                    }
                    return true;
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = fileOutputStream2;
                    if (fileOutputStream != null) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th3) {
                            SonicUtils.log(TAG, 6, "writeFile close error:(" + str + ") " + th3.getMessage());
                        }
                    }
                    throw th;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (Throwable th5) {
            th = th5;
        }
    }

    static boolean deleteAllChildFiles(File file) {
        File[] listFiles;
        boolean z = true;
        if (file == null || !file.exists()) {
            return true;
        }
        if (file.isFile()) {
            return file.delete();
        }
        if (!file.isDirectory() || (listFiles = file.listFiles()) == null) {
            return true;
        }
        for (File file2 : listFiles) {
            z &= deleteAllChildFiles(file2);
        }
        return z;
    }

    static void checkAndTrimCache() {
        HashMap hashMap = new HashMap();
        long currentTimeMillis = System.currentTimeMillis();
        long calcCacheSize = calcCacheSize(getSonicCacheDirPath(), hashMap);
        double d = calcCacheSize;
        double d2 = SonicEngine.getInstance().getConfig().SONIC_CACHE_MAX_SIZE;
        Double.isNaN(d2);
        if (d > THRESHOLD_OF_CACHE_MAX_PERCENT * d2) {
            SonicUtils.log(TAG, 4, "now try clear cache, current cache size: " + ((calcCacheSize / 1024) / 1024) + "m");
            List<SonicDataHelper.SessionData> allSessionByHitCount = SonicDataHelper.getAllSessionByHitCount();
            for (int i = 0; i < allSessionByHitCount.size(); i++) {
                List list = (List) hashMap.get(allSessionByHitCount.get(i).sessionId);
                if (list != null && list.size() > 0) {
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        File file = new File((String) it.next());
                        if (file.isFile() && file.exists()) {
                            String name = file.getName();
                            long length = file.length();
                            if (file.delete()) {
                                calcCacheSize -= length;
                                SonicDataHelper.removeSessionData(name);
                                SonicUtils.log(TAG, 4, "delete " + file.getAbsolutePath());
                            }
                        }
                    }
                }
                double d3 = calcCacheSize;
                Double.isNaN(d2);
                if (d3 <= THRESHOLD_OF_CACHE_MIN_PERCENT * d2) {
                    break;
                }
            }
            SonicUtils.log(TAG, 4, "checkAndTrimCache: finish , cost " + (System.currentTimeMillis() - currentTimeMillis) + "ms.");
        }
    }

    static void checkAndTrimResourceCache() {
        HashMap hashMap = new HashMap();
        long currentTimeMillis = System.currentTimeMillis();
        long calcCacheSize = calcCacheSize(getSonicCacheDirPath(), hashMap);
        double d = calcCacheSize;
        double d2 = SonicEngine.getInstance().getConfig().SONIC_RESOURCE_CACHE_MAX_SIZE;
        Double.isNaN(d2);
        if (d > THRESHOLD_OF_CACHE_MAX_PERCENT * d2) {
            SonicUtils.log(TAG, 4, "now try clear cache, current cache size: " + ((calcCacheSize / 1024) / 1024) + "m");
            List<SonicResourceDataHelper.ResourceData> allResourceData = SonicResourceDataHelper.getAllResourceData();
            for (int i = 0; i < allResourceData.size(); i++) {
                List list = (List) hashMap.get(allResourceData.get(i).resourceId);
                if (list != null && list.size() > 0) {
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        File file = new File((String) it.next());
                        if (file.isFile() && file.exists()) {
                            String name = file.getName();
                            long length = file.length();
                            if (file.delete()) {
                                calcCacheSize -= length;
                                SonicResourceDataHelper.removeResourceData(name);
                                SonicUtils.log(TAG, 4, "delete " + file.getAbsolutePath());
                            }
                        }
                    }
                }
                double d3 = calcCacheSize;
                Double.isNaN(d2);
                if (d3 <= THRESHOLD_OF_CACHE_MIN_PERCENT * d2) {
                    break;
                }
            }
            SonicUtils.log(TAG, 4, "checkAndTrimCache: finish , cost " + (System.currentTimeMillis() - currentTimeMillis) + "ms.");
        }
    }

    private static long calcCacheSize(String str, Map<String, List<String>> map) {
        File[] listFiles;
        File file = new File(str);
        long j = 0;
        if (!file.exists() || !file.isDirectory() || (listFiles = file.listFiles()) == null || listFiles.length <= 0) {
            return 0L;
        }
        for (File file2 : listFiles) {
            j += file2.length();
            String name = file2.getName();
            List<String> list = map.get(name);
            if (list == null) {
                list = new ArrayList<>();
            }
            list.add(file2.getAbsolutePath());
            map.put(name, list);
        }
        return j;
    }

    static String convertHeadersToString(Map<String, List<String>> map) {
        if (map == null || map.size() <= 0) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, List<String>> entry : map.entrySet()) {
            String key = entry.getKey();
            if (!TextUtils.isEmpty(key)) {
                for (String str : entry.getValue()) {
                    if (!TextUtils.isEmpty(str)) {
                        sb.append(key);
                        sb.append(" : ");
                        sb.append(str);
                        sb.append("\r\n");
                    }
                }
            }
        }
        return sb.toString();
    }

    public static Map<String, List<String>> getHeaderFromLocalCache(String str) {
        HashMap hashMap = new HashMap();
        File file = new File(str);
        if (file.exists()) {
            String readFile = readFile(file);
            if (!TextUtils.isEmpty(readFile)) {
                String[] split = readFile.split("\r\n");
                if (split.length > 0) {
                    for (String str2 : split) {
                        String[] split2 = str2.split(" : ");
                        if (split2.length == 2) {
                            String trim = split2[0].trim();
                            List list = (List) hashMap.get(trim.toLowerCase());
                            if (list == null) {
                                list = new ArrayList(1);
                                hashMap.put(trim.toLowerCase(), list);
                            }
                            list.add(split2[1].trim());
                        }
                    }
                }
            }
        }
        return hashMap;
    }
}
