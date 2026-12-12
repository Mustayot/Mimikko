.class public Ldef/ciu;
.super Ldef/cir;
.source "CursorQuery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ciu$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cir<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final edM:Ldef/ciu$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ciu$a<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ldef/ciu$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ciu$a<",
            "TT;>;",
            "Ldef/chq<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move v5, p6

    .line 65
    invoke-direct/range {v0 .. v5}, Ldef/cir;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V

    .line 66
    iput-object p1, p0, Ldef/ciu;->edM:Ldef/ciu$a;

    return-void
.end method

.method synthetic constructor <init>(Ldef/ciu$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;IILdef/ciu$1;)V
    .locals 0

    .line 31
    invoke-direct/range {p0 .. p6}, Ldef/ciu;-><init>(Ldef/ciu$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V

    return-void
.end method

.method static a(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;II)Ldef/ciu;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chq<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            "II)",
            "Ldef/ciu<",
            "TT2;>;"
        }
    .end annotation

    .line 56
    new-instance v6, Ldef/ciu$a;

    invoke-static {p2}, Ldef/ciu;->as([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v3

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Ldef/ciu$a;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V

    .line 58
    invoke-virtual {v6}, Ldef/ciu$a;->aYD()Ldef/cip;

    move-result-object p0

    check-cast p0, Ldef/ciu;

    return-object p0
.end method

.method public static b(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;)Ldef/ciu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chq<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ldef/ciu<",
            "TT2;>;"
        }
    .end annotation

    const/4 v0, -0x1

    .line 51
    invoke-static {p0, p1, p2, v0, v0}, Ldef/ciu;->a(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;II)Ldef/ciu;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public synthetic a(ILjava/lang/Boolean;)Ldef/cip;
    .locals 0

    .line 31
    invoke-virtual {p0, p1, p2}, Ldef/ciu;->c(ILjava/lang/Boolean;)Ldef/ciu;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(ILjava/util/Date;)Ldef/cip;
    .locals 0

    .line 31
    invoke-virtual {p0, p1, p2}, Ldef/ciu;->c(ILjava/util/Date;)Ldef/ciu;

    move-result-object p1

    return-object p1
.end method

.method public aYH()Ldef/ciu;
    .locals 1

    .line 70
    iget-object v0, p0, Ldef/ciu;->edM:Ldef/ciu$a;

    invoke-virtual {v0, p0}, Ldef/ciu$a;->a(Ldef/cip;)Ldef/cip;

    move-result-object v0

    check-cast v0, Ldef/ciu;

    return-object v0
.end method

.method public aYI()Landroid/database/Cursor;
    .locals 3

    .line 75
    invoke-virtual {p0}, Ldef/ciu;->aYC()V

    .line 76
    iget-object v0, p0, Ldef/ciu;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    iget-object v1, p0, Ldef/ciu;->sql:Ljava/lang/String;

    iget-object v2, p0, Ldef/ciu;->edF:[Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public c(ILjava/lang/Boolean;)Ldef/ciu;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Boolean;",
            ")",
            "Ldef/ciu<",
            "TT;>;"
        }
    .end annotation

    .line 92
    invoke-super {p0, p1, p2}, Ldef/cir;->a(ILjava/lang/Boolean;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/ciu;

    return-object p1
.end method

.method public c(ILjava/util/Date;)Ldef/ciu;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Date;",
            ")",
            "Ldef/ciu<",
            "TT;>;"
        }
    .end annotation

    .line 87
    invoke-super {p0, p1, p2}, Ldef/cir;->a(ILjava/util/Date;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/ciu;

    return-object p1
.end method

.method public synthetic m(ILjava/lang/Object;)Ldef/cip;
    .locals 0

    .line 31
    invoke-virtual {p0, p1, p2}, Ldef/ciu;->p(ILjava/lang/Object;)Ldef/ciu;

    move-result-object p1

    return-object p1
.end method

.method public synthetic n(ILjava/lang/Object;)Ldef/cir;
    .locals 0

    .line 31
    invoke-virtual {p0, p1, p2}, Ldef/ciu;->p(ILjava/lang/Object;)Ldef/ciu;

    move-result-object p1

    return-object p1
.end method

.method public p(ILjava/lang/Object;)Ldef/ciu;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Ldef/ciu<",
            "TT;>;"
        }
    .end annotation

    .line 82
    invoke-super {p0, p1, p2}, Ldef/cir;->n(ILjava/lang/Object;)Ldef/cir;

    move-result-object p1

    check-cast p1, Ldef/ciu;

    return-object p1
.end method

.method public bridge synthetic sZ(I)V
    .locals 0

    .line 31
    invoke-super {p0, p1}, Ldef/cir;->sZ(I)V

    return-void
.end method

.method public bridge synthetic setOffset(I)V
    .locals 0

    .line 31
    invoke-super {p0, p1}, Ldef/cir;->setOffset(I)V

    return-void
.end method
