.class public abstract Lcom/mimikko/mimikkoui/note/model/db/a$b;
.super Ldef/cie;
.source "DaoMaster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/note/model/db/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x5

    .line 67
    invoke-direct {p0, p1, p2, v0}, Ldef/cie;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)V
    .locals 1

    const/4 v0, 0x5

    .line 71
    invoke-direct {p0, p1, p2, p3, v0}, Ldef/cie;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public a(Ldef/cid;)V
    .locals 2

    const-string v0, "greenDAO"

    const-string v1, "Creating tables for schema version 5"

    .line 76
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 77
    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/note/model/db/a;->a(Ldef/cid;Z)V

    return-void
.end method
