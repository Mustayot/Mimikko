.class public Ldef/bne;
.super Ldef/we;
.source "WebVTTSampleEntry.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "wvtt"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "wvtt"

    .line 19
    invoke-direct {p0, v0}, Ldef/we;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    invoke-virtual {p0, p1, p3, p4, p5}, Ldef/bne;->a(Ldef/aap;JLdef/si;)V

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Ldef/bne;->JD()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 30
    invoke-virtual {p0, p1}, Ldef/bne;->b(Ljava/nio/channels/WritableByteChannel;)V

    return-void
.end method

.method public aEA()Ldef/bnf;
    .locals 1

    const-string v0, "vlab"

    .line 38
    invoke-static {p0, v0}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v0

    check-cast v0, Ldef/bnf;

    return-object v0
.end method

.method public aEz()Ldef/bnd;
    .locals 1

    const-string v0, "vttC"

    .line 34
    invoke-static {p0, v0}, Ldef/ahf;->a(Ldef/aam;Ljava/lang/String;)Ldef/sv;

    move-result-object v0

    check-cast v0, Ldef/bnd;

    return-object v0
.end method
