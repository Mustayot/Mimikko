.class public Ldef/wd;
.super Ljava/util/AbstractList;
.source "SampleList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ldef/abd;",
        ">;"
    }
.end annotation


# instance fields
.field aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public varargs constructor <init>(Ldef/ux;[Ldef/sl;)V
    .locals 4

    .line 26
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 27
    invoke-virtual {p1}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v0

    check-cast v0, Ldef/sv;

    invoke-interface {v0}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v0

    .line 29
    invoke-virtual {p1}, Ldef/ux;->BV()Ldef/tb;

    move-result-object v1

    const-class v2, Ldef/vo;

    invoke-interface {v1, v2}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 30
    array-length p2, p2

    if-gtz p2, :cond_0

    .line 33
    new-instance p2, Ldef/abr;

    invoke-virtual {p1}, Ldef/ux;->DI()Ldef/uy;

    move-result-object p1

    invoke-virtual {p1}, Ldef/uy;->DK()J

    move-result-wide v1

    invoke-direct {p2, v1, v2, v0}, Ldef/abr;-><init>(JLdef/tb;)V

    iput-object p2, p0, Ldef/wd;->aNE:Ljava/util/List;

    goto :goto_0

    .line 31
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "The TrackBox comes from a standard MP4 file. Only use the additionalFragments param if you are dealing with ( fragmented MP4 files AND additional fragments in standalone files )"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 35
    :cond_1
    new-instance v1, Ldef/abs;

    invoke-virtual {p1}, Ldef/ux;->DI()Ldef/uy;

    move-result-object p1

    invoke-virtual {p1}, Ldef/uy;->DK()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, v0, p2}, Ldef/abs;-><init>(JLdef/tb;[Ldef/sl;)V

    iput-object v1, p0, Ldef/wd;->aNE:Ljava/util/List;

    :goto_0
    return-void
.end method


# virtual methods
.method public eg(I)Ldef/abd;
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/wd;->aNE:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/abd;

    return-object p1
.end method

.method public synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Ldef/wd;->eg(I)Ldef/abd;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 46
    iget-object v0, p0, Ldef/wd;->aNE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
