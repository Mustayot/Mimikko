package com.liulishuo.filedownloader.message;

import android.os.Parcel;
import android.os.Parcelable;
import com.liulishuo.filedownloader.message.LargeMessageSnapshot;
import com.liulishuo.filedownloader.message.SmallMessageSnapshot;
import def.apf;

/* loaded from: classes.dex */
public abstract class MessageSnapshot implements Parcelable, com.liulishuo.filedownloader.message.b {
    public static final Parcelable.Creator<MessageSnapshot> CREATOR = new Parcelable.Creator<MessageSnapshot>() { // from class: com.liulishuo.filedownloader.message.MessageSnapshot.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: p, reason: merged with bridge method [inline-methods] */
        public MessageSnapshot createFromParcel(Parcel parcel) {
            MessageSnapshot warnMessageSnapshot;
            boolean z = parcel.readByte() == 1;
            byte readByte = parcel.readByte();
            switch (readByte) {
                case -4:
                    if (z) {
                        warnMessageSnapshot = new LargeMessageSnapshot.WarnMessageSnapshot(parcel);
                        break;
                    } else {
                        warnMessageSnapshot = new SmallMessageSnapshot.WarnMessageSnapshot(parcel);
                        break;
                    }
                case -3:
                    if (z) {
                        warnMessageSnapshot = new LargeMessageSnapshot.CompletedSnapshot(parcel);
                        break;
                    } else {
                        warnMessageSnapshot = new SmallMessageSnapshot.CompletedSnapshot(parcel);
                        break;
                    }
                case -2:
                case 0:
                case 4:
                default:
                    warnMessageSnapshot = null;
                    break;
                case -1:
                    if (z) {
                        warnMessageSnapshot = new LargeMessageSnapshot.ErrorMessageSnapshot(parcel);
                        break;
                    } else {
                        warnMessageSnapshot = new SmallMessageSnapshot.ErrorMessageSnapshot(parcel);
                        break;
                    }
                case 1:
                    if (z) {
                        warnMessageSnapshot = new LargeMessageSnapshot.PendingMessageSnapshot(parcel);
                        break;
                    } else {
                        warnMessageSnapshot = new SmallMessageSnapshot.PendingMessageSnapshot(parcel);
                        break;
                    }
                case 2:
                    if (z) {
                        warnMessageSnapshot = new LargeMessageSnapshot.ConnectedMessageSnapshot(parcel);
                        break;
                    } else {
                        warnMessageSnapshot = new SmallMessageSnapshot.ConnectedMessageSnapshot(parcel);
                        break;
                    }
                case 3:
                    if (z) {
                        warnMessageSnapshot = new LargeMessageSnapshot.ProgressMessageSnapshot(parcel);
                        break;
                    } else {
                        warnMessageSnapshot = new SmallMessageSnapshot.ProgressMessageSnapshot(parcel);
                        break;
                    }
                case 5:
                    if (z) {
                        warnMessageSnapshot = new LargeMessageSnapshot.RetryMessageSnapshot(parcel);
                        break;
                    } else {
                        warnMessageSnapshot = new SmallMessageSnapshot.RetryMessageSnapshot(parcel);
                        break;
                    }
                case 6:
                    warnMessageSnapshot = new StartedMessageSnapshot(parcel);
                    break;
            }
            if (warnMessageSnapshot != null) {
                warnMessageSnapshot.bzH = z;
                return warnMessageSnapshot;
            }
            throw new IllegalStateException("Can't restore the snapshot because unknown status: " + ((int) readByte));
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: iB, reason: merged with bridge method [inline-methods] */
        public MessageSnapshot[] newArray(int i) {
            return new MessageSnapshot[i];
        }
    };
    protected boolean bzH;
    private final int id;

    public interface a {
        MessageSnapshot UE();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    MessageSnapshot(int i) {
        this.id = i;
    }

    @Override // com.liulishuo.filedownloader.message.b
    public int getId() {
        return this.id;
    }

    public Throwable getThrowable() {
        throw new b("getThrowable", this);
    }

    public int RV() {
        throw new b("getRetryingTimes", this);
    }

    public boolean RT() {
        throw new b("isResuming", this);
    }

    public String getEtag() {
        throw new b("getEtag", this);
    }

    public long Uz() {
        throw new b("getLargeSofarBytes", this);
    }

    public long UA() {
        throw new b("getLargeTotalBytes", this);
    }

    public int UB() {
        throw new b("getSmallSofarBytes", this);
    }

    public int UC() {
        throw new b("getSmallTotalBytes", this);
    }

    public boolean UD() {
        throw new b("isReusedDownloadedFile", this);
    }

    public String getFileName() {
        throw new b("getFileName", this);
    }

    @Override // com.liulishuo.filedownloader.message.b
    public boolean RX() {
        return this.bzH;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeByte(this.bzH ? (byte) 1 : (byte) 0);
        parcel.writeByte(RN());
        parcel.writeInt(this.id);
    }

    MessageSnapshot(Parcel parcel) {
        this.id = parcel.readInt();
    }

    public static class b extends IllegalStateException {
        b(String str, MessageSnapshot messageSnapshot) {
            super(apf.h("There isn't a field for '%s' in this message %d %d %s", str, Integer.valueOf(messageSnapshot.getId()), Byte.valueOf(messageSnapshot.RN()), messageSnapshot.getClass().getName()));
        }
    }

    public static class StartedMessageSnapshot extends MessageSnapshot {
        @Override // com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) 6;
        }

        StartedMessageSnapshot(int i) {
            super(i);
        }

        StartedMessageSnapshot(Parcel parcel) {
            super(parcel);
        }
    }
}
