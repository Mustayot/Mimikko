package org.greenrobot.greendao.async;

import def.cht;

/* compiled from: AsyncDaoException.java */
/* loaded from: classes2.dex */
public class a extends cht {
    private static final long serialVersionUID = 5872157552005102382L;
    private final AsyncOperation failedOperation;

    public a(AsyncOperation asyncOperation, Throwable th) {
        super(th);
        this.failedOperation = asyncOperation;
    }

    public AsyncOperation getFailedOperation() {
        return this.failedOperation;
    }
}
