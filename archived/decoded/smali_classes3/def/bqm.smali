.class public Ldef/bqm;
.super Ldef/bqo;
.source "Collate.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bqo<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final dFK:Lio/requery/query/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/l<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lio/requery/query/l;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TT;>;)V"
        }
    .end annotation

    const-string v0, "collate"

    .line 26
    invoke-interface {p1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 27
    iput-object p1, p0, Ldef/bqm;->dFK:Lio/requery/query/l;

    return-void
.end method

.method public static G(Lio/requery/query/l;)Ldef/bqm;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/l<",
            "TC;>;)",
            "Ldef/bqm<",
            "TC;>;"
        }
    .end annotation

    .line 31
    new-instance v0, Ldef/bqm;

    invoke-direct {v0, p0}, Ldef/bqm;-><init>(Lio/requery/query/l;)V

    return-object v0
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x1

    .line 36
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ldef/bqm;->dFK:Lio/requery/query/l;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method
