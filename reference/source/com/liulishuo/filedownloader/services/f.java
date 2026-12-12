package com.liulishuo.filedownloader.services;

import android.content.Intent;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.apb;
import def.apf;

/* compiled from: FileDownloadBroadcastHandler.java */
/* loaded from: classes.dex */
public class f {
    public static final String bAQ = "filedownloader.intent.action.completed";
    public static final String bAR = "model";

    public static FileDownloadModel i(Intent intent) {
        if (!bAQ.equals(intent.getAction())) {
            throw new IllegalArgumentException(apf.h("can't recognize the intent with action %s, on the current version we only support action [%s]", intent.getAction(), bAQ));
        }
        return (FileDownloadModel) intent.getParcelableExtra("model");
    }

    public static void g(FileDownloadModel fileDownloadModel) {
        if (fileDownloadModel == null) {
            throw new IllegalArgumentException();
        }
        if (fileDownloadModel.RN() != -3) {
            throw new IllegalStateException();
        }
        Intent intent = new Intent(bAQ);
        intent.putExtra("model", fileDownloadModel);
        apb.getAppContext().sendBroadcast(intent);
    }
}
