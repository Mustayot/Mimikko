.class public Ldef/bqk;
.super Ldef/bqo;
.source "Case.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bqk$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/bqo<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dGX:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/bqk$a<",
            "**>;>;"
        }
    .end annotation
.end field

.field private dGY:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TE;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldef/bqk;->dGX:Ljava/util/ArrayList;

    return-void
.end method

.method public static av(Ljava/lang/Class;)Ldef/bqk;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TS;>;)",
            "Ldef/bqk<",
            "TS;>;"
        }
    .end annotation

    .line 39
    new-instance v0, Ldef/bqk;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Ldef/bqk;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method

.method public static m(Ljava/lang/String;Ljava/lang/Class;)Ldef/bqk;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TS;>;)",
            "Ldef/bqk<",
            "TS;>;"
        }
    .end annotation

    .line 35
    new-instance v0, Ldef/bqk;

    invoke-direct {v0, p0, p1}, Ldef/bqk;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method


# virtual methods
.method public a(Lio/requery/query/f;Ljava/lang/Object;)Ldef/bqk;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/f<",
            "TU;*>;TV;)",
            "Ldef/bqk<",
            "TE;>;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Ldef/bqk;->dGX:Ljava/util/ArrayList;

    new-instance v1, Ldef/bqk$a;

    invoke-direct {v1, p1, p2}, Ldef/bqk$a;-><init>(Lio/requery/query/f;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public aIZ()Ljava/lang/Object;
    .locals 1

    .line 58
    iget-object v0, p0, Ldef/bqk;->dGY:Ljava/lang/Object;

    return-object v0
.end method

.method public aIf()[Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 54
    new-array v0, v0, [Ljava/lang/Object;

    return-object v0
.end method

.method public aJa()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ldef/bqk$a<",
            "**>;>;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Ldef/bqk;->dGX:Ljava/util/ArrayList;

    return-object v0
.end method

.method public cq(Ljava/lang/Object;)Lio/requery/query/l;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(TV;)",
            "Lio/requery/query/l<",
            "TE;>;"
        }
    .end annotation

    .line 48
    iput-object p1, p0, Ldef/bqk;->dGY:Ljava/lang/Object;

    return-object p0
.end method
