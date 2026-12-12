.class public Lcom/mimikko/mimikkoui/compressor/compression/c;
.super Ljava/lang/Object;
.source "Mp4Movie.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x10
.end annotation


# instance fields
.field private aLu:Ldef/ahe;

.field private ayL:Ljava/io/File;

.field private bSL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/compressor/compression/g;",
            ">;"
        }
    .end annotation
.end field

.field private height:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    sget-object v0, Ldef/ahe;->boY:Ldef/ahe;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->aLu:Ldef/ahe;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->bSL:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public CK()Ldef/ahe;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->aLu:Ldef/ahe;

    return-object v0
.end method

.method public Q(Ljava/io/File;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->ayL:Ljava/io/File;

    return-void
.end method

.method public a(Landroid/media/MediaFormat;Z)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->bSL:Ljava/util/ArrayList;

    new-instance v1, Lcom/mimikko/mimikkoui/compressor/compression/g;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->bSL:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v1, v2, p1, p2}, Lcom/mimikko/mimikkoui/compressor/compression/g;-><init>(ILandroid/media/MediaFormat;Z)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    iget-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->bSL:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public a(IJLandroid/media/MediaCodec$BufferInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->bSL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->bSL:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/compressor/compression/g;

    .line 74
    invoke-virtual {p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/compressor/compression/g;->a(JLandroid/media/MediaCodec$BufferInfo;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public aac()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/compressor/compression/g;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->bSL:Ljava/util/ArrayList;

    return-object v0
.end method

.method public aad()Ljava/io/File;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->ayL:Ljava/io/File;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->width:I

    return v0
.end method

.method public setRotation(I)V
    .locals 1

    if-nez p1, :cond_0

    .line 46
    sget-object p1, Ldef/ahe;->boY:Ldef/ahe;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->aLu:Ldef/ahe;

    goto :goto_0

    :cond_0
    const/16 v0, 0x5a

    if-ne p1, v0, :cond_1

    .line 48
    sget-object p1, Ldef/ahe;->boZ:Ldef/ahe;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->aLu:Ldef/ahe;

    goto :goto_0

    :cond_1
    const/16 v0, 0xb4

    if-ne p1, v0, :cond_2

    .line 50
    sget-object p1, Ldef/ahe;->bpa:Ldef/ahe;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->aLu:Ldef/ahe;

    goto :goto_0

    :cond_2
    const/16 v0, 0x10e

    if-ne p1, v0, :cond_3

    .line 52
    sget-object p1, Ldef/ahe;->bpb:Ldef/ahe;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->aLu:Ldef/ahe;

    :cond_3
    :goto_0
    return-void
.end method

.method public setSize(II)V
    .locals 0

    .line 57
    iput p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->width:I

    .line 58
    iput p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/c;->height:I

    return-void
.end method
