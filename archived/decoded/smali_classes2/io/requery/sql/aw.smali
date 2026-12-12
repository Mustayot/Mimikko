.class Lio/requery/sql/aw;
.super Lio/requery/sql/as;
.source "RawEntityQuery.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/sql/aw$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:TS;S:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/sql/as;",
        "Ldef/btu<",
        "Lio/requery/query/aj<",
        "TE;>;>;"
    }
.end annotation


# instance fields
.field private final dCW:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dHI:Lio/requery/sql/u;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/u<",
            "TE;TS;>;"
        }
    .end annotation
.end field

.field private final dJP:Lio/requery/sql/f;

.field private final sql:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/requery/sql/s;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/s<",
            "TS;>;",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, v0}, Lio/requery/sql/as;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    .line 55
    new-instance v0, Lio/requery/sql/ap;

    invoke-direct {v0, p3, p4}, Lio/requery/sql/ap;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lio/requery/sql/ap;->aKw()Lio/requery/sql/ap;

    move-result-object p3

    .line 56
    iget-object p4, p0, Lio/requery/sql/aw;->dJE:Lio/requery/sql/bb;

    invoke-interface {p4}, Lio/requery/sql/bb;->aJK()Lio/requery/meta/f;

    move-result-object p4

    invoke-interface {p4, p2}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object p4

    iput-object p4, p0, Lio/requery/sql/aw;->dCW:Lio/requery/meta/r;

    .line 57
    invoke-virtual {p3}, Lio/requery/sql/ap;->aKv()Ljava/lang/String;

    move-result-object p4

    iput-object p4, p0, Lio/requery/sql/aw;->sql:Ljava/lang/String;

    .line 58
    invoke-interface {p1, p2}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object p1

    iput-object p1, p0, Lio/requery/sql/aw;->dHI:Lio/requery/sql/u;

    .line 59
    new-instance p1, Lio/requery/sql/f;

    invoke-virtual {p3}, Lio/requery/sql/ap;->aKu()[Ljava/lang/Object;

    move-result-object p2

    invoke-direct {p1, p2}, Lio/requery/sql/f;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lio/requery/sql/aw;->dJP:Lio/requery/sql/f;

    return-void
.end method

.method static synthetic a(Lio/requery/sql/aw;)Ljava/lang/String;
    .locals 0

    .line 45
    iget-object p0, p0, Lio/requery/sql/aw;->sql:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lio/requery/sql/aw;)Lio/requery/sql/f;
    .locals 0

    .line 45
    iget-object p0, p0, Lio/requery/sql/aw;->dJP:Lio/requery/sql/f;

    return-object p0
.end method

.method static synthetic c(Lio/requery/sql/aw;)Lio/requery/meta/r;
    .locals 0

    .line 45
    iget-object p0, p0, Lio/requery/sql/aw;->dCW:Lio/requery/meta/r;

    return-object p0
.end method

.method static synthetic d(Lio/requery/sql/aw;)Lio/requery/sql/u;
    .locals 0

    .line 45
    iget-object p0, p0, Lio/requery/sql/aw;->dHI:Lio/requery/sql/u;

    return-object p0
.end method


# virtual methods
.method public aKO()Lio/requery/query/aj;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 66
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/aw;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->getConnection()Ljava/sql/Connection;

    move-result-object v1

    .line 67
    iget-object v2, p0, Lio/requery/sql/aw;->sql:Ljava/lang/String;

    invoke-virtual {p0, v2, v1}, Lio/requery/sql/aw;->a(Ljava/lang/String;Ljava/sql/Connection;)Ljava/sql/PreparedStatement;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 68
    :try_start_1
    iget-object v2, p0, Lio/requery/sql/aw;->dJP:Lio/requery/sql/f;

    invoke-virtual {p0, v1, v2}, Lio/requery/sql/aw;->a(Ljava/sql/PreparedStatement;Lio/requery/sql/f;)V

    .line 69
    new-instance v2, Lio/requery/sql/aw$a;

    invoke-direct {v2, p0, v1, v0}, Lio/requery/sql/aw$a;-><init>(Lio/requery/sql/aw;Ljava/sql/PreparedStatement;Lio/requery/sql/aw$1;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v2

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v1

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    .line 71
    :goto_0
    iget-object v2, p0, Lio/requery/sql/aw;->sql:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lio/requery/sql/bi;->closing(Ljava/sql/Statement;Ljava/lang/Throwable;Ljava/lang/String;)Lio/requery/sql/bi;

    move-result-object v0

    throw v0
.end method

.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 45
    invoke-virtual {p0}, Lio/requery/sql/aw;->aKO()Lio/requery/query/aj;

    move-result-object v0

    return-object v0
.end method
