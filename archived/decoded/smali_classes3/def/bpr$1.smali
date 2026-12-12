.class Ldef/bpr$1;
.super Ljava/lang/Object;
.source "SqlitexDatabaseSource.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpr;->a(Lio/requery/android/database/sqlite/SQLiteDatabase;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Ljava/lang/String;",
        "Landroid/database/Cursor;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dDW:Lio/requery/android/database/sqlite/SQLiteDatabase;

.field final synthetic dDX:Ldef/bpr;


# direct methods
.method constructor <init>(Ldef/bpr;Lio/requery/android/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 149
    iput-object p1, p0, Ldef/bpr$1;->dDX:Ldef/bpr;

    iput-object p2, p0, Ldef/bpr$1;->dDW:Lio/requery/android/database/sqlite/SQLiteDatabase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 2

    .line 152
    iget-object v0, p0, Ldef/bpr$1;->dDW:Lio/requery/android/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lio/requery/android/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/Object;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 149
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/bpr$1;->apply(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method
