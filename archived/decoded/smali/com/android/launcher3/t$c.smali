.class final Lcom/android/launcher3/t$c;
.super Lcom/android/launcher3/util/y;
.source "IconCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "c"
.end annotation


# static fields
.field private static final COLUMN_ICON:Ljava/lang/String; = "icon"

.field private static final DB_VERSION:I = 0x12

.field private static final xE:I = 0x12

.field private static final xF:Ljava/lang/String; = "icons"

.field private static final xG:Ljava/lang/String; = "rowid"

.field private static final xH:Ljava/lang/String; = "componentName"

.field private static final xI:Ljava/lang/String; = "profileId"

.field private static final xJ:Ljava/lang/String; = "lastUpdated"

.field private static final xK:Ljava/lang/String; = "version"

.field private static final xL:Ljava/lang/String; = "icon_low_res"

.field private static final xM:Ljava/lang/String; = "label"

.field private static final xN:Ljava/lang/String; = "system_state"


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    const-string v0, "app_icons.db"

    const/high16 v1, 0x120000

    add-int/2addr p2, v1

    const-string v1, "icons"

    .line 838
    invoke-direct {p0, p1, v0, p2, v1}, Lcom/android/launcher3/util/y;-><init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected f(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "CREATE TABLE IF NOT EXISTS icons (componentName TEXT NOT NULL, profileId INTEGER NOT NULL, lastUpdated INTEGER NOT NULL DEFAULT 0, version INTEGER NOT NULL DEFAULT 0, icon BLOB, icon_low_res BLOB, label TEXT, system_state TEXT, PRIMARY KEY (componentName, profileId) );"

    .line 845
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method
