.class public final synthetic Ldef/-$$Lambda$bkt$tho-fVmCUWajwWG_FBlY2dBSgj0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/bts;


# instance fields
.field private final synthetic f$0:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public synthetic constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bkt$tho-fVmCUWajwWG_FBlY2dBSgj0;->f$0:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bkt$tho-fVmCUWajwWG_FBlY2dBSgj0;->f$0:Landroid/database/sqlite/SQLiteDatabase;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Ldef/bkt;->lambda$tho-fVmCUWajwWG_FBlY2dBSgj0(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method
