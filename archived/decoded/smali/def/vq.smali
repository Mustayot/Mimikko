.class public Ldef/vq;
.super Ldef/aam;
.source "MovieFragmentBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "moof"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "moof"

    .line 37
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public CH()[J
    .locals 5

    .line 69
    const-class v0, Ldef/vy;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ldef/vq;->a(Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object v0

    .line 70
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [J

    .line 71
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_0

    return-object v2

    .line 72
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/vy;

    .line 73
    invoke-virtual {v3}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v3

    invoke-virtual {v3}, Ldef/vz;->DK()J

    move-result-wide v3

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public Em()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/vz;",
            ">;"
        }
    .end annotation

    .line 79
    const-class v0, Ldef/vz;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Ldef/vq;->a(Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public En()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/wb;",
            ">;"
        }
    .end annotation

    .line 83
    const-class v0, Ldef/wb;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Ldef/vq;->a(Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public Eo()Ldef/aap;
    .locals 1

    .line 87
    iget-object v0, p0, Ldef/vq;->aND:Ldef/aap;

    return-object v0
.end method

.method public a(Ldef/uj;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/uj;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    invoke-virtual {p1}, Ldef/uj;->Cg()Ljava/util/List;

    move-result-object p1

    .line 46
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v1, 0x1

    move-wide v3, v1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/uj$a;

    .line 47
    invoke-virtual {v5}, Ldef/uj$a;->De()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_1

    .line 48
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    const/4 v5, 0x0

    add-long/2addr v3, v1

    goto :goto_0
.end method

.method public getTrackCount()I
    .locals 2

    .line 58
    const-class v0, Ldef/vy;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ldef/vq;->a(Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
