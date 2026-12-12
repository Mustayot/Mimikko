package com.tencent.sonic.sdk;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.support.annotation.NonNull;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class SonicResourceDataHelper {
    public static final String CREATE_TABLE_SQL = "CREATE TABLE IF NOT EXISTS ResourceData ( id  integer PRIMARY KEY autoincrement , resourceID text not null , resourceSha1 text not null , resourceSize integer default 0 , resourceUpdateTime integer default 0 , cacheExpiredTime integer default 0 ); ";
    private static final String RESOURCE_DATA_COLUMN_CACHE_EXPIRED_TIME = "cacheExpiredTime";
    private static final String RESOURCE_DATA_COLUMN_LAST_UPDATE_TIME = "resourceUpdateTime";
    private static final String RESOURCE_DATA_COLUMN_RESOURCE_ID = "resourceID";
    private static final String RESOURCE_DATA_COLUMN_RESOURCE_SHA1 = "resourceSha1";
    private static final String RESOURCE_DATA_COLUMN_RESOURCE_SIZE = "resourceSize";
    private static final String Sonic_RESOURCE_TABLE_NAME = "ResourceData";
    private static final String TAG = "SonicSdk_SonicResourceDataHelper";

    public static class ResourceData {
        public long expiredTime;
        long lastUpdateTime;
        String resourceId;
        public String resourceSha1;
        public long resourceSize;

        public void reset() {
            this.resourceSha1 = "";
            this.resourceSize = 0L;
            this.lastUpdateTime = 0L;
            this.expiredTime = 0L;
        }
    }

    @NonNull
    public static ResourceData getResourceData(String str) {
        ResourceData resourceData = getResourceData(SonicDBHelper.getInstance().getWritableDatabase(), str);
        return resourceData == null ? new ResourceData() : resourceData;
    }

    private static ResourceData getResourceData(SQLiteDatabase sQLiteDatabase, String str) {
        Cursor query = sQLiteDatabase.query(Sonic_RESOURCE_TABLE_NAME, getAllResourceDataColumn(), "resourceID=?", new String[]{str}, null, null, null);
        ResourceData queryResourceData = (query == null || !query.moveToFirst()) ? null : queryResourceData(query);
        if (query != null) {
            query.close();
        }
        return queryResourceData;
    }

    public static String[] getAllResourceDataColumn() {
        return new String[]{RESOURCE_DATA_COLUMN_RESOURCE_ID, RESOURCE_DATA_COLUMN_RESOURCE_SHA1, RESOURCE_DATA_COLUMN_RESOURCE_SIZE, RESOURCE_DATA_COLUMN_LAST_UPDATE_TIME, RESOURCE_DATA_COLUMN_CACHE_EXPIRED_TIME};
    }

    private static ResourceData queryResourceData(Cursor cursor) {
        ResourceData resourceData = new ResourceData();
        resourceData.resourceId = cursor.getString(cursor.getColumnIndex(RESOURCE_DATA_COLUMN_RESOURCE_ID));
        resourceData.resourceSha1 = cursor.getString(cursor.getColumnIndex(RESOURCE_DATA_COLUMN_RESOURCE_SHA1));
        resourceData.resourceSize = cursor.getLong(cursor.getColumnIndex(RESOURCE_DATA_COLUMN_RESOURCE_SIZE));
        resourceData.lastUpdateTime = cursor.getLong(cursor.getColumnIndex(RESOURCE_DATA_COLUMN_LAST_UPDATE_TIME));
        resourceData.expiredTime = cursor.getLong(cursor.getColumnIndex(RESOURCE_DATA_COLUMN_CACHE_EXPIRED_TIME));
        return resourceData;
    }

    static void saveResourceData(String str, ResourceData resourceData) {
        saveResourceData(SonicDBHelper.getInstance().getWritableDatabase(), str, resourceData);
    }

    private static void saveResourceData(SQLiteDatabase sQLiteDatabase, String str, ResourceData resourceData) {
        resourceData.resourceId = str;
        if (getResourceData(sQLiteDatabase, str) != null) {
            updateResourceData(sQLiteDatabase, str, resourceData);
        } else {
            insertResourceData(sQLiteDatabase, str, resourceData);
        }
    }

    private static void insertResourceData(SQLiteDatabase sQLiteDatabase, String str, ResourceData resourceData) {
        sQLiteDatabase.insert(Sonic_RESOURCE_TABLE_NAME, null, getContentValues(str, resourceData));
    }

    private static void updateResourceData(SQLiteDatabase sQLiteDatabase, String str, ResourceData resourceData) {
        sQLiteDatabase.update(Sonic_RESOURCE_TABLE_NAME, getContentValues(str, resourceData), "resourceID=?", new String[]{str});
    }

    static List<ResourceData> getAllResourceData() {
        ArrayList arrayList = new ArrayList();
        Cursor query = SonicDBHelper.getInstance().getWritableDatabase().query(Sonic_RESOURCE_TABLE_NAME, getAllResourceDataColumn(), null, null, null, null, "");
        while (query != null && query.moveToNext()) {
            arrayList.add(queryResourceData(query));
        }
        return arrayList;
    }

    @NonNull
    private static ContentValues getContentValues(String str, ResourceData resourceData) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(RESOURCE_DATA_COLUMN_RESOURCE_ID, str);
        contentValues.put(RESOURCE_DATA_COLUMN_RESOURCE_SHA1, resourceData.resourceSha1);
        contentValues.put(RESOURCE_DATA_COLUMN_RESOURCE_SIZE, Long.valueOf(resourceData.resourceSize));
        contentValues.put(RESOURCE_DATA_COLUMN_LAST_UPDATE_TIME, Long.valueOf(resourceData.lastUpdateTime));
        contentValues.put(RESOURCE_DATA_COLUMN_CACHE_EXPIRED_TIME, Long.valueOf(resourceData.expiredTime));
        return contentValues;
    }

    static void removeResourceData(String str) {
        SonicDBHelper.getInstance().getWritableDatabase().delete(Sonic_RESOURCE_TABLE_NAME, "resourceID=?", new String[]{str});
    }

    static synchronized void clear() {
        synchronized (SonicResourceDataHelper.class) {
            SonicDBHelper.getInstance().getWritableDatabase().delete(Sonic_RESOURCE_TABLE_NAME, null, null);
        }
    }
}
