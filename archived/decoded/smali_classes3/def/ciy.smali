.class public Ldef/ciy;
.super Ldef/cir;
.source "Query.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ciy$a;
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
.field private final edY:Ldef/ciy$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ciy$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field private volatile edZ:Ldef/cje;

.field private volatile eea:Ldef/cje;


# direct methods
.method private constructor <init>(Ldef/ciy$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ciy$a<",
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

    .line 74
    invoke-direct/range {v0 .. v5}, Ldef/cir;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V

    .line 75
    iput-object p1, p0, Ldef/ciy;->edY:Ldef/ciy$a;

    return-void
.end method

.method synthetic constructor <init>(Ldef/ciy$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;IILdef/ciy$1;)V
    .locals 0

    .line 37
    invoke-direct/range {p0 .. p6}, Ldef/ciy;-><init>(Ldef/ciy$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V

    return-void
.end method

.method static b(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;II)Ldef/ciy;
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
            "Ldef/ciy<",
            "TT2;>;"
        }
    .end annotation

    .line 62
    new-instance v6, Ldef/ciy$a;

    invoke-static {p2}, Ldef/ciy;->as([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object v3

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Ldef/ciy$a;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V

    .line 64
    invoke-virtual {v6}, Ldef/ciy$a;->aYD()Ldef/cip;

    move-result-object p0

    check-cast p0, Ldef/ciy;

    return-object p0
.end method

.method public static d(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;)Ldef/ciy;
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
            "Ldef/ciy<",
            "TT2;>;"
        }
    .end annotation

    const/4 v0, -0x1

    .line 57
    invoke-static {p0, p1, p2, v0, v0}, Ldef/ciy;->b(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;II)Ldef/ciy;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public synthetic a(ILjava/lang/Boolean;)Ldef/cip;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Ldef/ciy;->e(ILjava/lang/Boolean;)Ldef/ciy;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(ILjava/util/Date;)Ldef/cip;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Ldef/ciy;->e(ILjava/util/Date;)Ldef/ciy;

    move-result-object p1

    return-object p1
.end method

.method public aYS()Ldef/cis;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cis<",
            "TT;>;"
        }
    .end annotation

    .line 118
    invoke-virtual {p0}, Ldef/ciy;->aYW()Ldef/cix;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cix;->aYT()Ldef/cis;

    move-result-object v0

    return-object v0
.end method

.method public aYU()Ldef/ciy;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Ldef/ciy;->edY:Ldef/ciy$a;

    invoke-virtual {v0, p0}, Ldef/ciy$a;->a(Ldef/cip;)Ldef/cip;

    move-result-object v0

    check-cast v0, Ldef/ciy;

    return-object v0
.end method

.method public aYV()Ldef/cix;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cix<",
            "TT;>;"
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Ldef/ciy;->aYC()V

    .line 99
    iget-object v0, p0, Ldef/ciy;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    iget-object v1, p0, Ldef/ciy;->sql:Ljava/lang/String;

    iget-object v2, p0, Ldef/ciy;->edF:[Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 100
    new-instance v1, Ldef/cix;

    iget-object v2, p0, Ldef/ciy;->edE:Ldef/chw;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v0, v3}, Ldef/cix;-><init>(Ldef/chw;Landroid/database/Cursor;Z)V

    return-object v1
.end method

.method public aYW()Ldef/cix;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cix<",
            "TT;>;"
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Ldef/ciy;->aYC()V

    .line 109
    iget-object v0, p0, Ldef/ciy;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    iget-object v1, p0, Ldef/ciy;->sql:Ljava/lang/String;

    iget-object v2, p0, Ldef/ciy;->edF:[Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 110
    new-instance v1, Ldef/cix;

    iget-object v2, p0, Ldef/ciy;->edE:Ldef/chw;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Ldef/cix;-><init>(Ldef/chw;Landroid/database/Cursor;Z)V

    return-object v1
.end method

.method public aYX()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Ldef/ciy;->aYC()V

    .line 129
    iget-object v0, p0, Ldef/ciy;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    iget-object v1, p0, Ldef/ciy;->sql:Ljava/lang/String;

    iget-object v2, p0, Ldef/ciy;->edF:[Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 130
    iget-object v1, p0, Ldef/ciy;->edE:Ldef/chw;

    invoke-virtual {v1, v0}, Ldef/chw;->j(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public aYY()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 140
    invoke-virtual {p0}, Ldef/ciy;->aYX()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 142
    :cond_0
    new-instance v0, Ldef/cht;

    const-string v1, "No entity found for query"

    invoke-direct {v0, v1}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public aYZ()Ldef/cje;
    .locals 1
    .annotation build Ldef/cib;
    .end annotation

    .line 171
    iget-object v0, p0, Ldef/ciy;->edZ:Ldef/cje;

    if-nez v0, :cond_0

    .line 172
    new-instance v0, Ldef/cje;

    invoke-direct {v0, p0}, Ldef/cje;-><init>(Ldef/ciy;)V

    iput-object v0, p0, Ldef/ciy;->edZ:Ldef/cje;

    .line 174
    :cond_0
    iget-object v0, p0, Ldef/ciy;->edZ:Ldef/cje;

    return-object v0
.end method

.method public aZa()Ldef/cje;
    .locals 2
    .annotation build Ldef/cib;
    .end annotation

    .line 186
    iget-object v0, p0, Ldef/ciy;->eea:Ldef/cje;

    if-nez v0, :cond_0

    .line 187
    new-instance v0, Ldef/cje;

    invoke-static {}, Lrx/schedulers/Schedulers;->io()Lrx/Scheduler;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/cje;-><init>(Ldef/ciy;Lrx/Scheduler;)V

    iput-object v0, p0, Ldef/ciy;->eea:Ldef/cje;

    .line 189
    :cond_0
    iget-object v0, p0, Ldef/ciy;->eea:Ldef/cje;

    return-object v0
.end method

.method public e(ILjava/lang/Boolean;)Ldef/ciy;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Boolean;",
            ")",
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation

    .line 159
    invoke-super {p0, p1, p2}, Ldef/cir;->a(ILjava/lang/Boolean;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/ciy;

    return-object p1
.end method

.method public e(ILjava/util/Date;)Ldef/ciy;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Date;",
            ")",
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation

    .line 154
    invoke-super {p0, p1, p2}, Ldef/cir;->a(ILjava/util/Date;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/ciy;

    return-object p1
.end method

.method public list()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Ldef/ciy;->aYC()V

    .line 88
    iget-object v0, p0, Ldef/ciy;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    iget-object v1, p0, Ldef/ciy;->sql:Ljava/lang/String;

    iget-object v2, p0, Ldef/ciy;->edF:[Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 89
    iget-object v1, p0, Ldef/ciy;->edE:Ldef/chw;

    invoke-virtual {v1, v0}, Ldef/chw;->l(Landroid/database/Cursor;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public synthetic m(ILjava/lang/Object;)Ldef/cip;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Ldef/ciy;->r(ILjava/lang/Object;)Ldef/ciy;

    move-result-object p1

    return-object p1
.end method

.method public synthetic n(ILjava/lang/Object;)Ldef/cir;
    .locals 0

    .line 37
    invoke-virtual {p0, p1, p2}, Ldef/ciy;->r(ILjava/lang/Object;)Ldef/ciy;

    move-result-object p1

    return-object p1
.end method

.method public r(ILjava/lang/Object;)Ldef/ciy;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Ldef/ciy<",
            "TT;>;"
        }
    .end annotation

    .line 149
    invoke-super {p0, p1, p2}, Ldef/cir;->n(ILjava/lang/Object;)Ldef/cir;

    move-result-object p1

    check-cast p1, Ldef/ciy;

    return-object p1
.end method

.method public bridge synthetic sZ(I)V
    .locals 0

    .line 37
    invoke-super {p0, p1}, Ldef/cir;->sZ(I)V

    return-void
.end method

.method public bridge synthetic setOffset(I)V
    .locals 0

    .line 37
    invoke-super {p0, p1}, Ldef/cir;->setOffset(I)V

    return-void
.end method
