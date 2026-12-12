.class public Ldef/bng;
.super Ldef/aay;
.source "WebVTTTrack.java"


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

.field dzA:Ldef/bne;

.field dzz:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ldef/aap;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bng;->aNE:Ljava/util/List;

    .line 28
    new-instance v0, Ldef/bne;

    invoke-direct {v0}, Ldef/bne;-><init>()V

    iput-object v0, p0, Ldef/bng;->dzA:Ldef/bne;

    .line 29
    iget-object v0, p0, Ldef/bng;->dzA:Ldef/bne;

    new-instance v1, Ldef/bnd;

    invoke-direct {v1}, Ldef/bnd;-><init>()V

    invoke-virtual {v0, v1}, Ldef/bne;->b(Ldef/sv;)V

    .line 30
    iget-object v0, p0, Ldef/bng;->dzA:Ldef/bne;

    new-instance v1, Ldef/bnf;

    invoke-direct {v1}, Ldef/bnf;-><init>()V

    invoke-virtual {v0, v1}, Ldef/bne;->b(Ldef/sv;)V

    .line 32
    invoke-interface {p1}, Ldef/aap;->size()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/agv;->bA(J)I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    invoke-interface {p1, v2, v3, v0, v1}, Ldef/aap;->l(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 33
    invoke-interface {p1}, Ldef/aap;->size()J

    move-result-wide v1

    invoke-static {v1, v2}, Ldef/agv;->bA(J)I

    move-result p1

    new-array p1, p1, [B

    .line 34
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 35
    invoke-static {p1}, Ldef/sr;->y([B)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\r?\\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bng;->dzz:[Ljava/lang/String;

    const-string p1, ""

    const/4 v0, 0x0

    .line 40
    :goto_0
    iget-object v1, p0, Ldef/bng;->dzz:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Ldef/bng;->dzz:[Ljava/lang/String;

    aget-object p1, p1, v0

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 42
    iget-object v1, p0, Ldef/bng;->dzz:[Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Ldef/bng;->dzz:[Ljava/lang/String;

    add-int/lit8 v3, v0, 0x2

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 47
    :goto_1
    iget-object p1, p0, Ldef/bng;->dzz:[Ljava/lang/String;

    array-length p1, p1

    if-lt v0, p1, :cond_1

    goto :goto_2

    .line 48
    :cond_1
    iget-object p1, p0, Ldef/bng;->dzz:[Ljava/lang/String;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    :goto_2
    return-void

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    move v0, v2

    goto :goto_0
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    const/4 v0, 0x0

    .line 61
    new-array v0, v0, [J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    const/4 v0, 0x0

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

    const/4 v0, 0x0

    return-object v0
.end method
