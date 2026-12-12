.class public Lcom/mimikko/mimikkoui/compressor/compression/e;
.super Ljava/lang/Object;
.source "Sample.java"


# instance fields
.field private offset:J

.field private size:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 12
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/e;->offset:J

    .line 13
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/e;->size:J

    .line 16
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/e;->offset:J

    .line 17
    iput-wide p3, p0, Lcom/mimikko/mimikkoui/compressor/compression/e;->size:J

    return-void
.end method


# virtual methods
.method public BW()J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/e;->offset:J

    return-wide v0
.end method

.method public getSize()J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/e;->size:J

    return-wide v0
.end method
