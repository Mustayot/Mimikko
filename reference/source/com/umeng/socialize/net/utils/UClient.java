package com.umeng.socialize.net.utils;

import android.net.Uri;
import android.text.TextUtils;
import com.alibaba.sdk.android.oss.common.OSSConstants;
import com.alipay.sdk.cons.b;
import com.umeng.socialize.Config;
import com.umeng.socialize.net.utils.URequest;
import com.umeng.socialize.utils.SLog;
import com.umeng.socialize.utils.UmengText;
import def.bkh;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;
import java.util.zip.GZIPInputStream;
import java.util.zip.Inflater;
import java.util.zip.InflaterInputStream;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class UClient {
    private static final String END = "\r\n";
    private static final String TAG = "UClient";

    public <T extends UResponse> T execute(URequest uRequest, Class<T> cls) {
        ResponseObj httpPostRequest;
        uRequest.onPrepareRequest();
        String trim = uRequest.getHttpMethod().trim();
        verifyMethod(trim);
        if (URequest.GET.equals(trim)) {
            httpPostRequest = httpGetRequest(uRequest);
        } else {
            httpPostRequest = URequest.POST.equals(trim) ? httpPostRequest(uRequest) : null;
        }
        return (T) createResponse(httpPostRequest, cls);
    }

    protected <T extends UResponse> T createResponse(ResponseObj responseObj, Class<T> cls) {
        if (responseObj == null) {
            return null;
        }
        try {
            return cls.getConstructor(Integer.class, JSONObject.class).newInstance(Integer.valueOf(responseObj.httpResponseCode), responseObj.jsonObject);
        } catch (Throwable th) {
            SLog.error(UmengText.NET.CREATE, th);
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0189  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0197  */
    /* JADX WARN: Type inference failed for: r1v1, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v11 */
    /* JADX WARN: Type inference failed for: r1v15 */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v22, types: [java.io.Closeable, java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r1v25 */
    /* JADX WARN: Type inference failed for: r1v26 */
    /* JADX WARN: Type inference failed for: r1v27 */
    /* JADX WARN: Type inference failed for: r1v28 */
    /* JADX WARN: Type inference failed for: r1v29 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v30 */
    /* JADX WARN: Type inference failed for: r1v4, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r4v7, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r7v0, types: [com.umeng.socialize.net.utils.UClient] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private ResponseObj httpPostRequest(URequest uRequest) {
        InputStream inputStream;
        HttpURLConnection httpURLConnection;
        String jSONObject = uRequest.toJson() == null ? "" : uRequest.toJson().toString();
        ?? uuid = UUID.randomUUID().toString();
        InputStream inputStream2 = null;
        try {
            httpURLConnection = openUrlConnection(uRequest);
            if (httpURLConnection == null) {
                closeQuietly(null);
                closeQuietly(null);
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            }
            try {
                try {
                    Map<String, Object> bodyPair = uRequest.getBodyPair();
                    try {
                        if (uRequest.mMimeType != null) {
                            String str = (String) bodyPair.get("data");
                            httpURLConnection.setRequestProperty("Content-Type", uRequest.mMimeType.toString());
                            OutputStream outputStream = httpURLConnection.getOutputStream();
                            uuid = outputStream;
                            if (!TextUtils.isEmpty(str)) {
                                outputStream.write(str.getBytes());
                                uuid = outputStream;
                            }
                        } else if (uRequest.postStyle == URequest.PostStyle.APPLICATION) {
                            httpURLConnection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
                            Uri.Builder builder = new Uri.Builder();
                            for (String str2 : bodyPair.keySet()) {
                                try {
                                    builder.appendQueryParameter(str2, bodyPair.get(str2).toString());
                                } catch (Throwable th) {
                                    SLog.error(th);
                                }
                            }
                            String encodedQuery = builder.build().getEncodedQuery();
                            DataOutputStream dataOutputStream = new DataOutputStream(httpURLConnection.getOutputStream());
                            uuid = dataOutputStream;
                            if (!TextUtils.isEmpty(encodedQuery)) {
                                dataOutputStream.write(encodedQuery.getBytes());
                                uuid = dataOutputStream;
                            }
                        } else if ((bodyPair == null || bodyPair.size() <= 0) && uRequest.postStyle != URequest.PostStyle.MULTIPART) {
                            httpURLConnection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
                            Uri.Builder builder2 = new Uri.Builder();
                            builder2.appendQueryParameter("content", jSONObject);
                            String encodedQuery2 = builder2.build().getEncodedQuery();
                            DataOutputStream dataOutputStream2 = new DataOutputStream(httpURLConnection.getOutputStream());
                            uuid = dataOutputStream2;
                            if (!TextUtils.isEmpty(encodedQuery2)) {
                                dataOutputStream2.write(encodedQuery2.getBytes());
                                uuid = dataOutputStream2;
                            }
                        } else {
                            httpURLConnection.setRequestProperty("Content-Type", "multipart/form-data; boundary=" + uuid);
                            OutputStream outputStream2 = httpURLConnection.getOutputStream();
                            try {
                                addBodyParams(uRequest, outputStream2, uuid);
                                uuid = outputStream2;
                            } catch (Throwable th2) {
                                th = th2;
                                uuid = outputStream2;
                                inputStream = null;
                                SLog.error(UmengText.NET.PARSEERROR, th);
                                closeQuietly(inputStream);
                                closeQuietly(uuid);
                                if (httpURLConnection != null) {
                                }
                                return null;
                            }
                        }
                        uuid.flush();
                        int responseCode = httpURLConnection.getResponseCode();
                        ResponseObj responseObj = new ResponseObj();
                        responseObj.httpResponseCode = responseCode;
                        if (responseCode != 200) {
                            closeQuietly(null);
                            closeQuietly(uuid);
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            return null;
                        }
                        inputStream = httpURLConnection.getInputStream();
                        try {
                            try {
                                JSONObject parseResult = parseResult(uRequest, httpURLConnection.getRequestMethod(), httpURLConnection.getContentEncoding(), inputStream);
                                SLog.debug(UmengText.NET.POSTJSON + parseResult);
                                responseObj.jsonObject = parseResult;
                                closeQuietly(inputStream);
                                closeQuietly(uuid);
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                }
                                return responseObj;
                            } catch (Throwable th3) {
                                th = th3;
                                SLog.error(UmengText.NET.PARSEERROR, th);
                                closeQuietly(inputStream);
                                closeQuietly(uuid);
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                }
                                return null;
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            inputStream2 = inputStream;
                            closeQuietly(inputStream2);
                            closeQuietly(uuid);
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            throw th;
                        }
                    } catch (Throwable th5) {
                        th = th5;
                    }
                } catch (Throwable th6) {
                    th = th6;
                    inputStream = null;
                    uuid = 0;
                }
            } catch (Throwable th7) {
                th = th7;
                uuid = 0;
            }
        } catch (Throwable th8) {
            th = th8;
            inputStream = null;
            uuid = 0;
            httpURLConnection = null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x006b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private ResponseObj httpGetRequest(URequest uRequest) {
        HttpURLConnection httpURLConnection;
        InputStream inputStream;
        try {
            httpURLConnection = openUrlConnection(uRequest);
            if (httpURLConnection == null) {
                closeQuietly(null);
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            }
            try {
                int responseCode = httpURLConnection.getResponseCode();
                ResponseObj responseObj = new ResponseObj();
                responseObj.httpResponseCode = responseCode;
                if (responseCode != 200) {
                    closeQuietly(null);
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                inputStream = httpURLConnection.getInputStream();
                try {
                    try {
                        responseObj.jsonObject = parseResult(uRequest, httpURLConnection.getRequestMethod(), httpURLConnection.getContentEncoding(), inputStream);
                        SLog.debug(UmengText.NET.JSONRESULT);
                        closeQuietly(inputStream);
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        return responseObj;
                    } catch (Throwable th) {
                        th = th;
                        SLog.error(UmengText.NET.PARSEERROR, th);
                        closeQuietly(inputStream);
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        return null;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    closeQuietly(inputStream);
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                inputStream = null;
                closeQuietly(inputStream);
                if (httpURLConnection != null) {
                }
                throw th;
            }
        } catch (Throwable th4) {
            th = th4;
            httpURLConnection = null;
            inputStream = null;
        }
    }

    private HttpURLConnection openUrlConnection(URequest uRequest) throws IOException {
        String str;
        HttpURLConnection httpURLConnection;
        String trim = uRequest.getHttpMethod().trim();
        if (URequest.GET.equals(trim)) {
            str = uRequest.toGetUrl();
        } else {
            str = URequest.POST.equals(trim) ? uRequest.mBaseUrl : null;
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        URL url = new URL(str);
        if (b.a.equals(url.getProtocol())) {
            httpURLConnection = (HttpsURLConnection) url.openConnection();
        } else {
            httpURLConnection = (HttpURLConnection) url.openConnection();
        }
        httpURLConnection.setConnectTimeout(Config.connectionTimeOut);
        httpURLConnection.setReadTimeout(Config.readSocketTimeOut);
        httpURLConnection.setRequestMethod(trim);
        if (URequest.GET.equals(trim)) {
            httpURLConnection.setRequestProperty("Accept-Encoding", "gzip");
            if (uRequest.mHeaders != null && uRequest.mHeaders.size() > 0) {
                for (String str2 : uRequest.mHeaders.keySet()) {
                    httpURLConnection.setRequestProperty(str2, uRequest.mHeaders.get(str2));
                }
            }
        } else if (URequest.POST.equals(trim)) {
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setDoInput(true);
        }
        return httpURLConnection;
    }

    private void verifyMethod(String str) {
        if (TextUtils.isEmpty(str) || URequest.GET.equals(str.trim()) == URequest.POST.equals(str.trim())) {
            throw new RuntimeException(UmengText.netMethodError(str));
        }
    }

    private void addBodyParams(URequest uRequest, OutputStream outputStream, String str) throws IOException {
        boolean z;
        StringBuilder sb = new StringBuilder();
        Map<String, Object> bodyPair = uRequest.getBodyPair();
        for (String str2 : bodyPair.keySet()) {
            if (bodyPair.get(str2) != null) {
                addFormField(sb, str2, bodyPair.get(str2).toString(), str);
            }
        }
        if (sb.length() > 0) {
            DataOutputStream dataOutputStream = new DataOutputStream(outputStream);
            dataOutputStream.write(sb.toString().getBytes());
            outputStream = dataOutputStream;
            z = true;
        } else {
            z = false;
        }
        Map<String, URequest.FilePair> filePair = uRequest.getFilePair();
        if (filePair != null && filePair.size() > 0) {
            Iterator<String> it = filePair.keySet().iterator();
            while (it.hasNext()) {
                URequest.FilePair filePair2 = filePair.get(it.next());
                byte[] bArr = filePair2.mBinaryData;
                if (bArr != null && bArr.length >= 1) {
                    addFilePart(filePair2.mFileName, bArr, str, outputStream);
                    z = true;
                }
            }
        }
        if (z) {
            finishWrite(outputStream, str);
        }
    }

    private void addFormField(StringBuilder sb, String str, String str2, String str3) {
        sb.append(bkh.daR);
        sb.append(str3);
        sb.append(END);
        sb.append("Content-Disposition: form-data; name=\"");
        sb.append(str);
        sb.append("\"");
        sb.append(END);
        sb.append("Content-Type: text/plain; charset=");
        sb.append("UTF-8");
        sb.append(END);
        sb.append(END);
        sb.append(str2);
        sb.append(END);
    }

    private void addFilePart(String str, byte[] bArr, String str2, OutputStream outputStream) throws IOException {
        outputStream.write((bkh.daR + str2 + END + "Content-Disposition: form-data; name=\"pic\"; filename=\"" + str + "\"" + END + "Content-Type: " + OSSConstants.DEFAULT_OBJECT_CONTENT_TYPE + END + "Content-Transfer-Encoding: binary" + END + END).getBytes());
        outputStream.write(bArr);
        outputStream.write(END.getBytes());
    }

    private void finishWrite(OutputStream outputStream, String str) throws IOException {
        outputStream.write(END.getBytes());
        outputStream.write((bkh.daR + str + bkh.daR).getBytes());
        outputStream.write(END.getBytes());
        outputStream.flush();
        outputStream.close();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [com.umeng.socialize.net.utils.UClient] */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3, types: [java.io.Closeable] */
    protected JSONObject parseResult(URequest uRequest, String str, String str2, InputStream inputStream) {
        InputStream inputStream2;
        String convertStreamToString;
        try {
            try {
                inputStream2 = wrapStream(str2, inputStream);
                try {
                    convertStreamToString = convertStreamToString(inputStream2);
                } catch (Throwable th) {
                    th = th;
                    SLog.error(UmengText.NET.PARSEERROR, th);
                    closeQuietly(inputStream2);
                    return null;
                }
            } catch (Throwable th2) {
                th = th2;
                closeQuietly(str2);
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            inputStream2 = null;
        }
        if ("POST".equals(str)) {
            try {
                JSONObject jSONObject = new JSONObject(convertStreamToString);
                closeQuietly(inputStream2);
                return jSONObject;
            } catch (Throwable th4) {
                SLog.error(UmengText.NET.PARSEERROR, th4);
                JSONObject decryptData = decryptData(uRequest, convertStreamToString);
                closeQuietly(inputStream2);
                return decryptData;
            }
        }
        if ("GET".equals(str)) {
            if (TextUtils.isEmpty(convertStreamToString)) {
                closeQuietly(inputStream2);
                return null;
            }
            JSONObject decryptData2 = decryptData(uRequest, convertStreamToString);
            closeQuietly(inputStream2);
            return decryptData2;
        }
        closeQuietly(inputStream2);
        return null;
    }

    protected InputStream wrapStream(String str, InputStream inputStream) throws IOException {
        if (str == null || "identity".equalsIgnoreCase(str)) {
            return inputStream;
        }
        if ("gzip".equalsIgnoreCase(str)) {
            return new GZIPInputStream(inputStream);
        }
        if ("deflate".equalsIgnoreCase(str)) {
            return new InflaterInputStream(inputStream, new Inflater(false), 512);
        }
        throw new RuntimeException("unsupported content-encoding: " + str);
    }

    protected String convertStreamToString(InputStream inputStream) {
        InputStreamReader inputStreamReader = new InputStreamReader(inputStream);
        BufferedReader bufferedReader = new BufferedReader(inputStreamReader, 512);
        StringBuilder sb = new StringBuilder();
        while (true) {
            try {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine != null) {
                        sb.append(readLine + "\n");
                    } else {
                        closeQuietly(inputStreamReader);
                        closeQuietly(bufferedReader);
                        return sb.toString();
                    }
                } catch (Throwable th) {
                    SLog.error(UmengText.NET.TOOL, th);
                    closeQuietly(inputStreamReader);
                    closeQuietly(bufferedReader);
                    return null;
                }
            } catch (Throwable th2) {
                closeQuietly(inputStreamReader);
                closeQuietly(bufferedReader);
                throw th2;
            }
        }
    }

    private JSONObject decryptData(URequest uRequest, String str) {
        try {
            return new JSONObject(uRequest.getDecryptString(str));
        } catch (Throwable th) {
            SLog.error(UmengText.NET.CREATE, th);
            return null;
        }
    }

    protected void closeQuietly(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable th) {
                SLog.error(UmengText.NET.CLOSE, th);
            }
        }
    }

    protected static class ResponseObj {
        public int httpResponseCode;
        public JSONObject jsonObject;

        protected ResponseObj() {
        }
    }
}
