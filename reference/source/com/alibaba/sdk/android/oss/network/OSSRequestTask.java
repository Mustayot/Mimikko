package com.alibaba.sdk.android.oss.network;

import com.alibaba.sdk.android.oss.ClientException;
import com.alibaba.sdk.android.oss.ServiceException;
import com.alibaba.sdk.android.oss.common.OSSLog;
import com.alibaba.sdk.android.oss.common.utils.CRC64;
import com.alibaba.sdk.android.oss.common.utils.DateUtil;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.alibaba.sdk.android.oss.common.utils.OSSUtils;
import com.alibaba.sdk.android.oss.internal.OSSRetryHandler;
import com.alibaba.sdk.android.oss.internal.OSSRetryType;
import com.alibaba.sdk.android.oss.internal.RequestMessage;
import com.alibaba.sdk.android.oss.internal.ResponseMessage;
import com.alibaba.sdk.android.oss.internal.ResponseParser;
import com.alibaba.sdk.android.oss.internal.ResponseParsers;
import com.alibaba.sdk.android.oss.model.GetObjectRequest;
import com.alibaba.sdk.android.oss.model.ListBucketsRequest;
import com.alibaba.sdk.android.oss.model.OSSRequest;
import com.alibaba.sdk.android.oss.model.OSSResult;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.zip.CheckedInputStream;
import okhttp3.ab;
import okhttp3.ac;
import okhttp3.ad;
import okhttp3.e;
import okhttp3.u;
import okhttp3.x;
import okhttp3.z;

/* loaded from: classes.dex */
public class OSSRequestTask<T extends OSSResult> implements Callable<T> {
    private z client;
    private ExecutionContext context;
    private int currentRetryCount = 0;
    private RequestMessage message;
    private ResponseParser<T> responseParser;
    private OSSRetryHandler retryHandler;

    public OSSRequestTask(RequestMessage requestMessage, ResponseParser responseParser, ExecutionContext executionContext, int i) {
        this.responseParser = responseParser;
        this.message = requestMessage;
        this.context = executionContext;
        this.client = executionContext.getClient();
        this.retryHandler = new OSSRetryHandler(i);
    }

