package com.mimikko.servant.utils;

import android.content.Context;
import android.os.RemoteException;
import com.mimikko.mimikkoui.servant_service.IInitCallBack;
import com.mimikko.servant.models.ServantEntity;
import com.mimikko.servant.service.filesystem.FileManagerService;
import com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver;
import com.mimikko.servant.service.filesystem.task.FileTaskInfo;
import def.bgl;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Action;
import io.reactivex.functions.Consumer;
import io.reactivex.schedulers.Schedulers;

/* loaded from: classes2.dex */
public final class ServantInitUtils {
    private static ServantInitUtils dkl = new ServantInitUtils();
    private IInitCallBack dkn;
    private UnzipReceiver dkm = new UnzipReceiver();
    private final String dko = "assets://servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip";

    private ServantInitUtils() {
    }

    public static ServantInitUtils ayS() {
        return dkl;
    }

    public void a(Context context, String str, IInitCallBack iInitCallBack) {
        this.dkn = iInitCallBack;
        this.dkm.register(context);
        FileManagerService.e(context, "assets://servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip", g.ki(str), str);
    }

    public void a(String str, boolean z, final IInitCallBack iInitCallBack) {
        if (z) {
            g.jY(str).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.servant.utils.-$$Lambda$ServantInitUtils$0TSazhslnoUBU-bfyT9Xp9bjd8I
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ServantInitUtils.b(IInitCallBack.this, (ServantEntity) obj);
                }
            }, new Consumer() { // from class: com.mimikko.servant.utils.-$$Lambda$ServantInitUtils$tuUxJp3XkVZCEBwWO9yrG6WShEU
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ServantInitUtils.b(IInitCallBack.this, (Throwable) obj);
                }
            }, new Action() { // from class: com.mimikko.servant.utils.-$$Lambda$ServantInitUtils$vMda1-TYf1dpCS8GmMxVL3eUTWk
                @Override // io.reactivex.functions.Action
                public final void run() {
                    ServantInitUtils.this.ayT();
                }
            });
        } else {
            g.jY(str).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.servant.utils.-$$Lambda$ServantInitUtils$pdewZKs670pWa2PeTo3t7yNhS4k
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ServantInitUtils.a(IInitCallBack.this, (ServantEntity) obj);
                }
            }, new Consumer() { // from class: com.mimikko.servant.utils.-$$Lambda$ServantInitUtils$6ww6oRPcZTNMgP645LWvZ25EqZI
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ServantInitUtils.a(IInitCallBack.this, (Throwable) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(IInitCallBack iInitCallBack, ServantEntity servantEntity) throws Exception {
        if (iInitCallBack != null) {
            iInitCallBack.onComplete();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(IInitCallBack iInitCallBack, Throwable th) throws Exception {
        th.printStackTrace();
        iInitCallBack.onError();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ayT() throws Exception {
        this.dkn = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(IInitCallBack iInitCallBack, ServantEntity servantEntity) throws Exception {
        if (iInitCallBack != null) {
            iInitCallBack.onComplete();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(IInitCallBack iInitCallBack, Throwable th) throws Exception {
        th.printStackTrace();
        iInitCallBack.onError();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hd(Context context) {
        this.dkm.unregister(context);
    }

    public class UnzipReceiver extends AbstractFileTaskReceiver {
        public UnzipReceiver() {
        }

        @Override // com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver
        public void a(Context context, FileTaskInfo fileTaskInfo) {
            if (fileTaskInfo.ayC() == FileTaskInfo.Type.UNZIP && ServantInitUtils.this.dkn != null) {
                try {
                    switch (fileTaskInfo.ayF()) {
                        case COMPLETE:
                            ServantInitUtils.this.a(fileTaskInfo.getTag(), true, ServantInitUtils.this.dkn);
                            ServantInitUtils.this.hd(context);
                            break;
                        case ERROR:
                            ServantInitUtils.this.dkn.onError();
                            ServantInitUtils.this.hd(context);
                            break;
                        case CANCEL:
                            ServantInitUtils.this.dkn.onCancel();
                            ServantInitUtils.this.hd(context);
                            break;
                        case PREPARE_BEGIN:
                            ServantInitUtils.this.dkn.onPrepareBegin();
                            break;
                        case PREPARE_COMPLETE:
                            ServantInitUtils.this.dkn.onPrepareComplete();
                            break;
                        case PROGRESS:
                            ServantInitUtils.this.dkn.onProgress(com.mimikko.servant.service.filesystem.task.a.i(fileTaskInfo));
                            break;
                    }
                    return;
                } catch (RemoteException e) {
                    e.printStackTrace();
                    return;
                }
            }
            bgl.e("UnzipReceiver", "onReceive: info = " + fileTaskInfo + ", initCallBack = " + ServantInitUtils.this.dkn);
        }
    }
}
