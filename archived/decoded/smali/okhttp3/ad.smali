.class public final Lokhttp3/ad;
.super Ljava/lang/Object;
.source "Response.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lokhttp3/ad$a;
    }
.end annotation


# instance fields
.field final cacheResponse:Lokhttp3/ad;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final code:I

.field private volatile dXX:Lokhttp3/d;

.field final dYd:Lokhttp3/ae;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dYe:Lokhttp3/ad;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dYf:Lokhttp3/ad;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final dYg:J

.field final dYh:J

.field final handshake:Lokhttp3/t;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field final headers:Lokhttp3/u;

.field final message:Ljava/lang/String;

.field final protocol:Lokhttp3/Protocol;

.field final request:Lokhttp3/ab;


# direct methods
.method constructor <init>(Lokhttp3/ad$a;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iget-object v0, p1, Lokhttp3/ad$a;->request:Lokhttp3/ab;

    iput-object v0, p0, Lokhttp3/ad;->request:Lokhttp3/ab;

    .line 61
    iget-object v0, p1, Lokhttp3/ad$a;->protocol:Lokhttp3/Protocol;

    iput-object v0, p0, Lokhttp3/ad;->protocol:Lokhttp3/Protocol;

    .line 62
    iget v0, p1, Lokhttp3/ad$a;->code:I

    iput v0, p0, Lokhttp3/ad;->code:I

    .line 63
    iget-object v0, p1, Lokhttp3/ad$a;->message:Ljava/lang/String;

    iput-object v0, p0, Lokhttp3/ad;->message:Ljava/lang/String;

    .line 64
    iget-object v0, p1, Lokhttp3/ad$a;->handshake:Lokhttp3/t;

    iput-object v0, p0, Lokhttp3/ad;->handshake:Lokhttp3/t;

    .line 65
    iget-object v0, p1, Lokhttp3/ad$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0}, Lokhttp3/u$a;->aSD()Lokhttp3/u;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/ad;->headers:Lokhttp3/u;

    .line 66
    iget-object v0, p1, Lokhttp3/ad$a;->dYd:Lokhttp3/ae;

    iput-object v0, p0, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    .line 67
    iget-object v0, p1, Lokhttp3/ad$a;->dYe:Lokhttp3/ad;

    iput-object v0, p0, Lokhttp3/ad;->dYe:Lokhttp3/ad;

    .line 68
    iget-object v0, p1, Lokhttp3/ad$a;->cacheResponse:Lokhttp3/ad;

    iput-object v0, p0, Lokhttp3/ad;->cacheResponse:Lokhttp3/ad;

    .line 69
    iget-object v0, p1, Lokhttp3/ad$a;->dYf:Lokhttp3/ad;

    iput-object v0, p0, Lokhttp3/ad;->dYf:Lokhttp3/ad;

    .line 70
    iget-wide v0, p1, Lokhttp3/ad$a;->dYg:J

    iput-wide v0, p0, Lokhttp3/ad;->dYg:J

    .line 71
    iget-wide v0, p1, Lokhttp3/ad$a;->dYh:J

    iput-wide v0, p0, Lokhttp3/ad;->dYh:J

    return-void
.end method


# virtual methods
.method public aR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p2    # Ljava/lang/String;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 131
    iget-object v0, p0, Lokhttp3/ad;->headers:Lokhttp3/u;

    invoke-virtual {v0, p1}, Lokhttp3/u;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p2

    :goto_0
    return-object p1
.end method

.method public aTG()Lokhttp3/d;
    .locals 1

    .line 250
    iget-object v0, p0, Lokhttp3/ad;->dXX:Lokhttp3/d;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 251
    :cond_0
    iget-object v0, p0, Lokhttp3/ad;->headers:Lokhttp3/u;

    invoke-static {v0}, Lokhttp3/d;->a(Lokhttp3/u;)Lokhttp3/d;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/ad;->dXX:Lokhttp3/d;

    :goto_0
    return-object v0
.end method

.method public aTK()Lokhttp3/ae;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 177
    iget-object v0, p0, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    return-object v0
.end method

.method public aTL()Lokhttp3/ad$a;
    .locals 1

    .line 181
    new-instance v0, Lokhttp3/ad$a;

    invoke-direct {v0, p0}, Lokhttp3/ad$a;-><init>(Lokhttp3/ad;)V

    return-object v0
.end method

.method public aTM()Lokhttp3/ad;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 205
    iget-object v0, p0, Lokhttp3/ad;->dYe:Lokhttp3/ad;

    return-object v0
.end method

.method public aTN()Lokhttp3/ad;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 214
    iget-object v0, p0, Lokhttp3/ad;->cacheResponse:Lokhttp3/ad;

    return-object v0
.end method

.method public aTO()Lokhttp3/ad;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 224
    iget-object v0, p0, Lokhttp3/ad;->dYf:Lokhttp3/ad;

    return-object v0
