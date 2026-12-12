.class public Lcom/mimikko/mimikkoui/compressor/compression/MediaController;
.super Ljava/lang/Object;
.source "MediaController.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;
    }
.end annotation


# static fields
.field public static final MIME_TYPE:Ljava/lang/String; = "video/avc"

.field private static final TAG:Ljava/lang/String; = "MediaController"

.field private static final bSA:I = 0x4

.field private static final bSB:I = 0x5

.field private static volatile bSC:Lcom/mimikko/mimikkoui/compressor/compression/MediaController; = null

.field private static final bSE:I = 0x280

.field private static final bSF:I = 0x168

.field private static final bSG:I = 0x6ddd0

.field private static final bSw:I = 0x0

.field private static final bSx:I = 0x1

.field private static final bSy:I = 0x2

.field private static final bSz:I = 0x3


# instance fields
.field private bSD:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->bSD:Z

    return-void
.end method

.method public static a(Landroid/media/MediaCodecInfo;Ljava/lang/String;)I
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 56
    invoke-virtual {p0, p1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 58
    :goto_0
    iget-object v2, p1, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    array-length v2, v2

    if-ge v0, v2, :cond_3

    .line 59
    iget-object v2, p1, Landroid/media/MediaCodecInfo$CodecCapabilities;->colorFormats:[I

    aget v2, v2, v0

    .line 60
    invoke-static {v2}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->jO(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 62
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "OMX.SEC.AVC.Encoder"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x13

    if-eq v2, v1, :cond_0

    goto :goto_1

    :cond_0
    move v1, v2

    goto :goto_2

    :cond_1
    :goto_1
    return v2

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private a(Landroid/media/MediaExtractor;Z)I
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x10
    .end annotation

    .line 221
    invoke-virtual {p1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 223
    invoke-virtual {p1, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "mime"

    .line 224
    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_0

    const-string v3, "audio/"

    .line 226
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_0
    const-string v3, "video/"

    .line 230
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x5

    return p1
.end method

.method private a(Landroid/media/MediaExtractor;Lcom/mimikko/mimikkoui/compressor/compression/b;Landroid/media/MediaCodec$BufferInfo;JJLjava/io/File;Z)J
    .locals 21
    .annotation build Landroid/annotation/TargetApi;
        value = 0x10
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-wide/from16 v3, p4

    move-object/from16 v5, p0

    move/from16 v6, p9

    .line 164
    invoke-direct {v5, v0, v6}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->a(Landroid/media/MediaExtractor;Z)I

    move-result v7

    if-ltz v7, :cond_9

    .line 166
    invoke-virtual {v0, v7}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 167
    invoke-virtual {v0, v7}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v10

    .line 168
    invoke-virtual {v1, v10, v6}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(Landroid/media/MediaFormat;Z)I

    move-result v11

    const-string v12, "max-input-size"

    .line 169
    invoke-virtual {v10, v12}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v10

    const-wide/16 v12, 0x0

    const/4 v8, 0x0

    cmp-long v9, v3, v12

    if-lez v9, :cond_0

    .line 172
    invoke-virtual {v0, v3, v4, v8}, Landroid/media/MediaExtractor;->seekTo(JI)V

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {v0, v12, v13, v8}, Landroid/media/MediaExtractor;->seekTo(JI)V

    .line 176
    :goto_0
    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    const/4 v10, 0x0

    const-wide/16 v16, -0x1

    :goto_1
    if-nez v10, :cond_8

    .line 182
    invoke-virtual/range {p1 .. p1}, Landroid/media/MediaExtractor;->getSampleTrackIndex()I

    move-result v12

    const/4 v13, 0x1

    if-ne v12, v7, :cond_5

    .line 184
    invoke-virtual {v0, v9, v8}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v12

    iput v12, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 186
    iget v12, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-gez v12, :cond_1

    .line 187
    iput v8, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    move-object v4, v9

    const/4 v3, 0x0

    const/4 v8, 0x1

    const-wide/16 v18, 0x0

    goto :goto_6

    :cond_1
    move-object/from16 v20, v9

    .line 190
    invoke-virtual/range {p1 .. p1}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v8

    iput-wide v8, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const-wide/16 v8, 0x0

    cmp-long v12, v3, v8

    if-lez v12, :cond_2

    const-wide/16 v14, -0x1

    cmp-long v12, v16, v14

    if-nez v12, :cond_2

    .line 192
    iget-wide v8, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    goto :goto_2

    :cond_2
    move-wide/from16 v8, v16

    :goto_2
    const-wide/16 v18, 0x0

    cmp-long v12, p6, v18

    if-ltz v12, :cond_4

    .line 194
    iget-wide v3, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v12, v3, p6

    if-gez v12, :cond_3

    goto :goto_3

    :cond_3
    move-wide/from16 v16, v8

    move-object/from16 v4, v20

    const/4 v3, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v3, 0x0

    .line 195
    iput v3, v2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    .line 196
    invoke-virtual/range {p1 .. p1}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v4

    iput v4, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    move-object/from16 v4, v20

    .line 197
    invoke-virtual {v1, v11, v4, v2, v6}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Z)Z

    .line 200
    invoke-virtual/range {p1 .. p1}, Landroid/media/MediaExtractor;->advance()Z

    move-wide/from16 v16, v8

    goto :goto_5

    :cond_5
    move-object v4, v9

    const/4 v3, 0x0

    const-wide/16 v18, 0x0

    const/4 v8, -0x1

    if-ne v12, v8, :cond_6

    :goto_4
    const/4 v8, 0x1

    goto :goto_6

    :cond_6
    :goto_5
    const/4 v8, 0x0

    :goto_6
    if-eqz v8, :cond_7

    const/4 v10, 0x1

    :cond_7
    move-object v9, v4

    move-wide/from16 v12, v18

    move-wide/from16 v3, p4

    const/4 v8, 0x0

    goto :goto_1

    .line 213
    :cond_8
    invoke-virtual {v0, v7}, Landroid/media/MediaExtractor;->unselectTrack(I)V

    return-wide v16

    :cond_9
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public static aab()Lcom/mimikko/mimikkoui/compressor/compression/MediaController;
    .locals 2

    .line 42
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->bSC:Lcom/mimikko/mimikkoui/compressor/compression/MediaController;

    if-nez v0, :cond_1

    .line 44
    const-class v1, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;

    monitor-enter v1

    .line 45
    :try_start_0
    sget-object v0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->bSC:Lcom/mimikko/mimikkoui/compressor/compression/MediaController;

    if-nez v0, :cond_0

    .line 47
    new-instance v0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->bSC:Lcom/mimikko/mimikkoui/compressor/compression/MediaController;

    .line 49
    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method public static native convertVideoFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)I
.end method

.method private f(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 159
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;->h(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public static fh(Ljava/lang/String;)Landroid/media/MediaCodecInfo;
    .locals 9

    .line 125
    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_5

    .line 128
    invoke-static {v2}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object v4

    .line 129
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_2

    .line 132
    :cond_0
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v5

    .line 133
    array-length v6, v5

    move-object v7, v3

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v6, :cond_4

    aget-object v8, v5, v3

    .line 134
    invoke-virtual {v8, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 136
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "OMX.SEC.avc.enc"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    return-object v4

    .line 138
    :cond_1
    invoke-virtual {v4}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "OMX.SEC.AVC.Encoder"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    return-object v4

    :cond_2
    move-object v7, v4

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    move-object v3, v7

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v3
.end method

.method private static jO(I)Z
    .locals 1

    const/16 v0, 0x27

    if-eq p0, v0, :cond_0

    const v0, 0x7f000100

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :cond_0
    :pswitch_0
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private r(ZZ)V
    .locals 0

    .line 86
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->bSD:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 88
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->bSD:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/io/File;III)Ljava/lang/String;
    .locals 50
    .annotation build Landroid/annotation/TargetApi;
        value = 0x10
    .end annotation

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    .line 263
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 264
    invoke-virtual {v1, v12}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const/16 v2, 0x13

    .line 265
    invoke-virtual {v1, v2}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x12

    .line 266
    invoke-virtual {v1, v3}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x18

    .line 267
    invoke-virtual {v1, v5}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v1

    if-lez p3, :cond_0

    move/from16 v6, p3

    goto :goto_0

    :cond_0
    const/16 v5, 0x280

    const/16 v6, 0x280

    :goto_0
    if-lez p4, :cond_1

    move/from16 v5, p4

    goto :goto_1

    :cond_1
    const/16 v5, 0x168

    .line 275
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 276
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 277
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-lez p5, :cond_2

    move/from16 v7, p5

    goto :goto_2

    :cond_2
    const v7, 0x6ddd0

    .line 282
    :goto_2
    new-instance v13, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "VIDEO_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ".mp4"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v9, p2

    invoke-direct {v13, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 286
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x10e

    const/16 v10, 0x5a

    if-ge v8, v3, :cond_3

    if-le v5, v6, :cond_3

    if-eq v6, v2, :cond_3

    if-eq v5, v4, :cond_3

    const/16 v1, 0x5a

    goto :goto_4

    .line 292
    :cond_3
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x14

    if-le v8, v15, :cond_7

    if-ne v1, v10, :cond_4

    const/4 v1, 0x0

    goto :goto_4

    :cond_4
    const/16 v8, 0xb4

    if-ne v1, v8, :cond_5

    const/16 v9, 0xb4

    const/4 v1, 0x0

    goto :goto_3

    :cond_5
    if-ne v1, v9, :cond_6

    const/4 v1, 0x0

    const/16 v9, 0x5a

    goto :goto_4

    :cond_6
    if-nez v1, :cond_7

    const/4 v9, 0x0

    goto :goto_4

    :cond_7
    const/4 v9, 0x0

    :goto_3
    move/from16 v49, v6

    move v6, v5

    move/from16 v5, v49

    .line 317
    :goto_4
    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 318
    invoke-virtual {v15}, Ljava/io/File;->canRead()Z

    move-result v8

    const/4 v10, 0x0

    const/4 v14, 0x1

    if-nez v8, :cond_8

    .line 319
    invoke-direct {v11, v14, v14}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->r(ZZ)V

    return-object v10

    .line 323
    :cond_8
    iput-boolean v14, v11, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->bSD:Z

    .line 327
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    if-eqz v5, :cond_4f

    if-eqz v6, :cond_4f

    .line 334
    :try_start_0
    new-instance v8, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v8}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 335
    new-instance v10, Lcom/mimikko/mimikkoui/compressor/compression/c;

    invoke-direct {v10}, Lcom/mimikko/mimikkoui/compressor/compression/c;-><init>()V

    .line 336
    invoke-virtual {v10, v13}, Lcom/mimikko/mimikkoui/compressor/compression/c;->Q(Ljava/io/File;)V

    .line 337
    invoke-virtual {v10, v1}, Lcom/mimikko/mimikkoui/compressor/compression/c;->setRotation(I)V

    .line 338
    invoke-virtual {v10, v5, v6}, Lcom/mimikko/mimikkoui/compressor/compression/c;->setSize(II)V

    .line 339
    new-instance v1, Lcom/mimikko/mimikkoui/compressor/compression/b;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/compressor/compression/b;-><init>()V

    invoke-virtual {v1, v10}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(Lcom/mimikko/mimikkoui/compressor/compression/c;)Lcom/mimikko/mimikkoui/compressor/compression/b;

    move-result-object v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1e
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 340
    :try_start_1
    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1d
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 341
    :try_start_2
    invoke-virtual {v15}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1c
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const-wide/16 v24, -0x1

    if-ne v5, v2, :cond_b

    if-eq v6, v4, :cond_9

    move-object v14, v1

    move-object/from16 v26, v8

    move-object v12, v10

    goto :goto_6

    :cond_9
    const/4 v14, 0x0

    const-wide/16 v5, -0x1

    const-wide/16 v16, -0x1

    move-object v9, v1

    move-object/from16 v1, p0

    move-object v2, v9

    move-object v3, v10

    move-object v4, v8

    move-object/from16 v26, v8

    move-wide/from16 v7, v16

    move-object/from16 v27, v9

    move-object v9, v13

    move-object v12, v10

    move v10, v14

    .line 676
    :try_start_3
    invoke-direct/range {v1 .. v10}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->a(Landroid/media/MediaExtractor;Lcom/mimikko/mimikkoui/compressor/compression/b;Landroid/media/MediaCodec$BufferInfo;JJLjava/io/File;Z)J

    move-result-wide v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    cmp-long v3, v1, v24

    if-eqz v3, :cond_a

    move-wide v5, v1

    move-object/from16 v37, v13

    goto :goto_5

    :cond_a
    move-object/from16 v37, v13

    move-wide/from16 v5, v24

    :goto_5
    move-object/from16 v10, v26

    move-object/from16 v14, v27

    const/4 v11, 0x0

    move-object/from16 v26, v15

    goto/16 :goto_39

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v1, v11

    move-object/from16 v14, v27

    goto/16 :goto_43

    :catch_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v37, v13

    move-object/from16 v26, v15

    move-object/from16 v10, v27

    goto/16 :goto_40

    :cond_b
    move-object/from16 v26, v8

    move-object v12, v10

    move-object v14, v1

    :goto_6
    const/4 v1, 0x0

    .line 346
    :try_start_4
    invoke-direct {v11, v14, v1}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->a(Landroid/media/MediaExtractor;Z)I

    move-result v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1b
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-ltz v2, :cond_47

    .line 364
    :try_start_5
    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 365
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_18
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    const/16 v27, 0x2

    const/16 v28, 0x4

    if-ge v8, v3, :cond_14

    :try_start_6
    const-string v8, "video/avc"

    .line 366
    invoke-static {v8}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->fh(Ljava/lang/String;)Landroid/media/MediaCodecInfo;

    move-result-object v8

    const-string v3, "video/avc"

    .line 367
    invoke-static {v8, v3}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->a(Landroid/media/MediaCodecInfo;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_13

    .line 371
    invoke-virtual {v8}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v1, "OMX.qcom."

    .line 372
    invoke-virtual {v10, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 374
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x10

    if-ne v1, v10, :cond_d

    const-string v1, "lge"

    .line 375
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "nokia"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    :cond_c
    const/4 v10, 0x1

    goto :goto_7

    :cond_d
    const/4 v10, 0x0

    :goto_7
    const/16 v32, 0x1

    goto :goto_8

    :cond_e
    const-string v1, "OMX.Intel."

    .line 379
    invoke-virtual {v10, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v10, 0x0

    const/16 v32, 0x2

    goto :goto_8

    :cond_f
    const-string v1, "OMX.MTK.VIDEO.ENCODER.AVC"

    .line 381
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v10, 0x0

    const/16 v32, 0x3

    goto :goto_8

    :cond_10
    const-string v1, "OMX.SEC.AVC.Encoder"

    .line 383
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v10, 0x1

    const/16 v32, 0x4

    goto :goto_8

    :cond_11
    const-string v1, "OMX.TI.DUCATI1.VIDEO.H264E"

    .line 386
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v10, 0x0

    const/16 v32, 0x5

    goto :goto_8

    :cond_12
    const/4 v10, 0x0

    const/16 v32, 0x0

    :goto_8
    const-string v1, "MediaController"

    move/from16 v33, v3

    .line 389
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v34, v10

    const-string v10, "codec = "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " manufacturer = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "device = "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move/from16 v3, v32

    move/from16 v1, v33

    goto :goto_9

    .line 369
    :cond_13
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v3, "no supported color format"

    invoke-direct {v1, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object v1, v11

    goto/16 :goto_43

    :catch_1
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x0

    move-object/from16 v26, v15

    goto/16 :goto_36

    :cond_14
    const v1, 0x7f000789

    const/4 v3, 0x0

    const/16 v34, 0x0

    :goto_9
    :try_start_7
    const-string v8, "MediaController"

    .line 393
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_18
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v35, v15

    :try_start_8
    const-string v15, "colorFormat = "

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    mul-int v8, v5, v6

    mul-int/lit8 v10, v8, 0x3

    .line 397
    div-int/lit8 v10, v10, 0x2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_17
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-nez v3, :cond_15

    .line 399
    :try_start_9
    rem-int/lit8 v3, v6, 0x10

    if-eqz v3, :cond_18

    .line 400
    rem-int/lit8 v3, v6, 0x10

    const/16 v4, 0x10

    rsub-int/lit8 v3, v3, 0x10

    add-int/2addr v3, v6

    sub-int/2addr v3, v6

    mul-int v3, v3, v5

    mul-int/lit8 v4, v3, 0x5

    .line 402
    div-int/lit8 v4, v4, 0x4

    add-int/2addr v10, v4

    goto :goto_b

    :catch_2
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    goto/16 :goto_33

    :cond_15
    const/4 v15, 0x1

    if-ne v3, v15, :cond_16

    .line 405
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "lge"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    add-int/lit16 v3, v8, 0x7ff

    and-int/lit16 v3, v3, -0x800

    sub-int/2addr v3, v8

    add-int/2addr v10, v3

    goto :goto_b

    :cond_16
    const/4 v8, 0x5

    if-ne v3, v8, :cond_17

    goto :goto_a

    :cond_17
    const/4 v8, 0x3

    if-ne v3, v8, :cond_18

    const-string v3, "baidu"

    .line 417
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 418
    rem-int/lit8 v3, v6, 0x10

    const/16 v4, 0x10

    rsub-int/lit8 v3, v3, 0x10

    add-int/2addr v3, v6

    sub-int/2addr v3, v6

    mul-int v3, v3, v5

    mul-int/lit8 v4, v3, 0x5

    .line 420
    div-int/lit8 v4, v4, 0x4
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    add-int/2addr v10, v4

    goto :goto_b

    :cond_18
    :goto_a
    const/4 v3, 0x0

    .line 424
    :goto_b
    :try_start_a
    invoke-virtual {v14, v2}, Landroid/media/MediaExtractor;->selectTrack(I)V

    move/from16 v36, v3

    const-wide/16 v3, 0x0

    const/4 v8, 0x0

    .line 428
    invoke-virtual {v14, v3, v4, v8}, Landroid/media/MediaExtractor;->seekTo(JI)V

    .line 430
    invoke-virtual {v14, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v3

    const-string v4, "video/avc"

    .line 432
    invoke-static {v4, v5, v6}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v4

    const-string v8, "color-format"

    .line 433
    invoke-virtual {v4, v8, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v8, "bitrate"

    if-eqz v7, :cond_19

    goto :goto_c

    :cond_19
    const v7, 0xe1000

    .line 434
    :goto_c
    invoke-virtual {v4, v8, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v7, "frame-rate"

    const/16 v8, 0x19

    .line 435
    invoke-virtual {v4, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v7, "i-frame-interval"

    const/16 v8, 0xa

    .line 436
    invoke-virtual {v4, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 437
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_17
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    const/16 v8, 0x12

    if-ge v7, v8, :cond_1a

    :try_start_b
    const-string v7, "stride"

    add-int/lit8 v8, v5, 0x20

    .line 438
    invoke-virtual {v4, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v7, "slice-height"

    .line 439
    invoke-virtual {v4, v7, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :cond_1a
    :try_start_c
    const-string v7, "video/avc"

    .line 442
    invoke-static {v7}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v7
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_17
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    const/4 v8, 0x1

    const/4 v15, 0x0

    .line 443
    :try_start_d
    invoke-virtual {v7, v4, v15, v15, v8}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 444
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_16
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    const/16 v8, 0x12

    if-lt v4, v8, :cond_1b

    .line 445
    :try_start_e
    new-instance v4, Lcom/mimikko/mimikkoui/compressor/compression/a;

    invoke-virtual {v7}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v8

    invoke-direct {v4, v8}, Lcom/mimikko/mimikkoui/compressor/compression/a;-><init>(Landroid/view/Surface;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_4
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 446
    :try_start_f
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/compressor/compression/a;->ZX()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_3
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    goto :goto_d

    :catch_3
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    goto/16 :goto_34

    :catch_4
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    goto/16 :goto_31

    :cond_1b
    const/4 v4, 0x0

    .line 448
    :goto_d
    :try_start_10
    invoke-virtual {v7}, Landroid/media/MediaCodec;->start()V

    const-string v8, "mime"

    .line 450
    invoke-virtual {v3, v8}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v8
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_15
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 451
    :try_start_11
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_14
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    move-object/from16 v37, v13

    const/16 v13, 0x12

    if-lt v15, v13, :cond_1c

    .line 452
    :try_start_12
    new-instance v9, Lcom/mimikko/mimikkoui/compressor/compression/d;

    invoke-direct {v9}, Lcom/mimikko/mimikkoui/compressor/compression/d;-><init>()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_5
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    move-object v13, v9

    goto :goto_e

    :catch_5
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    goto/16 :goto_35

    .line 454
    :cond_1c
    :try_start_13
    new-instance v13, Lcom/mimikko/mimikkoui/compressor/compression/d;

    invoke-direct {v13, v5, v6, v9}, Lcom/mimikko/mimikkoui/compressor/compression/d;-><init>(III)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    .line 456
    :goto_e
    :try_start_14
    invoke-virtual {v13}, Lcom/mimikko/mimikkoui/compressor/compression/d;->getSurface()Landroid/view/Surface;

    move-result-object v9

    move/from16 v38, v10

    const/4 v10, 0x0

    const/4 v15, 0x0

    invoke-virtual {v8, v3, v9, v10, v15}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 457
    invoke-virtual {v8}, Landroid/media/MediaCodec;->start()V

    .line 463
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_12
    .catchall {:try_start_14 .. :try_end_14} :catchall_2

    const/16 v9, 0x15

    if-ge v3, v9, :cond_1e

    .line 464
    :try_start_15
    invoke-virtual {v8}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 465
    invoke-virtual {v7}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 466
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x12

    if-ge v15, v9, :cond_1d

    .line 467
    invoke-virtual {v7}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v9
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_6
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    move-object/from16 v30, v3

    move-object/from16 v31, v9

    const/4 v3, 0x0

    const/4 v9, 0x0

    const/16 v29, -0x5

    goto :goto_11

    :cond_1d
    move-object/from16 v30, v3

    const/4 v3, 0x0

    const/4 v9, 0x0

    const/16 v29, -0x5

    goto :goto_10

    :catch_6
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    move-object/from16 v10, v26

    :goto_f
    move-object/from16 v26, v35

    goto/16 :goto_36

    :cond_1e
    const/4 v3, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v29, -0x5

    const/16 v30, 0x0

    :goto_10
    const/16 v31, 0x0

    :goto_11
    if-nez v3, :cond_43

    move/from16 v40, v3

    move-object/from16 v39, v4

    const-wide/16 v3, 0x9c4

    if-nez v9, :cond_24

    .line 474
    :try_start_16
    invoke-virtual {v14}, Landroid/media/MediaExtractor;->getSampleTrackIndex()I

    move-result v15

    if-ne v15, v2, :cond_22

    .line 476
    invoke-virtual {v8, v3, v4}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v15

    if-ltz v15, :cond_21

    .line 479
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x15

    if-ge v3, v4, :cond_1f

    .line 480
    aget-object v3, v10, v15

    :goto_12
    const/4 v4, 0x0

    goto :goto_13

    .line 482
    :cond_1f
    invoke-virtual {v8, v15}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    goto :goto_12

    .line 484
    :goto_13
    invoke-virtual {v14, v3, v4}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v18

    if-gez v18, :cond_20

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x4

    move v3, v15

    const/4 v4, -0x1

    move-object v15, v8

    move/from16 v16, v3

    .line 486
    invoke-virtual/range {v15 .. v21}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    const/4 v9, 0x1

    goto :goto_14

    :cond_20
    move v3, v15

    const/4 v4, -0x1

    const/16 v17, 0x0

    .line 489
    invoke-virtual {v14}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v19

    const/16 v21, 0x0

    move-object v15, v8

    move/from16 v16, v3

    invoke-virtual/range {v15 .. v21}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 490
    invoke-virtual {v14}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_14

    :cond_21
    const/4 v4, -0x1

    goto :goto_14

    :cond_22
    const/4 v4, -0x1

    if-ne v15, v4, :cond_23

    const/4 v3, 0x1

    goto :goto_15

    :cond_23
    :goto_14
    const/4 v3, 0x0

    :goto_15
    if-eqz v3, :cond_24

    move/from16 v41, v5

    const-wide/16 v4, 0x9c4

    .line 497
    invoke-virtual {v8, v4, v5}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v16

    if-ltz v16, :cond_25

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x4

    move-object v15, v8

    .line 499
    invoke-virtual/range {v15 .. v21}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_7
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    const/4 v9, 0x1

    goto :goto_17

    :cond_24
    move/from16 v41, v5

    goto :goto_17

    :catch_7
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    move-object/from16 v10, v26

    :goto_16
    move-object/from16 v26, v35

    move-object/from16 v4, v39

    goto/16 :goto_36

    :cond_25
    :goto_17
    move/from16 v5, v29

    const/4 v3, 0x1

    const/4 v4, 0x1

    :goto_18
    if-nez v3, :cond_27

    if-eqz v4, :cond_26

    goto :goto_19

    :cond_26
    move/from16 v29, v5

    move-object/from16 v4, v39

    move/from16 v3, v40

    move/from16 v5, v41

    goto/16 :goto_11

    :cond_27
    :goto_19
    move/from16 v42, v3

    move/from16 v43, v4

    move/from16 v44, v9

    move-object/from16 v15, v26

    const-wide/16 v3, 0x9c4

    .line 508
    :try_start_17
    invoke-virtual {v7, v15, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v9
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_11
    .catchall {:try_start_17 .. :try_end_17} :catchall_2

    const/4 v3, -0x1

    if-ne v9, v3, :cond_28

    move/from16 v46, v2

    move-object/from16 v45, v10

    move/from16 v4, v41

    const/4 v2, -0x1

    const/16 v43, 0x0

    goto/16 :goto_23

    :cond_28
    const/4 v3, -0x3

    if-ne v9, v3, :cond_2a

    .line 512
    :try_start_18
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x15

    if-ge v3, v4, :cond_29

    .line 513
    invoke-virtual {v7}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v30

    :cond_29
    :goto_1a
    move/from16 v46, v2

    move-object/from16 v45, v10

    move/from16 v4, v41

    :goto_1b
    const/4 v2, -0x1

    goto/16 :goto_23

    :catch_8
    move-exception v0

    move-object v1, v0

    move/from16 v46, v2

    :goto_1c
    move-object v10, v15

    goto :goto_16

    :cond_2a
    const/4 v3, -0x2

    if-ne v9, v3, :cond_2b

    .line 516
    invoke-virtual {v7}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v3

    const/4 v4, -0x5

    if-ne v5, v4, :cond_29

    const/4 v4, 0x0

    .line 518
    invoke-virtual {v12, v3, v4}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(Landroid/media/MediaFormat;Z)I

    move-result v3
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_8
    .catchall {:try_start_18 .. :try_end_18} :catchall_1

    move v5, v3

    goto :goto_1a

    :cond_2b
    if-ltz v9, :cond_42

    .line 524
    :try_start_19
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_11
    .catchall {:try_start_19 .. :try_end_19} :catchall_2

    const/16 v4, 0x15

    if-ge v3, v4, :cond_2c

    .line 525
    :try_start_1a
    aget-object v3, v30, v9
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_8
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    goto :goto_1d

    .line 527
    :cond_2c
    :try_start_1b
    invoke-virtual {v7, v9}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    :goto_1d
    if-eqz v3, :cond_41

    .line 532
    iget v4, v15, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_11
    .catchall {:try_start_1b .. :try_end_1b} :catchall_2

    move-object/from16 v45, v10

    const/4 v10, 0x1

    if-le v4, v10, :cond_31

    .line 533
    :try_start_1c
    iget v4, v15, Landroid/media/MediaCodec$BufferInfo;->flags:I
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_9
    .catchall {:try_start_1c .. :try_end_1c} :catchall_2

    and-int/lit8 v4, v4, 0x2

    if-nez v4, :cond_2d

    const/4 v4, 0x0

    .line 534
    :try_start_1d
    invoke-virtual {v12, v5, v3, v15, v4}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;Z)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 535
    invoke-direct {v11, v4, v4}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->r(ZZ)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_8
    .catchall {:try_start_1d .. :try_end_1d} :catchall_1

    goto/16 :goto_20

    :cond_2d
    const/4 v4, -0x5

    if-ne v5, v4, :cond_31

    .line 538
    :try_start_1e
    iget v4, v15, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v4, v4, [B

    .line 539
    iget v5, v15, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v10, v15, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v5, v10

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 540
    iget v5, v15, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 541
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 544
    iget v3, v15, Landroid/media/MediaCodec$BufferInfo;->size:I

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    :goto_1e
    if-ltz v3, :cond_2f

    const/4 v10, 0x3

    if-le v3, v10, :cond_2f

    .line 546
    aget-byte v10, v4, v3

    if-ne v10, v5, :cond_2e

    add-int/lit8 v5, v3, -0x1

    aget-byte v5, v4, v5

    if-nez v5, :cond_2e

    add-int/lit8 v5, v3, -0x2

    aget-byte v5, v4, v5

    if-nez v5, :cond_2e

    add-int/lit8 v5, v3, -0x3

    aget-byte v10, v4, v5

    if-nez v10, :cond_2e

    .line 547
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 548
    iget v3, v15, Landroid/media/MediaCodec$BufferInfo;->size:I

    sub-int/2addr v3, v5

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_9
    .catchall {:try_start_1e .. :try_end_1e} :catchall_2

    move/from16 v46, v2

    const/4 v11, 0x0

    .line 549
    :try_start_1f
    invoke-virtual {v10, v4, v11, v5}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 550
    iget v2, v15, Landroid/media/MediaCodec$BufferInfo;->size:I

    sub-int/2addr v2, v5

    invoke-virtual {v3, v4, v5, v2}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_1f

    :cond_2e
    move/from16 v46, v2

    add-int/lit8 v3, v3, -0x1

    move/from16 v2, v46

    const/4 v5, 0x1

    move-object/from16 v11, p0

    goto :goto_1e

    :cond_2f
    move/from16 v46, v2

    const/4 v3, 0x0

    const/4 v10, 0x0

    :goto_1f
    const-string v2, "video/avc"

    move/from16 v4, v41

    .line 558
    invoke-static {v2, v4, v6}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v2

    if-eqz v10, :cond_30

    if-eqz v3, :cond_30

    const-string v5, "csd-0"

    .line 560
    invoke-virtual {v2, v5, v10}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    const-string v5, "csd-1"

    .line 561
    invoke-virtual {v2, v5, v3}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    :cond_30
    const/4 v3, 0x0

    .line 563
    invoke-virtual {v12, v2, v3}, Lcom/mimikko/mimikkoui/compressor/compression/b;->a(Landroid/media/MediaFormat;Z)I

    move-result v2
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_a
    .catchall {:try_start_1f .. :try_end_1f} :catchall_2

    move v5, v2

    goto :goto_21

    :catch_9
    move-exception v0

    move/from16 v46, v2

    goto/16 :goto_27

    :cond_31
    :goto_20
    move/from16 v46, v2

    move/from16 v4, v41

    .line 566
    :goto_21
    :try_start_20
    iget v2, v15, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_32

    const/4 v2, 0x0

    const/16 v40, 0x1

    goto :goto_22

    :cond_32
    const/4 v2, 0x0

    const/16 v40, 0x0

    .line 567
    :goto_22
    invoke-virtual {v7, v9, v2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    goto/16 :goto_1b

    :goto_23
    if-eq v9, v2, :cond_33

    move/from16 v41, v4

    move-object/from16 v26, v15

    move/from16 v3, v42

    move/from16 v4, v43

    move/from16 v9, v44

    move-object/from16 v10, v45

    move/from16 v2, v46

    move-object/from16 v11, p0

    goto/16 :goto_18

    :cond_33
    const-wide/16 v9, 0x9c4

    .line 574
    invoke-virtual {v8, v15, v9, v10}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_f
    .catchall {:try_start_20 .. :try_end_20} :catchall_2

    if-ne v3, v2, :cond_35

    move/from16 v48, v4

    move-object v10, v15

    move-object/from16 v26, v35

    move-object/from16 v11, v39

    :cond_34
    :goto_24
    const/4 v3, 0x0

    goto/16 :goto_2d

    :cond_35
    const/4 v9, -0x3

    if-ne v3, v9, :cond_36

    goto :goto_25

    :cond_36
    const/4 v9, -0x2

    if-ne v3, v9, :cond_37

    .line 580
    :try_start_21
    invoke-virtual {v8}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v3

    const-string v9, "MediaController"

    .line 581
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "newFormat = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_a
    .catchall {:try_start_21 .. :try_end_21} :catchall_2

    :goto_25
    move/from16 v48, v4

    move-object v10, v15

    move-object/from16 v26, v35

    move-object/from16 v11, v39

    :goto_26
    move/from16 v3, v42

    goto/16 :goto_2d

    :catch_a
    move-exception v0

    :goto_27
    move-object v1, v0

    goto/16 :goto_1c

    :cond_37
    if-ltz v3, :cond_40

    .line 586
    :try_start_22
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_f
    .catchall {:try_start_22 .. :try_end_22} :catchall_2

    const/16 v10, 0x12

    if-lt v9, v10, :cond_3a

    .line 587
    :try_start_23
    iget v9, v15, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_a
    .catchall {:try_start_23 .. :try_end_23} :catchall_2

    if-eqz v9, :cond_39

    :cond_38
    :goto_28
    const/4 v9, 0x1

    goto :goto_29

    :cond_39
    const/4 v9, 0x0

    goto :goto_29

    .line 589
    :cond_3a
    :try_start_24
    iget v9, v15, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_f
    .catchall {:try_start_24 .. :try_end_24} :catchall_2

    if-nez v9, :cond_38

    :try_start_25
    iget-wide v9, v15, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_a
    .catchall {:try_start_25 .. :try_end_25} :catchall_2

    const-wide/16 v16, 0x0

    cmp-long v11, v9, v16

    if-eqz v11, :cond_39

    goto :goto_28

    .line 605
    :goto_29
    :try_start_26
    invoke-virtual {v8, v3, v9}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_f
    .catchall {:try_start_26 .. :try_end_26} :catchall_2

    if-eqz v9, :cond_3d

    .line 609
    :try_start_27
    invoke-virtual {v13}, Lcom/mimikko/mimikkoui/compressor/compression/d;->aae()V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_b
    .catchall {:try_start_27 .. :try_end_27} :catchall_2

    const/4 v3, 0x0

    goto :goto_2a

    :catch_b
    move-exception v0

    move-object v3, v0

    :try_start_28
    const-string v9, "MediaController"

    .line 612
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    :goto_2a
    if-nez v3, :cond_3d

    .line 615
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_f
    .catchall {:try_start_28 .. :try_end_28} :catchall_2

    const/16 v9, 0x12

    if-lt v3, v9, :cond_3b

    const/4 v3, 0x0

    .line 616
    :try_start_29
    invoke-virtual {v13, v3}, Lcom/mimikko/mimikkoui/compressor/compression/d;->cL(Z)V

    .line 617
    iget-wide v9, v15, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_d
    .catchall {:try_start_29 .. :try_end_29} :catchall_2

    const-wide/16 v16, 0x3e8

    mul-long v9, v9, v16

    move-object/from16 v11, v39

    :try_start_2a
    invoke-virtual {v11, v9, v10}, Lcom/mimikko/mimikkoui/compressor/compression/a;->bY(J)V

    .line 618
    invoke-virtual {v11}, Lcom/mimikko/mimikkoui/compressor/compression/a;->ZY()Z
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_c
    .catchall {:try_start_2a .. :try_end_2a} :catchall_2

    move-object v10, v15

    move-object/from16 v26, v35

    goto/16 :goto_2c

    :catch_c
    move-exception v0

    goto :goto_2b

    :catch_d
    move-exception v0

    move-object/from16 v11, v39

    :goto_2b
    move-object v1, v0

    move-object v4, v11

    move-object v10, v15

    goto/16 :goto_f

    :cond_3b
    move-object/from16 v11, v39

    const-wide/16 v9, 0x9c4

    .line 620
    :try_start_2b
    invoke-virtual {v7, v9, v10}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v3

    if-ltz v3, :cond_3c

    const/4 v9, 0x1

    .line 622
    invoke-virtual {v13, v9}, Lcom/mimikko/mimikkoui/compressor/compression/d;->cL(Z)V

    .line 623
    invoke-virtual {v13}, Lcom/mimikko/mimikkoui/compressor/compression/d;->aaf()Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 624
    aget-object v16, v31, v3

    .line 625
    invoke-virtual/range {v16 .. v16}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_e
    .catchall {:try_start_2b .. :try_end_2b} :catchall_2

    move-object v10, v15

    move-object/from16 v26, v35

    move-object v15, v9

    move/from16 v17, v1

    move/from16 v18, v4

    move/from16 v19, v6

    move/from16 v20, v36

    move/from16 v21, v34

    .line 626
    :try_start_2c
    invoke-static/range {v15 .. v21}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->convertVideoFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;IIIII)I

    const/16 v17, 0x0

    move/from16 v47, v3

    .line 627
    iget-wide v2, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const/16 v21, 0x0

    move-object v15, v7

    move/from16 v16, v47

    move/from16 v18, v38

    move-wide/from16 v19, v2

    invoke-virtual/range {v15 .. v21}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto :goto_2c

    :cond_3c
    move-object v10, v15

    move-object/from16 v26, v35

    const-string v2, "MediaController"

    const-string v3, "input buffer not available"

    .line 629
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2c

    :catch_e
    move-exception v0

    move-object v10, v15

    move-object/from16 v26, v35

    goto/16 :goto_2f

    :cond_3d
    move-object v10, v15

    move-object/from16 v26, v35

    move-object/from16 v11, v39

    .line 634
    :goto_2c
    iget v2, v10, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_3f

    const-string v2, "MediaController"

    const-string v3, "decoder stream end"

    .line 636
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x12

    if-lt v2, v3, :cond_3e

    .line 638
    invoke-virtual {v7}, Landroid/media/MediaCodec;->signalEndOfInputStream()V

    move/from16 v48, v4

    goto/16 :goto_24

    :cond_3e
    move/from16 v48, v4

    const-wide/16 v3, 0x9c4

    .line 640
    invoke-virtual {v7, v3, v4}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v16

    if-ltz v16, :cond_34

    const/16 v17, 0x0

    const/16 v18, 0x1

    .line 642
    iget-wide v3, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const/16 v21, 0x4

    move-object v15, v7

    move-wide/from16 v19, v3

    invoke-virtual/range {v15 .. v21}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto/16 :goto_24

    :cond_3f
    move/from16 v48, v4

    goto/16 :goto_26

    :goto_2d
    move-object/from16 v39, v11

    move-object/from16 v35, v26

    move/from16 v4, v43

    move/from16 v9, v44

    move/from16 v2, v46

    move/from16 v41, v48

    move-object/from16 v11, p0

    move-object/from16 v26, v10

    move-object/from16 v10, v45

    goto/16 :goto_18

    :cond_40
    move-object v10, v15

    move-object/from16 v26, v35

    move-object/from16 v11, v39

    .line 583
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unexpected result from decoder.dequeueOutputBuffer: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_f
    move-exception v0

    goto :goto_2e

    :cond_41
    move/from16 v46, v2

    move-object v10, v15

    move-object/from16 v26, v35

    move-object/from16 v11, v39

    .line 530
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "encoderOutputBuffer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " was null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_42
    move/from16 v46, v2

    move-object v10, v15

    move-object/from16 v26, v35

    move-object/from16 v11, v39

    .line 521
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unexpected result from encoder.dequeueOutputBuffer: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_10
    .catchall {:try_start_2c .. :try_end_2c} :catchall_2

    :catch_10
    move-exception v0

    goto :goto_2f

    :catch_11
    move-exception v0

    move/from16 v46, v2

    :goto_2e
    move-object v10, v15

    move-object/from16 v26, v35

    move-object/from16 v11, v39

    :goto_2f
    move-object v1, v0

    move-object v4, v11

    goto/16 :goto_36

    :cond_43
    move/from16 v46, v2

    move-object v11, v4

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    move/from16 v1, v46

    const/4 v2, 0x0

    goto/16 :goto_37

    :catch_12
    move-exception v0

    move/from16 v46, v2

    move-object v11, v4

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    move-object v1, v0

    goto :goto_36

    :catch_13
    move-exception v0

    move/from16 v46, v2

    move-object v11, v4

    goto :goto_30

    :catch_14
    move-exception v0

    move/from16 v46, v2

    move-object v11, v4

    move-object/from16 v37, v13

    :goto_30
    move-object/from16 v10, v26

    move-object/from16 v26, v35

    move-object v1, v0

    goto :goto_35

    :catch_15
    move-exception v0

    move/from16 v46, v2

    move-object v11, v4

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    move-object v1, v0

    goto :goto_34

    :catch_16
    move-exception v0

    move/from16 v46, v2

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    move-object v1, v0

    :goto_31
    const/4 v4, 0x0

    goto :goto_34

    :catch_17
    move-exception v0

    move/from16 v46, v2

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v35

    goto :goto_32

    :catch_18
    move-exception v0

    move/from16 v46, v2

    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v15

    :goto_32
    move-object v1, v0

    :goto_33
    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_34
    const/4 v8, 0x0

    :goto_35
    const/4 v13, 0x0

    :goto_36
    :try_start_2d
    const-string v2, "MediaController"

    .line 654
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v11, v4

    move/from16 v1, v46

    const/4 v2, 0x1

    .line 658
    :goto_37
    invoke-virtual {v14, v1}, Landroid/media/MediaExtractor;->unselectTrack(I)V

    if-eqz v13, :cond_44

    .line 661
    invoke-virtual {v13}, Lcom/mimikko/mimikkoui/compressor/compression/d;->release()V

    :cond_44
    if-eqz v11, :cond_45

    .line 664
    invoke-virtual {v11}, Lcom/mimikko/mimikkoui/compressor/compression/a;->release()V

    :cond_45
    if-eqz v8, :cond_46

    .line 667
    invoke-virtual {v8}, Landroid/media/MediaCodec;->stop()V

    .line 668
    invoke-virtual {v8}, Landroid/media/MediaCodec;->release()V

    :cond_46
    if-eqz v7, :cond_48

    .line 671
    invoke-virtual {v7}, Landroid/media/MediaCodec;->stop()V

    .line 672
    invoke-virtual {v7}, Landroid/media/MediaCodec;->release()V

    goto :goto_38

    :cond_47
    move-object/from16 v37, v13

    move-object/from16 v10, v26

    move-object/from16 v26, v15

    const/4 v2, 0x0

    :cond_48
    :goto_38
    move v11, v2

    move-wide/from16 v5, v24

    :goto_39
    if-nez v11, :cond_49

    const/4 v13, 0x1

    const-wide/16 v7, -0x1

    move-object/from16 v1, p0

    move-object v2, v14

    move-object v3, v12

    move-object v4, v10

    move-object/from16 v9, v37

    move v10, v13

    .line 682
    invoke-direct/range {v1 .. v10}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->a(Landroid/media/MediaExtractor;Lcom/mimikko/mimikkoui/compressor/compression/b;Landroid/media/MediaCodec$BufferInfo;JJLjava/io/File;Z)J
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_19
    .catchall {:try_start_2d .. :try_end_2d} :catchall_2

    goto :goto_3a

    :catch_19
    move-exception v0

    goto :goto_3e

    .line 689
    :cond_49
    :goto_3a
    invoke-virtual {v14}, Landroid/media/MediaExtractor;->release()V

    if-eqz v12, :cond_4a

    const/4 v1, 0x0

    .line 693
    :try_start_2e
    invoke-virtual {v12, v1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->cK(Z)V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_1a

    goto :goto_3b

    :catch_1a
    move-exception v0

    move-object v1, v0

    const-string v2, "MediaController"

    .line 695
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " conver video "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    :goto_3b
    const-string v1, "MediaController"

    .line 698
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "time = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v3, v3, v22

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_42

    :catchall_2
    move-exception v0

    goto :goto_3c

    :catch_1b
    move-exception v0

    goto :goto_3d

    :catchall_3
    move-exception v0

    move-object v14, v1

    move-object v12, v10

    :goto_3c
    move-object v2, v0

    move-object/from16 v1, p0

    goto/16 :goto_43

    :catch_1c
    move-exception v0

    move-object v14, v1

    move-object v12, v10

    :goto_3d
    move-object/from16 v37, v13

    move-object/from16 v26, v15

    :goto_3e
    move-object v1, v0

    move-object v10, v14

    goto :goto_40

    :catchall_4
    move-exception v0

    move-object v12, v10

    move-object v2, v0

    move-object/from16 v1, p0

    goto :goto_3f

    :catch_1d
    move-exception v0

    move-object v12, v10

    move-object/from16 v37, v13

    move-object/from16 v26, v15

    move-object v1, v0

    const/4 v10, 0x0

    goto :goto_40

    :catchall_5
    move-exception v0

    move-object v2, v0

    move-object/from16 v1, p0

    const/4 v12, 0x0

    :goto_3f
    const/4 v14, 0x0

    goto/16 :goto_43

    :catch_1e
    move-exception v0

    move-object/from16 v37, v13

    move-object/from16 v26, v15

    move-object v1, v0

    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_40
    :try_start_2f
    const-string v2, "MediaController"

    .line 686
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " conver video "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_6

    if-eqz v10, :cond_4b

    .line 689
    invoke-virtual {v10}, Landroid/media/MediaExtractor;->release()V

    :cond_4b
    if-eqz v12, :cond_4c

    const/4 v1, 0x0

    .line 693
    :try_start_30
    invoke-virtual {v12, v1}, Lcom/mimikko/mimikkoui/compressor/compression/b;->cK(Z)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_1f

    goto :goto_41

    :catch_1f
    move-exception v0

    move-object v1, v0

    const-string v2, "MediaController"

    .line 695
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " conver video "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4c
    :goto_41
    const-string v1, "MediaController"

    .line 698
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "time = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v3, v3, v22

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v11, 0x1

    :goto_42
    move-object/from16 v1, p0

    const/4 v2, 0x1

    .line 704
    invoke-direct {v1, v2, v11}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->r(ZZ)V

    const-string v2, "MediaController"

    .line 706
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sourcePath = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "MediaController"

    .line 707
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cacheFile path = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v37 .. v37}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "MediaController"

    .line 708
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "inputFile path = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v26 .. v26}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    invoke-virtual/range {v37 .. v37}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    return-object v2

    :catchall_6
    move-exception v0

    move-object/from16 v1, p0

    move-object v2, v0

    move-object v14, v10

    :goto_43
    if-eqz v14, :cond_4d

    .line 689
    invoke-virtual {v14}, Landroid/media/MediaExtractor;->release()V

    :cond_4d
    if-eqz v12, :cond_4e

    const/4 v3, 0x0

    .line 693
    :try_start_31
    invoke-virtual {v12, v3}, Lcom/mimikko/mimikkoui/compressor/compression/b;->cK(Z)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_20

    goto :goto_44

    :catch_20
    move-exception v0

    move-object v3, v0

    .line 695
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " conver video "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MediaController"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    :cond_4e
    :goto_44
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "time = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v4, v4, v22

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MediaController"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    throw v2

    :cond_4f
    move-object v1, v11

    const/4 v2, 0x1

    .line 701
    invoke-direct {v1, v2, v2}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->r(ZZ)V

    const/4 v2, 0x0

    return-object v2
.end method

.method public e(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 155
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->f(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public g(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .locals 6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 247
    invoke-virtual/range {v0 .. v5}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController;->a(Ljava/lang/String;Ljava/io/File;III)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
