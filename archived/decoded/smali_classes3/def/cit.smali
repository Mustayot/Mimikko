.class public Ldef/cit;
.super Ldef/cip;
.source "CountQuery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cit$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cip<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final edL:Ldef/cit$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/cit$a<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ldef/cit$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cit$a<",
            "TT;>;",
            "Ldef/chq<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p2, p3, p4}, Ldef/cip;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    .line 48
    iput-object p1, p0, Ldef/cit;->edL:Ldef/cit$a;

    return-void
.end method

.method synthetic constructor <init>(Ldef/cit$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;Ldef/cit$1;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/cit;-><init>(Ldef/cit$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method static a(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;)Ldef/cit;
    .locals 2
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
            "Ldef/cit<",
            "TT2;>;"
        }
    .end annotation

    .line 40
    new-instance v0, Ldef/cit$a;

    invoke-static {p2}, Ldef/cit;->as([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ldef/cit$a;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;Ldef/cit$1;)V

    .line 41
    invoke-virtual {v0}, Ldef/cit$a;->aYD()Ldef/cip;

    move-result-object p0

    check-cast p0, Ldef/cit;

    return-object p0
.end method


# virtual methods
.method public synthetic a(ILjava/lang/Boolean;)Ldef/cip;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Ldef/cit;->b(ILjava/lang/Boolean;)Ldef/cit;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(ILjava/util/Date;)Ldef/cip;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Ldef/cit;->b(ILjava/util/Date;)Ldef/cit;

    move-result-object p1

    return-object p1
.end method

.method public aYF()Ldef/cit;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cit<",
            "TT;>;"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Ldef/cit;->edL:Ldef/cit$a;

    invoke-virtual {v0, p0}, Ldef/cit$a;->a(Ldef/cip;)Ldef/cip;

    move-result-object v0

    check-cast v0, Ldef/cit;

    return-object v0
.end method

.method public b(ILjava/lang/Boolean;)Ldef/cit;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Boolean;",
            ")",
            "Ldef/cit<",
            "TT;>;"
        }
    .end annotation

    .line 86
    invoke-super {p0, p1, p2}, Ldef/cip;->a(ILjava/lang/Boolean;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/cit;

    return-object p1
.end method

.method public b(ILjava/util/Date;)Ldef/cit;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Date;",
            ")",
            "Ldef/cit<",
            "TT;>;"
        }
    .end annotation

    .line 81
    invoke-super {p0, p1, p2}, Ldef/cip;->a(ILjava/util/Date;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/cit;

    return-object p1
.end method

.method public count()J
    .locals 4

    .line 57
    invoke-virtual {p0}, Ldef/cit;->aYC()V

    .line 58
    iget-object v0, p0, Ldef/cit;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    iget-object v1, p0, Ldef/cit;->sql:Ljava/lang/String;

    iget-object v2, p0, Ldef/cit;->edF:[Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 60
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 62
    invoke-interface {v0}, Landroid/database/Cursor;->isLast()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 64
    invoke-interface {v0}, Landroid/database/Cursor;->getColumnCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    .line 67
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    return-wide v1

    .line 65
    :cond_0
    :try_start_1
    new-instance v1, Ldef/cht;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected column count: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Landroid/database/Cursor;->getColumnCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v1

    .line 63
    :cond_1
    new-instance v1, Ldef/cht;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected row count: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v1

    .line 61
    :cond_2
    new-instance v1, Ldef/cht;

    const-string v2, "No result for count"

    invoke-direct {v1, v2}, Ldef/cht;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    .line 69
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    throw v1
.end method

.method public synthetic m(ILjava/lang/Object;)Ldef/cip;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Ldef/cit;->o(ILjava/lang/Object;)Ldef/cit;

    move-result-object p1

    return-object p1
.end method

.method public o(ILjava/lang/Object;)Ldef/cit;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Ldef/cit<",
            "TT;>;"
        }
    .end annotation

    .line 76
    invoke-super {p0, p1, p2}, Ldef/cip;->m(ILjava/lang/Object;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/cit;

    return-object p1
.end method
