.class final Lcom/mimikko/mimikkoui/launcher3/customization/model/a$a;
.super Lcom/android/launcher3/util/y;
.source "AppHiderModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/model/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final En:Ljava/lang/String; = "app_hide"

.field private static final Eo:Ljava/lang/String; = "is_hide"

.field private static final cqP:I = 0x1

.field private static final xH:Ljava/lang/String; = "componentName"

.field private static final xI:Ljava/lang/String; = "profileId"


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "launcher.db"

    const-string v1, "app_hide"

    const/16 v2, 0x1b

    .line 149
    invoke-direct {p0, p1, v0, v2, v1}, Lcom/android/launcher3/util/y;-><init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected f(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    return-void
.end method
