package com.mimikko.schedule.utils.audiopicker;

import android.content.Context;
import android.net.Uri;
import android.provider.MediaStore;
import android.support.v4.content.CursorLoader;
import com.liulishuo.filedownloader.model.FileDownloadModel;

/* compiled from: AudioLoader.java */
/* loaded from: classes2.dex */
class a extends CursorLoader {
    private static final String[] ddN = {FileDownloadModel.ID, "title", "_data", "_size", "date_added", "duration"};

    private a(Context context, Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        super(context, uri, strArr, str, strArr2, str2);
    }

    public a(Context context) {
        super(context);
        setProjection(ddN);
        setUri(MediaStore.Files.getContentUri("external"));
        setSortOrder("date_added DESC");
        setSelection("mime_type=? or mime_type=? or mime_type=? or mime_type=?");
        setSelectionArgs(new String[]{"audio/mpeg", "audio/mp3", "audio/x-ms-wma", "audio/flac"});
    }
}
