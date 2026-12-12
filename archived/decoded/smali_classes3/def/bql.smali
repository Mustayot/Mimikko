.class public Ldef/bql;
.super Ldef/bqo;
.source "Coalesce.java"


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
.field private final dHa:[Lio/requery/query/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lio/requery/query/l<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>([Lio/requery/query/l;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/query/l<",
            "TT;>;)V"
        }
    .end annotation

    const-string v0, "coalesce"

    const/4 v1, 0x0

    .line 26
    aget-object v1, p1, v1

    invoke-interface {v1}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 27
    iput-object p1, p0, Ldef/bql;->dHa:[Lio/requery/query/l;

    return-void
.end method

.method public static varargs h([Lio/requery/query/l;)Ldef/bql;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C:",
            "Ljava/lang/Object;",
            ">([",
            "Lio/requery/query/l<",
            "TC;>;)",
            "Ldef/bql<",
            "TC;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 32
    new-instance v0, Ldef/bql;

    invoke-direct {v0, p0}, Ldef/bql;-><init>([Lio/requery/query/l;)V

    return-object v0
.end method


# virtual methods
.method public synthetic aIf()[Ljava/lang/Object;
    .locals 1

    .line 21
    invoke-virtual {p0}, Ldef/bql;->aJd()[Lio/requery/query/l;

    move-result-object v0

    return-object v0
.end method

.method public aJd()[Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lio/requery/query/l<",
            "*>;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Ldef/bql;->dHa:[Lio/requery/query/l;

    return-object v0
.end method
