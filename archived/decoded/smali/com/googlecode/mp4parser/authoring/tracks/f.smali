.class public Lcom/googlecode/mp4parser/authoring/tracks/f;
.super Ldef/abh;
.source "Avc1ToAvc3TrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/f$a;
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

.field bcu:Ldef/uk;

.field bcv:Ldef/bms;


# direct methods
.method public constructor <init>(Ldef/abf;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1}, Ldef/abh;-><init>(Ldef/abf;)V

    const-string v0, "avc1"

    .line 39
    invoke-interface {p1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v1

    invoke-virtual {v1}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v1

    invoke-virtual {v1}, Ldef/we;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 43
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 44
    invoke-interface {p1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v1

    invoke-static {v0}, Ljava/nio/channels/Channels;->newChannel(Ljava/io/OutputStream;)Ljava/nio/channels/WritableByteChannel;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/uk;->a(Ljava/nio/channels/WritableByteChannel;)V

    .line 45
    new-instance v1, Ldef/sl;

    new-instance v2, Ldef/aat;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {v2, v0}, Ldef/aat;-><init>([B)V

    invoke-direct {v1, v2}, Ldef/sl;-><init>(Ldef/aap;)V

    const-string v0, "stsd"

    .line 46
    invoke-static {v1, v0}, Ldef/ahf;->a(Ldef/tb;Ljava/lang/String;)Ldef/sv;

    move-result-object v0

    check-cast v0, Ldef/uk;

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/f;->bcu:Ldef/uk;

    .line 47
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/f;->bcu:Ldef/uk;

    invoke-virtual {v0}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v0

    check-cast v0, Ldef/wl;

    const-string v1, "avc3"

    invoke-virtual {v0, v1}, Ldef/wl;->setType(Ljava/lang/String;)V

    .line 49
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/f;->bcu:Ldef/uk;

    const-string v1, "avc./avcC"

    invoke-static {v0, v1}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v0

    check-cast v0, Ldef/bms;

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/f;->bcv:Ldef/bms;

    .line 51
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/f$a;

    invoke-interface {p1}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/f$a;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/f;Ljava/util/List;)V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/f;->aNE:Ljava/util/List;

    return-void

    .line 40
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Only avc1 tracks can be converted to avc3 tracks"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/f;->bcu:Ldef/uk;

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

    .line 59
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/f;->aNE:Ljava/util/List;

    return-object v0
.end method
