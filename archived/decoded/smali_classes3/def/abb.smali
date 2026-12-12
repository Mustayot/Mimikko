.class public Ldef/abb;
.super Ljava/lang/Object;
.source "Movie.java"


# instance fields
.field aLu:Ldef/ahe;

.field baL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abf;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    sget-object v0, Ldef/ahe;->boY:Ldef/ahe;

    iput-object v0, p0, Ldef/abb;->aLu:Ldef/ahe;

    .line 36
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ldef/abb;->baL:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/abf;",
            ">;)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    sget-object v0, Ldef/ahe;->boY:Ldef/ahe;

    iput-object v0, p0, Ldef/abb;->aLu:Ldef/ahe;

    .line 36
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ldef/abb;->baL:Ljava/util/List;

    .line 33
    iput-object p1, p0, Ldef/abb;->baL:Ljava/util/List;

    return-void
.end method

.method public static o(JJ)J
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_0

    return-wide p0

    .line 107
    :cond_0
    rem-long/2addr p0, p2

    invoke-static {p2, p3, p0, p1}, Ldef/abb;->o(JJ)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method public CE()J
    .locals 5

    .line 88
    invoke-virtual {p0}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->CE()J

    move-result-wide v0

    .line 89
    invoke-virtual {p0}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    return-wide v0

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/abf;

    .line 90
    invoke-interface {v3}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->CE()J

    move-result-wide v3

    invoke-static {v3, v4, v0, v1}, Ldef/abb;->o(JJ)J

    move-result-wide v0

    goto :goto_0
.end method

.method public CK()Ldef/ahe;
    .locals 1

    .line 96
    iget-object v0, p0, Ldef/abb;->aLu:Ldef/ahe;

    return-object v0
.end method

.method public CL()J
    .locals 7

    .line 70
    iget-object v0, p0, Ldef/abb;->baL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    return-wide v1

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/abf;

    .line 71
    invoke-interface {v3}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v4

    invoke-virtual {v4}, Ldef/abg;->DK()J

    move-result-wide v4

    cmp-long v6, v1, v4

    if-gez v6, :cond_0

    invoke-interface {v3}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v1

    invoke-virtual {v1}, Ldef/abg;->DK()J

    move-result-wide v1

    goto :goto_0
.end method

.method public JX()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abf;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Ldef/abb;->baL:Ljava/util/List;

    return-object v0
.end method

.method public O(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/abf;",
            ">;)V"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Ldef/abb;->baL:Ljava/util/List;

    return-void
.end method

.method public a(Ldef/abf;)V
    .locals 3

    .line 49
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->DK()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ldef/abb;->bh(J)Ldef/abf;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 51
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {p0}, Ldef/abb;->CL()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/abg;->av(J)V

    .line 53
    :cond_0
    iget-object v0, p0, Ldef/abb;->baL:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Ldef/ahe;)V
    .locals 0

    .line 100
    iput-object p1, p0, Ldef/abb;->aLu:Ldef/ahe;

    return-void
.end method

.method public bh(J)Ldef/abf;
    .locals 5

    .line 78
    iget-object v0, p0, Ldef/abb;->baL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/abf;

    .line 79
    invoke-interface {v1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->DK()J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-nez v4, :cond_0

    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    const-string v0, "Movie{ "

    .line 60
    iget-object v1, p0, Ldef/abb;->baL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 60
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 61
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "track_"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->DK()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
