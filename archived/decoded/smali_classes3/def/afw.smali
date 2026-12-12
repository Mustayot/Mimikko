.class public Ldef/afw;
.super Ldef/aan;
.source "TfxdBox.java"


# static fields
.field private static final synthetic aKo:Ldef/cfr$b;

.field private static final synthetic aKp:Ldef/cfr$b;


# instance fields
.field public blZ:J

.field public bma:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    invoke-static {}, Ldef/afw;->BT()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "uuid"

    .line 40
    invoke-direct {p0, v0}, Ldef/aan;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic BT()V
    .locals 10

    .line 1
    new-instance v8, Ldef/chf;

    const-string v0, "TfxdBox.java"

    const-class v1, Ldef/afw;

    invoke-direct {v8, v0, v1}, Ldef/chf;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getFragmentAbsoluteTime"

    const-string v3, "com.googlecode.mp4parser.boxes.piff.TfxdBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x4f

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/afw;->aKo:Ldef/cfr$b;

    const-string v9, "method-execution"

    const-string v1, "1"

    const-string v2, "getFragmentAbsoluteDuration"

    const-string v3, "com.googlecode.mp4parser.boxes.piff.TfxdBox"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-string v7, "long"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Ldef/chf;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/aspectj/lang/reflect/t;

    move-result-object v0

    const/16 v1, 0x53

    invoke-virtual {v8, v9, v0, v1}, Ldef/chf;->a(Ljava/lang/String;Ldef/cfu;I)Ldef/cfr$b;

    move-result-object v0

    sput-object v0, Ldef/afw;->aKp:Ldef/cfr$b;

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 56
    invoke-virtual {p0, p1}, Ldef/afw;->F(Ljava/nio/ByteBuffer;)J

    .line 58
    invoke-virtual {p0}, Ldef/afw;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 59
    invoke-static {p1}, Ldef/sm;->t(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/afw;->blZ:J

    .line 60
    invoke-static {p1}, Ldef/sm;->t(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/afw;->bma:J

    goto :goto_0

    .line 62
    :cond_0
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/afw;->blZ:J

    .line 63
    invoke-static {p1}, Ldef/sm;->n(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/afw;->bma:J

    :goto_0
    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 69
    invoke-virtual {p0, p1}, Ldef/afw;->G(Ljava/nio/ByteBuffer;)V

    .line 70
    invoke-virtual {p0}, Ldef/afw;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 71
    iget-wide v0, p0, Ldef/afw;->blZ:J

    invoke-static {p1, v0, v1}, Ldef/so;->a(Ljava/nio/ByteBuffer;J)V

    .line 72
    iget-wide v0, p0, Ldef/afw;->bma:J

    invoke-static {p1, v0, v1}, Ldef/so;->a(Ljava/nio/ByteBuffer;J)V

    goto :goto_0

    .line 74
    :cond_0
    iget-wide v0, p0, Ldef/afw;->blZ:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 75
    iget-wide v0, p0, Ldef/afw;->bma:J

    invoke-static {p1, v0, v1}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    :goto_0
    return-void
.end method

.method protected BS()J
    .locals 2

    .line 51
    invoke-virtual {p0}, Ldef/afw;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x14

    goto :goto_0

    :cond_0
    const/16 v0, 0xc

    :goto_0
    int-to-long v0, v0

    return-wide v0
.end method

.method public JA()[B
    .locals 1

    const/16 v0, 0x10

    .line 45
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        0x6dt
        0x1dt
        -0x65t
        0x5t
        0x42t
        -0x2bt
        0x44t
        -0x1at
        -0x80t
        -0x1et
        0x14t
        0x1dt
        -0x51t
        -0x9t
        0x57t
        -0x4et
    .end array-data
.end method

.method public NR()J
    .locals 2

    sget-object v0, Ldef/afw;->aKo:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 80
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/afw;->blZ:J

    return-wide v0
.end method

.method public NS()J
    .locals 2

    sget-object v0, Ldef/afw;->aKp:Ldef/cfr$b;

    invoke-static {v0, p0, p0}, Ldef/chf;->a(Ldef/cfr$b;Ljava/lang/Object;Ljava/lang/Object;)Ldef/cfr;

    move-result-object v0

    .line 84
    invoke-static {}, Ldef/aau;->JG()Ldef/aau;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/aau;->a(Ldef/cfr;)V

    iget-wide v0, p0, Ldef/afw;->bma:J

    return-wide v0
.end method
