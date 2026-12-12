.class Lcom/android/launcher3/bh$a;
.super Lcom/android/launcher3/util/y;
.source "WidgetPreviewLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/bh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final COLUMN_SIZE:Ljava/lang/String; = "size"

.field private static final DB_VERSION:I = 0x9

.field private static final JP:Ljava/lang/String; = "packageName"

.field private static final JQ:Ljava/lang/String; = "preview_bitmap"

.field private static final xF:Ljava/lang/String; = "shortcut_and_widget_previews"

.field private static final xH:Ljava/lang/String; = "componentName"

.field private static final xI:Ljava/lang/String; = "profileId"

.field private static final xJ:Ljava/lang/String; = "lastUpdated"

.field private static final xK:Ljava/lang/String; = "version"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "widgetpreviews.db"

    const-string v1, "shortcut_and_widget_previews"

    const/16 v2, 0x9

    .line 125
    invoke-direct {p0, p1, v0, v2, v1}, Lcom/android/launcher3/util/y;-><init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public f(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "CREATE TABLE IF NOT EXISTS shortcut_and_widget_previews (componentName TEXT NOT NULL, profileId INTEGER NOT NULL, size TEXT NOT NULL, packageName TEXT NOT NULL, lastUpdated INTEGER NOT NULL DEFAULT 0, version INTEGER NOT NULL DEFAULT 0, preview_bitmap BLOB, PRIMARY KEY (componentName, profileId, size) );"

    .line 130
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method
