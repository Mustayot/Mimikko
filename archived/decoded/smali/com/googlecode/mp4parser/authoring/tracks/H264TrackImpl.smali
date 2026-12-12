.class public Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;
.super Lcom/googlecode/mp4parser/authoring/tracks/c;
.source "H264TrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;,
        Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;,
        Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;
    }
.end annotation


# static fields
.field private static final aKc:Ljava/util/logging/Logger;


# instance fields
.field private aLr:J

.field private aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field baO:Ldef/uk;

.field bdE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field bdF:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/agm;",
            ">;"
        }
    .end annotation
.end field

.field bdG:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field bdH:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ldef/agj;",
            ">;"
        }
    .end annotation
.end field

.field bdI:Ldef/agm;

.field bdJ:Ldef/agj;

.field bdK:Ldef/agm;

.field bdL:Ldef/agj;

.field bdM:Ldef/ahg;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ahg<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field bdN:Ldef/ahg;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ahg<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private bdO:I

.field private bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

.field bdQ:I

.field private bdR:Z

.field private height:I

.field private lang:Ljava/lang/String;

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aKc:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ldef/aap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "eng"

    .line 100
    invoke-direct {p0, p1, v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;-><init>(Ldef/aap;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ldef/aap;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v3, -0x1

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 96
    invoke-direct/range {v0 .. v5}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;-><init>(Ldef/aap;Ljava/lang/String;JI)V

    return-void
.end method

.method public constructor <init>(Ldef/aap;Ljava/lang/String;JI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/c;-><init>(Ldef/aap;)V

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdE:Ljava/util/Map;

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdF:Ljava/util/Map;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdG:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdH:Ljava/util/Map;

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    .line 40
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdJ:Ldef/agj;

    .line 42
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdK:Ldef/agm;

    .line 43
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdL:Ldef/agj;

    .line 45
    new-instance v0, Ldef/ahg;

    invoke-direct {v0}, Ldef/ahg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdM:Ldef/ahg;

    .line 46
    new-instance v0, Ldef/ahg;

    invoke-direct {v0}, Ldef/ahg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdN:Ldef/ahg;

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdQ:I

    const/4 v1, 0x1

    .line 56
    iput-boolean v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdR:Z

    const-string v1, "eng"

    .line 57
    iput-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->lang:Ljava/lang/String;

    .line 83
    iput-object p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->lang:Ljava/lang/String;

    .line 84
    iput-wide p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aLr:J

    .line 85
    iput p5, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    const-wide/16 v1, 0x0

    cmp-long p2, p3, v1

    if-lez p2, :cond_0

    if-lez p5, :cond_0

    .line 87
    iput-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdR:Z

    .line 90
    :cond_0
    new-instance p2, Lcom/googlecode/mp4parser/authoring/tracks/c$a;

    invoke-direct {p2, p1}, Lcom/googlecode/mp4parser/authoring/tracks/c$a;-><init>(Ldef/aap;)V

    invoke-direct {p0, p2}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->b(Lcom/googlecode/mp4parser/authoring/tracks/c$a;)V

    return-void
.end method

.method static synthetic KA()Ljava/util/logging/Logger;
    .locals 1

    .line 27
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aKc:Ljava/util/logging/Logger;

    return-object v0
.end method

.method private Ko()Z
    .locals 6

    .line 176
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v0, v0, Ldef/agm;->bnx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->width:I

    .line 178
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v0, v0, Ldef/agm;->bnP:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 181
    :goto_0
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v2, v2, Ldef/agm;->bnw:I

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x10

    mul-int v2, v2, v0

    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->height:I

    .line 182
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v2, v2, Ldef/agm;->bnQ:Z

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    .line 184
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v3, v3, Ldef/agm;->bnK:Z

    if-nez v3, :cond_1

    .line 185
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-object v2, v2, Ldef/agm;->bnt:Ldef/agh;

    invoke-virtual {v2}, Ldef/agh;->getId()I

    move-result v2

    :cond_1
    if-eqz v2, :cond_2

    .line 190
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-object v2, v2, Ldef/agm;->bnt:Ldef/agh;

    invoke-virtual {v2}, Ldef/agh;->Oi()I

    move-result v2

    .line 191
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-object v3, v3, Ldef/agm;->bnt:Ldef/agh;

    invoke-virtual {v3}, Ldef/agh;->Oj()I

    move-result v3

    mul-int v0, v0, v3

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    .line 194
    :goto_1
    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->width:I

    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v4, v4, Ldef/agm;->bnR:I

    iget-object v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v5, v5, Ldef/agm;->bnS:I

    add-int/2addr v4, v5

    mul-int v2, v2, v4

    sub-int/2addr v3, v2

    iput v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->width:I

    .line 195
    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->height:I

    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v3, v3, Ldef/agm;->bnT:I

    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v4, v4, Ldef/agm;->bnU:I

    add-int/2addr v3, v4

    mul-int v0, v0, v3

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->height:I

    :cond_3
    return v1
.end method

.method private Kz()V
    .locals 8

    .line 484
    iget-boolean v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdR:Z

    if-eqz v0, :cond_2

    .line 485
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-object v0, v0, Ldef/agm;->bnW:Ldef/agn;

    const/16 v1, 0xe10

    const-wide/32 v2, 0x15f90

    if-eqz v0, :cond_1

    .line 486
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-object v0, v0, Ldef/agm;->bnW:Ldef/agn;

    iget v0, v0, Ldef/agn;->boq:I

    shr-int/lit8 v0, v0, 0x1

    int-to-long v4, v0

    iput-wide v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aLr:J

    .line 487
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-object v0, v0, Ldef/agm;->bnW:Ldef/agn;

    iget v0, v0, Ldef/agn;->bop:I

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    .line 488
    iget-wide v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aLr:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    if-nez v0, :cond_2

    .line 489
    :cond_0
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Warning: vuiParams contain invalid values: time_scale: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aLr:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " and frame_tick: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ". Setting frame rate to 25fps"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 490
    iput-wide v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aLr:J

    .line 491
    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    goto :goto_0

    .line 494
    :cond_1
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "Warning: Can\'t determine frame rate. Guessing 25 fps"

    invoke-virtual {v0, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 495
    iput-wide v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aLr:J

    .line 496
    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    :cond_2
    :goto_0
    return-void
.end method

.method private N(Ljava/nio/ByteBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 429
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;

    invoke-direct {v0, p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/nio/ByteBuffer;)V

    .line 430
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    .line 432
    invoke-static {v0}, Ldef/agj;->r(Ljava/io/InputStream;)Ldef/agj;

    move-result-object v0

    .line 433
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdJ:Ldef/agj;

    if-nez v1, :cond_0

    .line 434
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdJ:Ldef/agj;

    .line 437
    :cond_0
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdL:Ldef/agj;

    .line 439
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->M(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    .line 440
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdG:Ljava/util/Map;

    iget v2, v0, Ldef/agj;->bdT:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_2

    .line 443
    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 444
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "OMG - I got two SPS with same ID but different settings! (AVC3 is the solution)"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    if-nez v1, :cond_3

    .line 447
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdN:Ldef/ahg;

    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aNE:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Ldef/ahg;->a(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    :cond_3
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdG:Ljava/util/Map;

    iget v2, v0, Ldef/agj;->bdT:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdH:Ljava/util/Map;

    iget v1, v0, Ldef/agj;->bdT:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private O(Ljava/nio/ByteBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 457
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;

    invoke-direct {v0, p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/nio/ByteBuffer;)V

    invoke-static {v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->p(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    .line 458
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    .line 459
    invoke-static {v0}, Ldef/agm;->s(Ljava/io/InputStream;)Ldef/agm;

    move-result-object v0

    .line 460
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    if-nez v1, :cond_0

    .line 461
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    .line 462
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->Kz()V

    .line 464
    :cond_0
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdK:Ldef/agm;

    .line 466
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->M(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    .line 467
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdE:Ljava/util/Map;

    iget v2, v0, Ldef/agm;->bmQ:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_2

    .line 468
    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 469
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "OMG - I got two SPS with same ID but different settings!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 472
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdM:Ldef/ahg;

    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aNE:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Ldef/ahg;->a(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    :cond_3
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdE:Ljava/util/Map;

    iget v2, v0, Ldef/agm;->bmQ:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 475
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdF:Ljava/util/Map;

    iget v1, v0, Ldef/agm;->bmQ:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private R(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 383
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_8

    if-eqz v3, :cond_1

    const/16 v0, 0x26

    goto :goto_1

    :cond_1
    const/16 v0, 0x16

    .line 395
    :goto_1
    new-instance v4, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    invoke-direct {v4, p0, v5}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/nio/ByteBuffer;)V

    invoke-static {v4}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->p(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v4

    .line 396
    new-instance v5, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;

    iget-object v6, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdF:Ljava/util/Map;

    iget-object v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdH:Ljava/util/Map;

    invoke-direct {v5, v4, v6, v7, v3}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;-><init>(Ljava/io/InputStream;Ljava/util/Map;Ljava/util/Map;Z)V

    .line 397
    iget-object v4, v5, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader;->beC:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader$SliceType;

    sget-object v5, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader$SliceType;->B:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$SliceHeader$SliceType;

    if-ne v4, v5, :cond_2

    add-int/lit8 v0, v0, 0x4

    .line 400
    :cond_2
    invoke-virtual {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->Q(Ljava/util/List;)Ldef/abd;

    move-result-object v4

    .line 402
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 404
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    iget p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beu:I

    if-nez p1, :cond_4

    .line 405
    :cond_3
    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdQ:I

    .line 408
    :cond_4
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    iget-boolean p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bem:Z

    if-eqz p1, :cond_5

    .line 409
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    iget p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->beu:I

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdQ:I

    sub-int v2, p1, v2

    goto :goto_2

    .line 410
    :cond_5
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    iget-boolean p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bej:Z

    if-eqz p1, :cond_6

    .line 411
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    iget p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;->bel:I

    div-int/lit8 v2, p1, 0x2

    .line 413
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bcn:Ljava/util/List;

    new-instance v5, Ldef/ta$a;

    iget v6, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    mul-int v2, v2, v6

    invoke-direct {v5, v1, v2}, Ldef/ta$a;-><init>(II)V

    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bco:Ljava/util/List;

    new-instance v2, Ldef/uj$a;

    invoke-direct {v2, v0}, Ldef/uj$a;-><init>(I)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    iget p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdQ:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdQ:I

    .line 417
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aNE:Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v3, :cond_7

    .line 419
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bcp:Ljava/util/List;

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aNE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void

    .line 383
    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/ByteBuffer;

    .line 384
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    and-int/lit8 v4, v4, 0x1f

    const/4 v5, 0x5

    if-ne v4, v5, :cond_0

    const/4 v3, 0x1

    goto/16 :goto_0
.end method

.method private b(Lcom/googlecode/mp4parser/authoring/tracks/c$a;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aNE:Ljava/util/List;

    .line 108
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->c(Lcom/googlecode/mp4parser/authoring/tracks/c$a;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 112
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->Ko()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 116
    new-instance p1, Ldef/uk;

    invoke-direct {p1}, Ldef/uk;-><init>()V

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baO:Ldef/uk;

    .line 117
    new-instance p1, Ldef/wl;

    const-string v0, "avc1"

    invoke-direct {p1, v0}, Ldef/wl;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 118
    invoke-virtual {p1, v0}, Ldef/wl;->eh(I)V

    const/16 v1, 0x18

    .line 119
    invoke-virtual {p1, v1}, Ldef/wl;->eq(I)V

    .line 120
    invoke-virtual {p1, v0}, Ldef/wl;->ep(I)V

    const-wide/high16 v1, 0x4052000000000000L    # 72.0

    .line 121
    invoke-virtual {p1, v1, v2}, Ldef/wl;->n(D)V

    .line 122
    invoke-virtual {p1, v1, v2}, Ldef/wl;->o(D)V

    .line 123
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->width:I

    invoke-virtual {p1, v1}, Ldef/wl;->setWidth(I)V

    .line 124
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->height:I

    invoke-virtual {p1, v1}, Ldef/wl;->setHeight(I)V

    const-string v1, "AVC Coding"

    .line 125
    invoke-virtual {p1, v1}, Ldef/wl;->bC(Ljava/lang/String;)V

    .line 127
    new-instance v1, Ldef/bms;

    invoke-direct {v1}, Ldef/bms;-><init>()V

    .line 129
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdE:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2}, Ldef/bms;->bI(Ljava/util/List;)V

    .line 130
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdG:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2}, Ldef/bms;->bJ(Ljava/util/List;)V

    .line 131
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v2, v2, Ldef/agm;->bnJ:I

    invoke-virtual {v1, v2}, Ldef/bms;->pF(I)V

    .line 132
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v2, v2, Ldef/agm;->bnB:I

    invoke-virtual {v1, v2}, Ldef/bms;->pD(I)V

    .line 133
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v2, v2, Ldef/agm;->bny:I

    invoke-virtual {v1, v2}, Ldef/bms;->pI(I)V

    .line 134
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget v2, v2, Ldef/agm;->bnz:I

    invoke-virtual {v1, v2}, Ldef/bms;->pJ(I)V

    .line 135
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-object v2, v2, Ldef/agm;->bnt:Ldef/agh;

    invoke-virtual {v2}, Ldef/agh;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ldef/bms;->pH(I)V

    .line 136
    invoke-virtual {v1, v0}, Ldef/bms;->pC(I)V

    const/4 v0, 0x3

    .line 137
    invoke-virtual {v1, v0}, Ldef/bms;->pG(I)V

    .line 141
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v0, v0, Ldef/agm;->bnD:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x80

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 142
    :goto_0
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v3, v3, Ldef/agm;->bnE:Z

    if-eqz v3, :cond_1

    const/16 v3, 0x40

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    add-int/2addr v0, v3

    .line 143
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v3, v3, Ldef/agm;->bnF:Z

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    add-int/2addr v0, v3

    .line 144
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v3, v3, Ldef/agm;->bnG:Z

    if-eqz v3, :cond_3

    const/16 v3, 0x10

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    add-int/2addr v0, v3

    .line 145
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-boolean v3, v3, Ldef/agm;->bnH:Z

    if-eqz v3, :cond_4

    const/16 v2, 0x8

    :cond_4
    add-int/2addr v0, v2

    .line 146
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdI:Ldef/agm;

    iget-wide v2, v2, Ldef/agm;->bnC:J

    const-wide/16 v4, 0x3

    and-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v0, v2

    .line 140
    invoke-virtual {v1, v0}, Ldef/bms;->pE(I)V

    .line 149
    invoke-virtual {p1, v1}, Ldef/wl;->b(Ldef/sv;)V

    .line 150
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baO:Ldef/uk;

    invoke-virtual {v0, p1}, Ldef/uk;->b(Ldef/sv;)V

    .line 152
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 153
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 154
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baT:Ldef/abg;

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->lang:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ldef/abg;->setLanguage(Ljava/lang/String;)V

    .line 155
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baT:Ldef/abg;

    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aLr:J

    invoke-virtual {p1, v0, v1}, Ldef/abg;->ai(J)V

    .line 156
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baT:Ldef/abg;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->width:I

    int-to-double v0, v0

    invoke-virtual {p1, v0, v1}, Ldef/abg;->l(D)V

    .line 157
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baT:Ldef/abg;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->height:I

    int-to-double v0, v0

    invoke-virtual {p1, v0, v1}, Ldef/abg;->m(D)V

    return-void

    .line 113
    :cond_5
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 109
    :cond_6
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method private c(Lcom/googlecode/mp4parser/authoring/tracks/c$a;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move-object v2, v1

    .line 296
    :goto_0
    invoke-virtual {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->a(Lcom/googlecode/mp4parser/authoring/tracks/c$a;)Ljava/nio/ByteBuffer;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 297
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    shr-int/lit8 v5, v4, 0x5

    and-int/lit8 v5, v5, 0x3

    and-int/lit8 v4, v4, 0x1f

    packed-switch v4, :pswitch_data_0

    .line 365
    :pswitch_0
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unknown NAL unit type: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 362
    :pswitch_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Sequence parameter set extension is not yet handled. Needs TLC."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 372
    :goto_1
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->R(Ljava/util/List;)V

    .line 373
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aNE:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [J

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baP:[J

    .line 374
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baP:[J

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdO:I

    int-to-long v0, v0

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    const/4 p1, 0x1

    return p1

    :pswitch_3
    if-eqz v2, :cond_1

    .line 335
    invoke-direct {p0, v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->R(Ljava/util/List;)V

    move-object v2, v1

    .line 338
    :cond_1
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :pswitch_4
    if-eqz v2, :cond_2

    .line 351
    invoke-direct {p0, v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->R(Ljava/util/List;)V

    move-object v2, v1

    .line 354
    :cond_2
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-direct {p0, v3}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->N(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :pswitch_5
    if-eqz v2, :cond_3

    .line 343
    invoke-direct {p0, v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->R(Ljava/util/List;)V

    move-object v2, v1

    .line 346
    :cond_3
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-direct {p0, v3}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->O(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :pswitch_6
    if-eqz v2, :cond_4

    .line 325
    invoke-direct {p0, v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->R(Ljava/util/List;)V

    move-object v2, v1

    .line 328
    :cond_4
    new-instance v4, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    new-instance v5, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;

    invoke-direct {v5, p0, v3}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$b;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/nio/ByteBuffer;)V

    invoke-static {v5}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->p(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v5

    iget-object v6, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdK:Ldef/agm;

    invoke-direct {v4, p0, v5, v6}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/io/InputStream;Ldef/agm;)V

    iput-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->bdP:Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$c;

    .line 329
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 309
    :pswitch_7
    new-instance v6, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;

    invoke-direct {v6, p0, v3, v5, v4}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;Ljava/nio/ByteBuffer;II)V

    if-nez v2, :cond_5

    goto :goto_2

    .line 312
    :cond_5
    invoke-virtual {v2, v6}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;->a(Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl$a;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 314
    invoke-direct {p0, v0}, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->R(Ljava/util/List;)V

    :goto_2
    move-object v2, v6

    .line 318
    :cond_6
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->baO:Ldef/uk;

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

    .line 172
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/H264TrackImpl;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "vide"

    return-object v0
.end method
