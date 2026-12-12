.class public Lokhttp3/ad$a;
.super Ljava/lang/Object;
.source "Response.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/ad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field cacheResponse:Lokhttp3/ad;

.field code:I

.field dXY:Lokhttp3/u$a;

.field dYd:Lokhttp3/ae;

.field dYe:Lokhttp3/ad;

.field dYf:Lokhttp3/ad;

.field dYg:J

.field dYh:J

.field handshake:Lokhttp3/t;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field message:Ljava/lang/String;

.field protocol:Lokhttp3/Protocol;

.field request:Lokhttp3/ab;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 301
    iput v0, p0, Lokhttp3/ad$a;->code:I

    .line 313
    new-instance v0, Lokhttp3/u$a;

    invoke-direct {v0}, Lokhttp3/u$a;-><init>()V

    iput-object v0, p0, Lokhttp3/ad$a;->dXY:Lokhttp3/u$a;

    return-void
.end method

.method constructor <init>(Lokhttp3/ad;)V
    .locals 2

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 301
    iput v0, p0, Lokhttp3/ad$a;->code:I

    .line 317
    iget-object v0, p1, Lokhttp3/ad;->request:Lokhttp3/ab;

    iput-object v0, p0, Lokhttp3/ad$a;->request:Lokhttp3/ab;

    .line 318
    iget-object v0, p1, Lokhttp3/ad;->protocol:Lokhttp3/Protocol;

    iput-object v0, p0, Lokhttp3/ad$a;->protocol:Lokhttp3/Protocol;

    .line 319
    iget v0, p1, Lokhttp3/ad;->code:I

    iput v0, p0, Lokhttp3/ad$a;->code:I

    .line 320
    iget-object v0, p1, Lokhttp3/ad;->message:Ljava/lang/String;

    iput-object v0, p0, Lokhttp3/ad$a;->message:Ljava/lang/String;

    .line 321
    iget-object v0, p1, Lokhttp3/ad;->handshake:Lokhttp3/t;

    iput-object v0, p0, Lokhttp3/ad$a;->handshake:Lokhttp3/t;

    .line 322
    iget-object v0, p1, Lokhttp3/ad;->headers:Lokhttp3/u;

    invoke-virtual {v0}, Lokhttp3/u;->aSB()Lokhttp3/u$a;

    move-result-object v0

    iput-object v0, p0, Lokhttp3/ad$a;->dXY:Lokhttp3/u$a;

    .line 323
    iget-object v0, p1, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    iput-object v0, p0, Lokhttp3/ad$a;->dYd:Lokhttp3/ae;

    .line 324
    iget-object v0, p1, Lokhttp3/ad;->dYe:Lokhttp3/ad;

    iput-object v0, p0, Lokhttp3/ad$a;->dYe:Lokhttp3/ad;

    .line 325
    iget-object v0, p1, Lokhttp3/ad;->cacheResponse:Lokhttp3/ad;

    iput-object v0, p0, Lokhttp3/ad$a;->cacheResponse:Lokhttp3/ad;

    .line 326
    iget-object v0, p1, Lokhttp3/ad;->dYf:Lokhttp3/ad;

    iput-object v0, p0, Lokhttp3/ad$a;->dYf:Lokhttp3/ad;

    .line 327
    iget-wide v0, p1, Lokhttp3/ad;->dYg:J

    iput-wide v0, p0, Lokhttp3/ad$a;->dYg:J

    .line 328
    iget-wide v0, p1, Lokhttp3/ad;->dYh:J

    iput-wide v0, p0, Lokhttp3/ad$a;->dYh:J

    return-void
.end method

.method private a(Ljava/lang/String;Lokhttp3/ad;)V
    .locals 1

    .line 403
    iget-object v0, p2, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    if-nez v0, :cond_3

    .line 405
    iget-object v0, p2, Lokhttp3/ad;->dYe:Lokhttp3/ad;

    if-nez v0, :cond_2

    .line 407
    iget-object v0, p2, Lokhttp3/ad;->cacheResponse:Lokhttp3/ad;

    if-nez v0, :cond_1

    .line 409
    iget-object p2, p2, Lokhttp3/ad;->dYf:Lokhttp3/ad;

    if-nez p2, :cond_0

    return-void

    .line 410
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".priorResponse != null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 408
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".cacheResponse != null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 406
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".networkResponse != null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 404
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".body != null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private d(Lokhttp3/ad;)V
    .locals 1

    .line 421
    iget-object p1, p1, Lokhttp3/ad;->dYd:Lokhttp3/ae;

    if-nez p1, :cond_0

    return-void

    .line 422
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "priorResponse.body != null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public a(Lokhttp3/Protocol;)Lokhttp3/ad$a;
    .locals 0

    .line 337
    iput-object p1, p0, Lokhttp3/ad$a;->protocol:Lokhttp3/Protocol;

    return-object p0
.end method

