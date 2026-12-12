package com.jungle.mediaplayer.base;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;

/* loaded from: classes.dex */
public class VideoInfo implements Parcelable {
    public static Parcelable.Creator<VideoInfo> CREATOR = new Parcelable.Creator<VideoInfo>() { // from class: com.jungle.mediaplayer.base.VideoInfo.1
        @Override // android.os.Parcelable.Creator
        /* renamed from: n, reason: merged with bridge method [inline-methods] */
        public VideoInfo createFromParcel(Parcel parcel) {
            VideoInfo videoInfo = new VideoInfo(parcel.readString());
            videoInfo.bqJ = parcel.readString();
            videoInfo.mCurrentPosition = parcel.readInt();
            return videoInfo;
        }

        @Override // android.os.Parcelable.Creator
        /* renamed from: hu, reason: merged with bridge method [inline-methods] */
        public VideoInfo[] newArray(int i) {
            return new VideoInfo[i];
        }
    };
    private String bqJ;
    private int mCurrentPosition;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public VideoInfo() {
    }

    public VideoInfo(String str) {
        this.bqJ = str;
        this.mCurrentPosition = 0;
    }

    public VideoInfo(String str, int i) {
        this.bqJ = str;
        this.mCurrentPosition = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.bqJ);
        parcel.writeInt(this.mCurrentPosition);
    }

    public static boolean a(VideoInfo videoInfo) {
        if (videoInfo == null) {
            return false;
        }
        return !TextUtils.isEmpty(videoInfo.bqJ);
    }

    public String PQ() {
        return this.bqJ;
    }

    public int getCurrentPosition() {
        return this.mCurrentPosition;
    }

    public void ht(int i) {
        this.mCurrentPosition = i;
    }
}
