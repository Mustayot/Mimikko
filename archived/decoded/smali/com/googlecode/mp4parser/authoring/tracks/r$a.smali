.class Lcom/googlecode/mp4parser/authoring/tracks/r$a;
.super Ljava/util/AbstractList;
.source "ReplaceSampleTrack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/mp4parser/authoring/tracks/r;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ldef/abd;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bfN:Lcom/googlecode/mp4parser/authoring/tracks/r;


# direct methods
.method private constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/r;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/r$a;->bfN:Lcom/googlecode/mp4parser/authoring/tracks/r;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/r;Lcom/googlecode/mp4parser/authoring/tracks/r$a;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/r$a;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/r;)V

    return-void
.end method


# virtual methods
.method public eg(I)Ldef/abd;
    .locals 5

    .line 93
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r$a;->bfN:Lcom/googlecode/mp4parser/authoring/tracks/r;

    invoke-static {v0}, Lcom/googlecode/mp4parser/authoring/tracks/r;->a(Lcom/googlecode/mp4parser/authoring/tracks/r;)J

    move-result-wide v0

    int-to-long v2, p1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 94
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/r$a;->bfN:Lcom/googlecode/mp4parser/authoring/tracks/r;

    invoke-static {p1}, Lcom/googlecode/mp4parser/authoring/tracks/r;->b(Lcom/googlecode/mp4parser/authoring/tracks/r;)Ldef/abd;

    move-result-object p1

    return-object p1

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r$a;->bfN:Lcom/googlecode/mp4parser/authoring/tracks/r;

    iget-object v0, v0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/abd;

    return-object p1
.end method

.method public synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/r$a;->eg(I)Ldef/abd;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r$a;->bfN:Lcom/googlecode/mp4parser/authoring/tracks/r;

    iget-object v0, v0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