.method public a(Lokhttp3/ad;)Lokhttp3/ad$a;
    .locals 1
    .param p1    # Lokhttp3/ad;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_0

    const-string v0, "networkResponse"

    .line 391
    invoke-direct {p0, v0, p1}, Lokhttp3/ad$a;->a(Ljava/lang/String;Lokhttp3/ad;)V

    .line 392
    :cond_0
    iput-object p1, p0, Lokhttp3/ad$a;->dYe:Lokhttp3/ad;

    return-object p0
.end method

.method public a(Lokhttp3/ae;)Lokhttp3/ad$a;
    .locals 0
    .param p1    # Lokhttp3/ae;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 386
    iput-object p1, p0, Lokhttp3/ad$a;->dYd:Lokhttp3/ae;

    return-object p0
.end method

.method public a(Lokhttp3/t;)Lokhttp3/ad$a;
    .locals 0
    .param p1    # Lokhttp3/t;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 352
    iput-object p1, p0, Lokhttp3/ad$a;->handshake:Lokhttp3/t;

    return-object p0
.end method

.method public aS(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ad$a;
    .locals 1

    .line 361
    iget-object v0, p0, Lokhttp3/ad$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0, p1, p2}, Lokhttp3/u$a;->aH(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/u$a;

    return-object p0
.end method

.method public aT(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/ad$a;
    .locals 1

    .line 370
    iget-object v0, p0, Lokhttp3/ad$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0, p1, p2}, Lokhttp3/u$a;->aF(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/u$a;

    return-object p0
.end method

.method public aTS()Lokhttp3/ad;
    .locals 3

    .line 437
    iget-object v0, p0, Lokhttp3/ad$a;->request:Lokhttp3/ab;

    if-eqz v0, :cond_3

    .line 438
    iget-object v0, p0, Lokhttp3/ad$a;->protocol:Lokhttp3/Protocol;

    if-eqz v0, :cond_2

    .line 439
    iget v0, p0, Lokhttp3/ad$a;->code:I

    if-ltz v0, :cond_1

    .line 440
    iget-object v0, p0, Lokhttp3/ad$a;->message:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 441
    new-instance v0, Lokhttp3/ad;

    invoke-direct {v0, p0}, Lokhttp3/ad;-><init>(Lokhttp3/ad$a;)V

    return-object v0

    .line 440
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "message == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 439
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "code < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lokhttp3/ad$a;->code:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 438
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "protocol == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 437
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "request == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public b(Lokhttp3/ab;)Lokhttp3/ad$a;
    .locals 0

    .line 332
    iput-object p1, p0, Lokhttp3/ad$a;->request:Lokhttp3/ab;

    return-object p0
.end method

.method public b(Lokhttp3/ad;)Lokhttp3/ad$a;
    .locals 1
    .param p1    # Lokhttp3/ad;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_0

    const-string v0, "cacheResponse"

    .line 397
    invoke-direct {p0, v0, p1}, Lokhttp3/ad$a;->a(Ljava/lang/String;Lokhttp3/ad;)V

    .line 398
    :cond_0
    iput-object p1, p0, Lokhttp3/ad$a;->cacheResponse:Lokhttp3/ad;

    return-object p0
.end method

.method public c(Lokhttp3/ad;)Lokhttp3/ad$a;
    .locals 0
    .param p1    # Lokhttp3/ad;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_0

    .line 415
    invoke-direct {p0, p1}, Lokhttp3/ad$a;->d(Lokhttp3/ad;)V

    .line 416
    :cond_0
    iput-object p1, p0, Lokhttp3/ad$a;->dYf:Lokhttp3/ad;

    return-object p0
.end method

.method public d(Lokhttp3/u;)Lokhttp3/ad$a;
    .locals 0

    .line 381
    invoke-virtual {p1}, Lokhttp3/u;->aSB()Lokhttp3/u$a;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/ad$a;->dXY:Lokhttp3/u$a;

    return-object p0
.end method

.method public dy(J)Lokhttp3/ad$a;
    .locals 0

    .line 427
    iput-wide p1, p0, Lokhttp3/ad$a;->dYg:J

    return-object p0
.end method

.method public dz(J)Lokhttp3/ad$a;
    .locals 0

    .line 432
    iput-wide p1, p0, Lokhttp3/ad$a;->dYh:J

    return-object p0
.end method

.method public oS(Ljava/lang/String;)Lokhttp3/ad$a;
    .locals 0

    .line 347
    iput-object p1, p0, Lokhttp3/ad$a;->message:Ljava/lang/String;

    return-object p0
.end method

.method public oT(Ljava/lang/String;)Lokhttp3/ad$a;
    .locals 1

    .line 375
    iget-object v0, p0, Lokhttp3/ad$a;->dXY:Lokhttp3/u$a;

    invoke-virtual {v0, p1}, Lokhttp3/u$a;->oj(Ljava/lang/String;)Lokhttp3/u$a;

    return-object p0
.end method

.method public sp(I)Lokhttp3/ad$a;
    .locals 0

    .line 342
    iput p1, p0, Lokhttp3/ad$a;->code:I

    return-object p0
.end method
