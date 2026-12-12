/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bib
 * 原始类名 : IUpdateMimikkoProcessSkinDataService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bib.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* compiled from: IUpdateMimikkoProcessSkinDataService.java */
/* loaded from: classes3.dex */
public interface IUpdateMimikkoProcessSkinDataService extends IInterface {
    void aus() throws RemoteException;

    /* compiled from: IUpdateMimikkoProcessSkinDataService.java */
    public static abstract class R extends Binder implements IUpdateMimikkoProcessSkinDataService {
        private static final String DESCRIPTOR = "com.mimikko.mimikkoui.ui_toolkit_library.IUpdateMimikkoProcessSkinDataService";
        static final int cVK = 1;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public a() {
            attachInterface(this, DESCRIPTOR);
        }

        public static bib f(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface queryLocalInterface = iBinder.queryLocalInterface(DESCRIPTOR);
            if (queryLocalInterface != null && (queryLocalInterface instanceof IUpdateMimikkoProcessSkinDataService)) {
                return (bib) queryLocalInterface;
            }
            return new C0141a(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i != 1) {
                if (i == 1598968902) {
                    parcel2.writeString(DESCRIPTOR);
                    return true;
                }
                return super.onTransact(i, parcel, parcel2, i2);
            }
            parcel.enforceInterface(DESCRIPTOR);
            aus();
            parcel2.writeNoException();
            return true;
        }

        /* compiled from: IUpdateMimikkoProcessSkinDataService.java */
        /* renamed from: def.bib$a$a, reason: collision with other inner class name */
        private static class C0141a implements IUpdateMimikkoProcessSkinDataService {
            private IBinder mRemote;

            public String getInterfaceDescriptor() {
                return a.DESCRIPTOR;
            }

            C0141a(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            @Override // def.bib
            public void aus() throws RemoteException {
                Parcel obtain = Parcel.obtain();
                Parcel obtain2 = Parcel.obtain();
                try {
                    obtain.writeInterfaceToken(a.DESCRIPTOR);
                    this.mRemote.transact(1, obtain, obtain2, 0);
                    obtain2.readException();
                } finally {
                    obtain2.recycle();
                    obtain.recycle();
                }
            }
        }
    }
}