    /* JADX WARN: Removed duplicated region for block: B:116:0x0140 A[Catch: Exception -> 0x027d, TryCatch #1 {Exception -> 0x027d, blocks: (B:3:0x0002, B:5:0x000a, B:6:0x0017, B:8:0x0038, B:10:0x0041, B:11:0x004e, B:12:0x0060, B:14:0x0066, B:16:0x007d, B:17:0x00b4, B:19:0x01a5, B:106:0x00b9, B:107:0x00bf, B:108:0x00c5, B:111:0x00d0, B:113:0x00df, B:116:0x0140, B:118:0x0148, B:119:0x0153, B:121:0x0174, B:122:0x0191, B:123:0x00f5, B:125:0x00fd, B:128:0x0118, B:129:0x011f, B:130:0x0120, B:132:0x0128, B:133:0x0135, B:135:0x0048, B:136:0x0275, B:137:0x027c), top: B:2:0x0002 }] */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0172  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x033c  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x036e  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x02cf A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // java.util.concurrent.Callable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public T call() throws Exception {
        ab abVar;
        e eVar;
        Exception clientException;
        e eVar2;
        ResponseMessage responseMessage;
        OSSRetryType shouldRetry;
        OSSRequest request;
        String buildCanonicalURL;
        long j;
        String stringBody;
        InputStream inputStream;
        long contentLength;
        try {
            if (this.context.getApplicationContext() != null) {
                OSSLog.logInfo(OSSUtils.buildBaseLogInfo(this.context.getApplicationContext()));
            }
            OSSLog.logDebug("[call] - ");
            request = this.context.getRequest();
            OSSUtils.ensureRequestValid(request, this.message);
            OSSUtils.signRequest(this.message);
        } catch (Exception e) {
            e = e;
            abVar = null;
            eVar = null;
        }
        if (this.context.getCancellationHandler().isCancelled()) {
            throw new InterruptedIOException("This task is cancelled!");
        }
        ab.a aVar = new ab.a();
        if (request instanceof ListBucketsRequest) {
            buildCanonicalURL = this.message.buildOSSServiceURL();
        } else {
            buildCanonicalURL = this.message.buildCanonicalURL();
        }
        ab.a oQ = aVar.oQ(buildCanonicalURL);
        for (String str : this.message.getHeaders().keySet()) {
            oQ = oQ.aQ(str, (String) this.message.getHeaders().get(str));
        }
        String str2 = (String) this.message.getHeaders().get("Content-Type");
        OSSLog.logDebug("request method = " + this.message.getMethod());
        switch (this.message.getMethod()) {
            case POST:
            case PUT:
                OSSUtils.assertTrue(str2 != null, "Content type can't be null when upload!");
                if (this.message.getUploadData() != null) {
                    inputStream = new ByteArrayInputStream(this.message.getUploadData());
                    contentLength = this.message.getUploadData().length;
                } else {
                    if (this.message.getUploadFilePath() != null) {
                        File file = new File(this.message.getUploadFilePath());
                        FileInputStream fileInputStream = new FileInputStream(file);
                        j = file.length();
                        if (j <= 0) {
                            throw new ClientException("the length of file is 0!");
                        }
                        stringBody = null;
                        inputStream = fileInputStream;
                    } else if (this.message.getContent() != null) {
                        inputStream = this.message.getContent();
                        contentLength = this.message.getContentLength();
                    } else {
                        j = 0;
                        stringBody = this.message.getStringBody();
                        inputStream = null;
                    }
                    if (inputStream == null) {
                        if (this.message.isCheckCRC64()) {
                            inputStream = new CheckedInputStream(inputStream, new CRC64());
                        }
                        this.message.setContent(inputStream);
                        this.message.setContentLength(j);
                        oQ = oQ.a(this.message.getMethod().toString(), NetworkProgressHelper.addProgressRequestBody(inputStream, j, str2, this.context));
                        break;
                    } else if (stringBody != null) {
                        oQ = oQ.a(this.message.getMethod().toString(), ac.create(x.oN(str2), stringBody.getBytes("UTF-8")));
                        break;
                    } else {
                        oQ = oQ.a(this.message.getMethod().toString(), ac.create((x) null, new byte[0]));
                        break;
                    }
                }
                j = contentLength;
                stringBody = null;
                if (inputStream == null) {
                }
            case GET:
                oQ = oQ.aTH();
                break;
            case HEAD:
                oQ = oQ.aTI();
                break;
            case DELETE:
                oQ = oQ.aTJ();
                break;
        }
        abVar = oQ.build();
        try {
            if (request instanceof GetObjectRequest) {
                this.client = NetworkProgressHelper.addProgressResponseListener(this.client, this.context);
                OSSLog.logDebug("getObject");
            }
            eVar2 = this.client.a(abVar);
            try {
                this.context.getCancellationHandler().setCall(eVar2);
                ad aRN = eVar2.aRN();
                if (OSSLog.isEnableLog()) {
                    Map<String, List<String>> aSC = aRN.headers().aSC();
                    StringBuilder sb = new StringBuilder();
                    sb.append("response:---------------------\n");
                    sb.append("response code: " + aRN.code() + " for url: " + abVar.aRf() + "\n");
                    for (String str3 : aSC.keySet()) {
                        sb.append("responseHeader [" + str3 + "]: ");
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(aSC.get(str3).get(0));
                        sb2.append("\n");
                        sb.append(sb2.toString());
                    }
                    OSSLog.logDebug(sb.toString());
                }
                responseMessage = buildResponseMessage(this.message, aRN);
                clientException = null;
            } catch (Exception e2) {
                eVar = eVar2;
                e = e2;
                OSSLog.logError("Encounter local execpiton: " + e.toString());
                if (OSSLog.isEnableLog()) {
                    e.printStackTrace();
                }
                clientException = new ClientException(e.getMessage(), e);
                eVar2 = eVar;
                responseMessage = null;
                if (clientException != null) {
                }
                if (clientException == null) {
                }
                if (eVar2 == null) {
                }
                shouldRetry = this.retryHandler.shouldRetry(r2, this.currentRetryCount);
                OSSLog.logError("[run] - retry, retry type: " + shouldRetry);
                if (shouldRetry != OSSRetryType.OSSRetryTypeShouldRetry) {
                }
            }
        } catch (Exception e3) {
            e = e3;
            eVar = null;
        }
        if (clientException != null && (responseMessage.getStatusCode() == 203 || responseMessage.getStatusCode() >= 300)) {
            clientException = ResponseParsers.parseResponseErrorXML(responseMessage, abVar.method().equals("HEAD"));
        } else if (clientException == null) {
            try {
                T parse = this.responseParser.parse(responseMessage);
                if (this.context.getCompletedCallback() != null) {
                    this.context.getCompletedCallback().onSuccess(this.context.getRequest(), parse);
                }
                return parse;
            } catch (IOException e4) {
                clientException = new ClientException(e4.getMessage(), e4);
            }
        }
        Exception clientException2 = ((eVar2 == null && eVar2.isCanceled()) || this.context.getCancellationHandler().isCancelled()) ? new ClientException("Task is cancelled!", clientException.getCause(), true) : clientException;
        shouldRetry = this.retryHandler.shouldRetry(clientException2, this.currentRetryCount);
        OSSLog.logError("[run] - retry, retry type: " + shouldRetry);
        if (shouldRetry != OSSRetryType.OSSRetryTypeShouldRetry) {
            this.currentRetryCount++;
            if (this.context.getRetryCallback() != null) {
                this.context.getRetryCallback().onRetryCallback();
            }
            try {
                Thread.sleep(this.retryHandler.timeInterval(this.currentRetryCount, shouldRetry));
            } catch (InterruptedException e5) {
                Thread.currentThread().interrupt();
                e5.printStackTrace();
            }
            return call();
        }
        if (shouldRetry == OSSRetryType.OSSRetryTypeShouldFixedTimeSkewedAndRetry) {
            if (responseMessage != null) {
                String str4 = (String) responseMessage.getHeaders().get(HttpHeaders.DATE);
                try {
                    DateUtil.setCurrentServerTime(DateUtil.parseRfc822Date(str4).getTime());
                    this.message.getHeaders().put(HttpHeaders.DATE, str4);
                } catch (Exception unused) {
                    OSSLog.logError("[error] - synchronize time, reponseDate:" + str4);
                }
            }
            this.currentRetryCount++;
            if (this.context.getRetryCallback() != null) {
                this.context.getRetryCallback().onRetryCallback();
            }
            return call();
        }
        if (clientException2 instanceof ClientException) {
            if (this.context.getCompletedCallback() != null) {
                this.context.getCompletedCallback().onFailure(this.context.getRequest(), (ClientException) clientException2, null);
                throw clientException2;
            }
            throw clientException2;
        }
        if (this.context.getCompletedCallback() != null) {
            this.context.getCompletedCallback().onFailure(this.context.getRequest(), null, (ServiceException) clientException2);
            throw clientException2;
        }
        throw clientException2;
    }

    private ResponseMessage buildResponseMessage(RequestMessage requestMessage, ad adVar) {
        ResponseMessage responseMessage = new ResponseMessage();
        responseMessage.setRequest(requestMessage);
        responseMessage.setResponse(adVar);
        HashMap hashMap = new HashMap();
        u headers = adVar.headers();
        for (int i = 0; i < headers.size(); i++) {
            hashMap.put(headers.sh(i), headers.sj(i));
        }
        responseMessage.setHeaders(hashMap);
        responseMessage.setStatusCode(adVar.code());
        responseMessage.setContentLength(adVar.aTK().contentLength());
        responseMessage.setContent(adVar.aTK().byteStream());
        return responseMessage;
    }
}
