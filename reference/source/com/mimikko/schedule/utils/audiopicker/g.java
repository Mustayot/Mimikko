package com.mimikko.schedule.utils.audiopicker;

import android.content.Context;
import android.database.Cursor;
import android.os.Bundle;
import android.support.v4.app.LoaderManager;
import android.support.v4.content.CursorLoader;
import android.support.v4.content.Loader;
import com.liulishuo.filedownloader.model.FileDownloadModel;
import java.lang.ref.WeakReference;
import java.util.ArrayList;

/* compiled from: FileLoaderCallbacks.java */
/* loaded from: classes2.dex */
class g implements LoaderManager.LoaderCallbacks<Cursor> {
    public static final int TYPE_AUDIO = 2;
    private WeakReference<Context> ded;
    private h dee;

    /* renamed from: def, reason: collision with root package name */
    private String[] f8def;
    private CursorLoader deg;
    private String deh;
    private int mType;

    @Override // android.support.v4.app.LoaderManager.LoaderCallbacks
    public void onLoaderReset(Loader<Cursor> loader) {
    }

    g(Context context, h hVar, int i) {
        this(context, hVar, i, null);
    }

    g(Context context, h hVar, int i, String[] strArr) {
        this.mType = 2;
        this.ded = new WeakReference<>(context);
        this.dee = hVar;
        this.mType = i;
        this.f8def = strArr;
        if (strArr == null || strArr.length <= 0) {
            return;
        }
        this.deh = n(strArr);
    }

    @Override // android.support.v4.app.LoaderManager.LoaderCallbacks
    public Loader<Cursor> onCreateLoader(int i, Bundle bundle) {
        if (this.mType == 2) {
            this.deg = new a(this.ded.get());
        }
        return this.deg;
    }

    @Override // android.support.v4.app.LoaderManager.LoaderCallbacks
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onLoadFinished(Loader<Cursor> loader, Cursor cursor) {
        if (cursor != null && this.mType == 2) {
            g(cursor);
        }
    }

    private void g(Cursor cursor) {
        ArrayList arrayList = new ArrayList();
        if (cursor.getPosition() != -1) {
            cursor.moveToPosition(-1);
        }
        while (cursor.moveToNext()) {
            AudioFile audioFile = new AudioFile();
            audioFile.setId(cursor.getLong(cursor.getColumnIndexOrThrow(FileDownloadModel.ID)));
            audioFile.setName(cursor.getString(cursor.getColumnIndexOrThrow("title")));
            audioFile.setPath(cursor.getString(cursor.getColumnIndexOrThrow("_data")));
            audioFile.setSize(cursor.getLong(cursor.getColumnIndexOrThrow("_size")));
            audioFile.setDate(cursor.getLong(cursor.getColumnIndexOrThrow("date_added")));
            audioFile.setDuration(cursor.getLong(cursor.getColumnIndexOrThrow("duration")));
            e eVar = new e();
            eVar.setName(i.jb(i.je(audioFile.getPath())));
            eVar.setPath(i.je(audioFile.getPath()));
            if (!arrayList.contains(eVar)) {
                eVar.aX(audioFile);
                arrayList.add(eVar);
            } else {
                ((e) arrayList.get(arrayList.indexOf(eVar))).aX(audioFile);
            }
        }
        if (this.dee != null) {
            this.dee.onResult(arrayList);
        }
    }

    private String n(String[] strArr) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < strArr.length; i++) {
            if (i == 0) {
                sb.append(strArr[i].replace(".", ""));
            } else {
                sb.append("|\\.");
                sb.append(strArr[i].replace(".", ""));
            }
        }
        return ".+(\\." + sb.toString() + ")$";
    }
}
