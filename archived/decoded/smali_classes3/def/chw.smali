.class public final Ldef/chw;
.super Ljava/lang/Object;
.source "InternalQueryDaoAccess.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final ecv:Ldef/chq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/chq<",
            "TT;*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/chq;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT;*>;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Ldef/chw;->ecv:Ldef/chq;

    return-void
.end method

.method public static a(Ldef/chq;)Ldef/cio;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chq<",
            "TT2;*>;)",
            "Ldef/cio;"
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Ldef/chq;->aXn()Ldef/cio;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/database/Cursor;IZ)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "IZ)TT;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Ldef/chw;->ecv:Ldef/chq;

    invoke-virtual {v0, p1, p2, p3}, Ldef/chq;->a(Landroid/database/Cursor;IZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public aXn()Ldef/cio;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/chw;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXn()Ldef/cio;

    move-result-object v0

    return-object v0
.end method

.method public j(Landroid/database/Cursor;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")TT;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Ldef/chw;->ecv:Ldef/chq;

    invoke-virtual {v0, p1}, Ldef/chq;->j(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public l(Landroid/database/Cursor;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Ldef/chw;->ecv:Ldef/chq;

    invoke-virtual {v0, p1}, Ldef/chq;->l(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
