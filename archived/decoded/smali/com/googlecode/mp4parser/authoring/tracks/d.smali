.class public Lcom/googlecode/mp4parser/authoring/tracks/d;
.super Ldef/aay;
.source "Amf0Track.java"


# instance fields
.field private baT:Ldef/abg;

.field bcs:Ljava/util/SortedMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedMap<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)V"
        }
    .end annotation

    const-string v0, "amf0"

    .line 48
    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 37
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/d$1;

    invoke-direct {v0, p0}, Lcom/googlecode/mp4parser/authoring/tracks/d$1;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/d;)V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->bcs:Ljava/util/SortedMap;

    .line 39
    new-instance v0, Ldef/abg;

    invoke-direct {v0}, Ldef/abg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->baT:Ldef/abg;

    .line 49
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0, p1}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->bcs:Ljava/util/SortedMap;

    .line 50
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 51
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 52
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->baT:Ldef/abg;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, v0, v1}, Ldef/abg;->ai(J)V

    .line 53
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->baT:Ldef/abg;

    const-string v0, "eng"

    invoke-virtual {p1, v0}, Ldef/abg;->setLanguage(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 3

    .line 69
    new-instance v0, Ldef/uk;

    invoke-direct {v0}, Ldef/uk;-><init>()V

    .line 70
    new-instance v1, Ldef/ach;

    invoke-direct {v1}, Ldef/ach;-><init>()V

    const/4 v2, 0x1

    .line 71
    invoke-virtual {v1, v2}, Ldef/ach;->eh(I)V

    .line 72
    invoke-virtual {v0, v1}, Ldef/uk;->b(Ldef/sv;)V

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 57
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 58
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->bcs:Ljava/util/SortedMap;

    invoke-interface {v1}, Ljava/util/SortedMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v0

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 59
    new-instance v3, Ldef/abe;

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {v3, v2}, Ldef/abe;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public JZ()[J
    .locals 7

    .line 77
    new-instance v0, Ljava/util/LinkedList;

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->bcs:Ljava/util/SortedMap;

    invoke-interface {v1}, Ljava/util/SortedMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 78
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 79
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    new-array v1, v1, [J

    const/4 v2, 0x0

    .line 81
    :goto_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    return-object v1

    .line 82
    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    sub-long/2addr v3, v5

    .line 84
    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/d;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "data"

    return-object v0
.end method
