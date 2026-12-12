package com.liulishuo.filedownloader.message;

import android.os.Parcel;
import com.liulishuo.filedownloader.message.MessageSnapshot;

/* loaded from: classes.dex */
public abstract class LargeMessageSnapshot extends MessageSnapshot {
    LargeMessageSnapshot(int i) {
        super(i);
        this.bzH = true;
    }

    LargeMessageSnapshot(Parcel parcel) {
        super(parcel);
    }

    @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
    public int UB() {
        if (Uz() > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        return (int) Uz();
    }

    @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
    public int UC() {
        if (UA() > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        return (int) UA();
    }

    public static class PendingMessageSnapshot extends LargeMessageSnapshot {
        private final long bzE;
        private final long bzG;

        public byte RN() {
            return (byte) 1;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        PendingMessageSnapshot(PendingMessageSnapshot pendingMessageSnapshot) {
            this(pendingMessageSnapshot.getId(), pendingMessageSnapshot.Uz(), pendingMessageSnapshot.UA());
        }

        PendingMessageSnapshot(int i, long j, long j2) {
            super(i);
            this.bzG = j;
            this.bzE = j2;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public long Uz() {
            return this.bzG;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public long UA() {
            return this.bzE;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeLong(this.bzG);
            parcel.writeLong(this.bzE);
        }

        PendingMessageSnapshot(Parcel parcel) {
            super(parcel);
            this.bzG = parcel.readLong();
            this.bzE = parcel.readLong();
        }
    }

    public static class ConnectedMessageSnapshot extends LargeMessageSnapshot {
        private final long bzE;
        private final boolean bzF;
        private final String etag;
        private final String fA;

        @Override // com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) 2;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        ConnectedMessageSnapshot(int i, boolean z, long j, String str, String str2) {
            super(i);
            this.bzF = z;
            this.bzE = j;
            this.etag = str;
            this.fA = str2;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeByte(this.bzF ? (byte) 1 : (byte) 0);
            parcel.writeLong(this.bzE);
            parcel.writeString(this.etag);
            parcel.writeString(this.fA);
        }

        ConnectedMessageSnapshot(Parcel parcel) {
            super(parcel);
            this.bzF = parcel.readByte() != 0;
            this.bzE = parcel.readLong();
            this.etag = parcel.readString();
            this.fA = parcel.readString();
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public String getFileName() {
            return this.fA;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public boolean RT() {
            return this.bzF;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public long UA() {
            return this.bzE;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public String getEtag() {
            return this.etag;
        }
    }

    public static class ProgressMessageSnapshot extends LargeMessageSnapshot {
        private final long bzG;

        @Override // com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) 3;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        ProgressMessageSnapshot(int i, long j) {
            super(i);
            this.bzG = j;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public long Uz() {
            return this.bzG;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeLong(this.bzG);
        }

        ProgressMessageSnapshot(Parcel parcel) {
            super(parcel);
            this.bzG = parcel.readLong();
        }
    }

    public static class CompletedFlowDirectlySnapshot extends CompletedSnapshot implements a {
        CompletedFlowDirectlySnapshot(int i, boolean z, long j) {
            super(i, z, j);
        }

        CompletedFlowDirectlySnapshot(Parcel parcel) {
            super(parcel);
        }
    }

    public static class CompletedSnapshot extends LargeMessageSnapshot {
        private final boolean bzD;
        private final long bzE;

        @Override // com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) -3;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        CompletedSnapshot(int i, boolean z, long j) {
            super(i);
            this.bzD = z;
            this.bzE = j;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeByte(this.bzD ? (byte) 1 : (byte) 0);
            parcel.writeLong(this.bzE);
        }

        CompletedSnapshot(Parcel parcel) {
            super(parcel);
            this.bzD = parcel.readByte() != 0;
            this.bzE = parcel.readLong();
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public long UA() {
            return this.bzE;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public boolean UD() {
            return this.bzD;
        }
    }

    public static class ErrorMessageSnapshot extends LargeMessageSnapshot {
        private final long bzG;
        private final Throwable throwable;

        @Override // com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) -1;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        ErrorMessageSnapshot(int i, long j, Throwable th) {
            super(i);
            this.bzG = j;
            this.throwable = th;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public long Uz() {
            return this.bzG;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public Throwable getThrowable() {
            return this.throwable;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeLong(this.bzG);
            parcel.writeSerializable(this.throwable);
        }

        ErrorMessageSnapshot(Parcel parcel) {
            super(parcel);
            this.bzG = parcel.readLong();
            this.throwable = (Throwable) parcel.readSerializable();
        }
    }

    public static class RetryMessageSnapshot extends ErrorMessageSnapshot {
        private final int byZ;

        @Override // com.liulishuo.filedownloader.message.LargeMessageSnapshot.ErrorMessageSnapshot, com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) 5;
        }

        @Override // com.liulishuo.filedownloader.message.LargeMessageSnapshot.ErrorMessageSnapshot, com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        RetryMessageSnapshot(int i, long j, Throwable th, int i2) {
            super(i, j, th);
            this.byZ = i2;
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot, com.liulishuo.filedownloader.message.b
        public int RV() {
            return this.byZ;
        }

        @Override // com.liulishuo.filedownloader.message.LargeMessageSnapshot.ErrorMessageSnapshot, com.liulishuo.filedownloader.message.MessageSnapshot, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.byZ);
        }

        RetryMessageSnapshot(Parcel parcel) {
            super(parcel);
            this.byZ = parcel.readInt();
        }
    }

    public static class WarnFlowDirectlySnapshot extends WarnMessageSnapshot implements a {
        WarnFlowDirectlySnapshot(int i, long j, long j2) {
            super(i, j, j2);
        }

        WarnFlowDirectlySnapshot(Parcel parcel) {
            super(parcel);
        }
    }

    public static class WarnMessageSnapshot extends PendingMessageSnapshot implements MessageSnapshot.a {
        @Override // com.liulishuo.filedownloader.message.LargeMessageSnapshot.PendingMessageSnapshot, com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) -4;
        }

        WarnMessageSnapshot(int i, long j, long j2) {
            super(i, j, j2);
        }

        WarnMessageSnapshot(Parcel parcel) {
            super(parcel);
        }

        @Override // com.liulishuo.filedownloader.message.MessageSnapshot.a
        public MessageSnapshot UE() {
            return new PendingMessageSnapshot(this);
        }
    }

    public static class PausedSnapshot extends PendingMessageSnapshot {
        @Override // com.liulishuo.filedownloader.message.LargeMessageSnapshot.PendingMessageSnapshot, com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) -2;
        }

        PausedSnapshot(int i, long j, long j2) {
            super(i, j, j2);
        }
    }
}
