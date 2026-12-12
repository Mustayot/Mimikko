package com.liulishuo.filedownloader.message;

import com.liulishuo.filedownloader.message.BlockCompleteMessage;
import com.liulishuo.filedownloader.message.LargeMessageSnapshot;
import com.liulishuo.filedownloader.message.MessageSnapshot;
import com.liulishuo.filedownloader.message.SmallMessageSnapshot;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import def.amm;
import def.aoi;
import def.apc;
import def.apf;
import java.io.File;

/* compiled from: MessageSnapshotTaker.java */
/* loaded from: classes.dex */
public class d {
    public static MessageSnapshot a(byte b, FileDownloadModel fileDownloadModel) {
        return a(b, fileDownloadModel, (aoi.a) null);
    }

    public static MessageSnapshot a(int i, File file, boolean z) {
        long length = file.length();
        if (length > 2147483647L) {
            if (z) {
                return new LargeMessageSnapshot.CompletedFlowDirectlySnapshot(i, true, length);
            }
            return new LargeMessageSnapshot.CompletedSnapshot(i, true, length);
        }
        if (z) {
            return new SmallMessageSnapshot.CompletedFlowDirectlySnapshot(i, true, (int) length);
        }
        return new SmallMessageSnapshot.CompletedSnapshot(i, true, (int) length);
    }

    public static MessageSnapshot a(int i, long j, long j2, boolean z) {
        if (j2 > 2147483647L) {
            if (z) {
                return new LargeMessageSnapshot.WarnFlowDirectlySnapshot(i, j, j2);
            }
            return new LargeMessageSnapshot.WarnMessageSnapshot(i, j, j2);
        }
        if (z) {
            return new SmallMessageSnapshot.WarnFlowDirectlySnapshot(i, (int) j, (int) j2);
        }
        return new SmallMessageSnapshot.WarnMessageSnapshot(i, (int) j, (int) j2);
    }

    public static MessageSnapshot a(int i, long j, Throwable th) {
        if (j > 2147483647L) {
            return new LargeMessageSnapshot.ErrorMessageSnapshot(i, j, th);
        }
        return new SmallMessageSnapshot.ErrorMessageSnapshot(i, (int) j, th);
    }

    public static MessageSnapshot j(amm ammVar) {
        if (ammVar.RX()) {
            return new LargeMessageSnapshot.PausedSnapshot(ammVar.getId(), ammVar.RI(), ammVar.RL());
        }
        return new SmallMessageSnapshot.PausedSnapshot(ammVar.getId(), ammVar.RH(), ammVar.RK());
    }

    public static MessageSnapshot t(MessageSnapshot messageSnapshot) {
        if (messageSnapshot.RN() != -3) {
            throw new IllegalStateException(apf.h("take block completed snapshot, must has already be completed. %d %d", Integer.valueOf(messageSnapshot.getId()), Byte.valueOf(messageSnapshot.RN())));
        }
        return new BlockCompleteMessage.BlockCompleteMessageImpl(messageSnapshot);
    }

    public static MessageSnapshot a(byte b, FileDownloadModel fileDownloadModel, aoi.a aVar) {
        IllegalStateException illegalStateException;
        MessageSnapshot errorMessageSnapshot;
        int id = fileDownloadModel.getId();
        if (b == -4) {
            throw new IllegalStateException(apf.h("please use #catchWarn instead %d", Integer.valueOf(id)));
        }
        switch (b) {
            case -3:
                if (fileDownloadModel.RX()) {
                    return new LargeMessageSnapshot.CompletedSnapshot(id, false, fileDownloadModel.getTotal());
                }
                return new SmallMessageSnapshot.CompletedSnapshot(id, false, (int) fileDownloadModel.getTotal());
            case -2:
            case 0:
            case 4:
            default:
                String h = apf.h("it can't takes a snapshot for the task(%s) when its status is %d,", fileDownloadModel, Byte.valueOf(b));
                apc.d(d.class, "it can't takes a snapshot for the task(%s) when its status is %d,", fileDownloadModel, Byte.valueOf(b));
                if (aVar.getException() != null) {
                    illegalStateException = new IllegalStateException(h, aVar.getException());
                } else {
                    illegalStateException = new IllegalStateException(h);
                }
                if (fileDownloadModel.RX()) {
                    errorMessageSnapshot = new LargeMessageSnapshot.ErrorMessageSnapshot(id, fileDownloadModel.UK(), illegalStateException);
                } else {
                    errorMessageSnapshot = new SmallMessageSnapshot.ErrorMessageSnapshot(id, (int) fileDownloadModel.UK(), illegalStateException);
                }
                return errorMessageSnapshot;
            case -1:
                if (fileDownloadModel.RX()) {
                    return new LargeMessageSnapshot.ErrorMessageSnapshot(id, fileDownloadModel.UK(), aVar.getException());
                }
                return new SmallMessageSnapshot.ErrorMessageSnapshot(id, (int) fileDownloadModel.UK(), aVar.getException());
            case 1:
                if (fileDownloadModel.RX()) {
                    return new LargeMessageSnapshot.PendingMessageSnapshot(id, fileDownloadModel.UK(), fileDownloadModel.getTotal());
                }
                return new SmallMessageSnapshot.PendingMessageSnapshot(id, (int) fileDownloadModel.UK(), (int) fileDownloadModel.getTotal());
            case 2:
                String RE = fileDownloadModel.RD() ? fileDownloadModel.RE() : null;
                if (fileDownloadModel.RX()) {
                    return new LargeMessageSnapshot.ConnectedMessageSnapshot(id, aVar.RT(), fileDownloadModel.getTotal(), fileDownloadModel.getETag(), RE);
                }
                return new SmallMessageSnapshot.ConnectedMessageSnapshot(id, aVar.RT(), (int) fileDownloadModel.getTotal(), fileDownloadModel.getETag(), RE);
            case 3:
                if (fileDownloadModel.RX()) {
                    return new LargeMessageSnapshot.ProgressMessageSnapshot(id, fileDownloadModel.UK());
                }
                return new SmallMessageSnapshot.ProgressMessageSnapshot(id, (int) fileDownloadModel.UK());
            case 5:
                if (fileDownloadModel.RX()) {
                    return new LargeMessageSnapshot.RetryMessageSnapshot(id, fileDownloadModel.UK(), aVar.getException(), aVar.RV());
                }
                return new SmallMessageSnapshot.RetryMessageSnapshot(id, (int) fileDownloadModel.UK(), aVar.getException(), aVar.RV());
            case 6:
                return new MessageSnapshot.StartedMessageSnapshot(id);
        }
    }
}
