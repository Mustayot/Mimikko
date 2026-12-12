package com.android.launcher3;

import android.content.ContentResolver;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import android.os.Bundle;
import android.provider.BaseColumns;
import def.atp;

/* compiled from: LauncherSettings.java */
/* loaded from: classes.dex */
public class al {

    /* compiled from: LauncherSettings.java */
    public static final class a {
        public static final String En = "app_hide";
        public static final String Eo = "is_hide";
        public static final String xH = "componentName";
        public static final String xI = "profileId";
    }

    /* compiled from: LauncherSettings.java */
    public interface b extends c {
        public static final int Ep = 0;
        public static final int Eq = 1;
        public static final String ICON = "icon";
        public static final String ICON_PACKAGE = "iconPackage";
        public static final String ICON_RESOURCE = "iconResource";
        public static final String INTENT = "intent";
        public static final String ITEM_TYPE = "itemType";
        public static final String TITLE = "title";
    }

    /* compiled from: LauncherSettings.java */
    interface c extends BaseColumns {
        public static final String Er = "modified";
    }

    /* compiled from: LauncherSettings.java */
    public static final class f implements c {
        public static final String Fb = "screenRank";
        public static final String xF = "workspaceScreens";
        public static final Uri CONTENT_URI = Uri.parse("content://" + LauncherProvider.AUTHORITY + atp.bKk + xF);
    }

    /* compiled from: LauncherSettings.java */
    public static final class d implements b {
        public static final String EA = "profileId";
        public static final int EB = 2;
        public static final int EC = 4;
        public static final int ED = 5;
        public static final int EE = 8214;
        public static final int EF = 8215;
        public static final int EG = 6;
        public static final String EH = "appWidgetId";
        public static final String EI = "appWidgetProvider";
        public static final String EJ = "rank";
        public static final String EK = "options";
        public static final String EL = "mimikkoUUID";
        public static final String EM = "curversion";
        public static final String Es = "container";
        public static final int Et = -100;
        public static final int Eu = -101;
        public static final String Ev = "screen";
        public static final String Ew = "cellX";
        public static final String Ex = "cellY";
        public static final String Ey = "spanX";
        public static final String Ez = "spanY";
        public static final String RESTORED = "restored";
        public static final String xF = "favorites";
        public static final Uri CONTENT_URI = Uri.parse("content://" + LauncherProvider.AUTHORITY + atp.bKk + xF);

        public static Uri r(long j) {
            return Uri.parse("content://" + LauncherProvider.AUTHORITY + atp.bKk + xF + atp.bKk + j);
        }

        static final String af(int i) {
            switch (i) {
                case -101:
                    return "hotseat";
                case -100:
                    return "desktop";
                default:
                    return String.valueOf(i);
            }
        }

        static final String ag(int i) {
            switch (i) {
                case 0:
                    return "APP";
                case 1:
                    return "SHORTCUT";
                case 2:
                    return "FOLDER";
                case 3:
                default:
                    return String.valueOf(i);
                case 4:
                    return "WIDGET";
                case 5:
                    return "CUSTOMWIDGET";
                case 6:
                    return "DEEPSHORTCUT";
            }
        }

        public static void a(SQLiteDatabase sQLiteDatabase, long j, boolean z) {
            sQLiteDatabase.execSQL("CREATE TABLE " + (z ? " IF NOT EXISTS " : "") + xF + " (_id INTEGER PRIMARY KEY,title TEXT,intent TEXT,container INTEGER,screen INTEGER,cellX INTEGER,cellY INTEGER,spanX INTEGER,spanY INTEGER,itemType INTEGER,appWidgetId INTEGER NOT NULL DEFAULT -1,mimikkoUUID TEXT,iconPackage TEXT,iconResource TEXT,icon BLOB,appWidgetProvider TEXT,modified INTEGER NOT NULL DEFAULT 0,restored INTEGER NOT NULL DEFAULT 0,profileId INTEGER DEFAULT " + j + ",rank INTEGER NOT NULL DEFAULT 0,options INTEGER NOT NULL DEFAULT 0,curversion INTEGER NOT NULL DEFAULT 0 );");
        }
    }

    /* compiled from: LauncherSettings.java */
    public static final class e {
        public static final Uri CONTENT_URI = Uri.parse("content://" + LauncherProvider.AUTHORITY + "/settings");
        public static final String EN = "clear_empty_db_flag";
        public static final String EO = "get_empty_db_flag";
        public static final String EP = "delete_empty_folders";
        public static final String ER = "generate_new_item_id";
        public static final String ES = "generate_new_screen_id";
        public static final String ET = "create_empty_db";
        public static final String EU = "load_default_favorites";
        public static final String EV = "set_extracted_colors_and_wallpaper_id_setting";
        public static final String EW = "extra_extractedColors";
        public static final String EX = "extra_wallpaperId";
        public static final String EY = "remove_ghost_widgets";
        public static final String EZ = "value";
        public static final String Fa = "changed_hotseat_drawable";

        public static Bundle a(ContentResolver contentResolver, String str) {
            return contentResolver.call(CONTENT_URI, str, (String) null, (Bundle) null);
        }
    }
}