.end method

.method public aTP()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lokhttp3/h;",
            ">;"
        }
    .end annotation

    .line 235
    iget v0, p0, Lokhttp3/ad;->code:I

    const/16 v1, 0x191

    if-ne v0, v1, :cond_0

    const-string v0, "WWW-Authenticate"

    goto :goto_0

    .line 237
    :cond_0
    iget v0, p0, Lokhttp3/ad;->code:I

    const/16 v1, 0x197

    if-ne v0, v1, :cond_1

    const-string v0, "Proxy-Authenticate"

    .line 242
    :goto_0
    invoke-virtual {p0}, Lokhttp3/ad;->headers()Lokhttp3/u;

    move-result-object v1

    invoke-static {v1, v0}, Lokhttp3/internal/http/HttpHeaders;->parseChallenges(Lokhttp3/u;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 240
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public aTQ()J
    .locals 2

    .line 260
    iget-wide v0, p0, Lokhttp3/ad;->dYg:J

    return-wide v0
.end method

.method public aTR()J
    .locals 2

    .line 269
    iget-wide v0, p0, Lokhttp3/ad;->dYh:J

    return-wide v0
.end method

.method public close()V
    .locals 2

    .line 280
    iget-object v0, p0, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    if-eqz v0, :cond_0

    .line 283
    iget-object v0, p0, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    invoke-virtual {v0}, Lokhttp3/ae;->close()V

    return-void

    .line 281
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "response is not eligible for a body and must not be closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public code()I
    .locals 1

    .line 98
    iget v0, p0, Lokhttp3/ad;->code:I

    return v0
.end method

.method public dx(J)Lokhttp3/ae;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    invoke-virtual {v0}, Lokhttp3/ae;->source()Ldef/cdh;

    move-result-object v0

    .line 152
    invoke-interface {v0, p1, p2}, Ldef/cdh;->dB(J)Z

    .line 153
    invoke-interface {v0}, Ldef/cdh;->aTW()Ldef/cdf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cdf;->aUn()Ldef/cdf;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Ldef/cdf;->size()J

    move-result-wide v1

    cmp-long v3, v1, p1

    if-lez v3, :cond_0

    .line 158
    new-instance v1, Ldef/cdf;

    invoke-direct {v1}, Ldef/cdf;-><init>()V

    .line 159
    invoke-virtual {v1, v0, p1, p2}, Ldef/cdf;->write(Ldef/cdf;J)V

    .line 160
    invoke-virtual {v0}, Ldef/cdf;->clear()V

    move-object v0, v1

    .line 165
    :cond_0
    iget-object p1, p0, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    invoke-virtual {p1}, Lokhttp3/ae;->contentType()Lokhttp3/x;

    move-result-object p1

    invoke-virtual {v0}, Ldef/cdf;->size()J

    move-result-wide v1

    invoke-static {p1, v1, v2, v0}, Lokhttp3/ae;->create(Lokhttp3/x;JLdef/cdh;)Lokhttp3/ae;

    move-result-object p1

    return-object p1
.end method

.method public handshake()Lokhttp3/t;
    .locals 1

    .line 119
    iget-object v0, p0, Lokhttp3/ad;->handshake:Lokhttp3/t;

    return-object v0
.end method

.method public headers()Lokhttp3/u;
    .locals 1

    .line 136
    iget-object v0, p0, Lokhttp3/ad;->headers:Lokhttp3/u;

    return-object v0
.end method

.method public isRedirect()Z
    .locals 1

    .line 186
    iget v0, p0, Lokhttp3/ad;->code:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    const/4 v0, 0x0

    return v0

    :pswitch_1
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x12c
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public isSuccessful()Z
    .locals 2

    .line 106
    iget v0, p0, Lokhttp3/ad;->code:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    iget v0, p0, Lokhttp3/ad;->code:I

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public message()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lokhttp3/ad;->message:Ljava/lang/String;

    return-object v0
.end method

.method public oO(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 127
    invoke-virtual {p0, p1, v0}, Lokhttp3/ad;->aR(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public oP(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lokhttp3/ad;->headers:Lokhttp3/u;

    invoke-virtual {v0, p1}, Lokhttp3/u;->og(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public protocol()Lokhttp3/Protocol;
    .locals 1

    .line 93
    iget-object v0, p0, Lokhttp3/ad;->protocol:Lokhttp3/Protocol;

    return-object v0
.end method

.method public request()Lokhttp3/ab;
    .locals 1

    .line 86
    iget-object v0, p0, Lokhttp3/ad;->request:Lokhttp3/ab;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Response{protocol="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/ad;->protocol:Lokhttp3/Protocol;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lokhttp3/ad;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", message="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/ad;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/ad;->request:Lokhttp3/ab;

    .line 294
    invoke-virtual {v1}, Lokhttp3/ab;->aRf()Lokhttp3/v;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
