.class public Ldef/aud;
.super Lcom/mimikko/live2d/framework/c;
.source "Live2dModel.java"


# static fields
.field private static bPq:Ljava/nio/FloatBuffer;

.field private static bPr:Ljava/nio/FloatBuffer;


# instance fields
.field public TAG:Ljava/lang/String;

.field private bPs:Ldef/auj;

.field private bPt:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 63
    invoke-direct {p0}, Lcom/mimikko/live2d/framework/c;-><init>()V

    const-string v0, "ServantModel "

    .line 57
    iput-object v0, p0, Ldef/aud;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Ldef/aud;->bPs:Ldef/auj;

    .line 64
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 65
    iput-boolean v0, p0, Ldef/aud;->bMN:Z

    .line 66
    iget-object v0, p0, Ldef/aud;->bMH:Lcom/mimikko/live2d/framework/h;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/h;->gu(Z)V

    .line 67
    iget-object v0, p0, Ldef/aud;->bMI:Lcom/mimikko/live2d/framework/h;

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/h;->gu(Z)V

    :cond_0
    return-void
.end method

.method private b(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 265
    iget-object v2, v0, Ldef/aud;->bML:Lcom/mimikko/live2d/framework/e;

    if-nez v2, :cond_0

    return-void

    :cond_0
    const/16 v2, 0xde1

    .line 268
    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    const v3, 0x8078

    .line 269
    invoke-interface {v1, v3}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    const v4, 0x8074

    .line 270
    invoke-interface {v1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    const v5, 0x8076

    .line 271
    invoke-interface {v1, v5}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 272
    invoke-interface/range {p1 .. p1}, Ljavax/microedition/khronos/opengles/GL10;->glPushMatrix()V

    .line 274
    iget-object v6, v0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    .line 275
    iget-object v6, v0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    invoke-virtual {v6}, Lcom/mimikko/live2d/framework/g;->getArray()[F

    move-result-object v6

    invoke-interface {v1, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glMultMatrixf([FI)V

    .line 277
    :cond_1
    iget-object v6, v0, Ldef/aud;->bML:Lcom/mimikko/live2d/framework/e;

    invoke-virtual {v6}, Lcom/mimikko/live2d/framework/e;->getCount()I

    move-result v6

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v6, :cond_9

    .line 280
    iget-object v9, v0, Ldef/aud;->bML:Lcom/mimikko/live2d/framework/e;

    invoke-virtual {v9, v8}, Lcom/mimikko/live2d/framework/e;->js(I)Lcom/mimikko/live2d/framework/a;

    move-result-object v9

    if-nez v9, :cond_2

    goto/16 :goto_2

    .line 284
    :cond_2
    invoke-virtual {v9}, Lcom/mimikko/live2d/framework/a;->XX()Ljava/lang/String;

    move-result-object v9

    .line 285
    iget-object v10, v0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v10, v9}, Ljp/live2d/ALive2DModel;->mK(Ljava/lang/String;)I

    move-result v9

    if-gez v9, :cond_3

    goto/16 :goto_2

    .line 288
    :cond_3
    iget-object v10, v0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v10, v9}, Ljp/live2d/ALive2DModel;->qT(I)[F

    move-result-object v9

    .line 289
    iget-object v10, v0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v10}, Ljp/live2d/ALive2DModel;->getCanvasWidth()F

    move-result v10

    .line 291
    iget-object v11, v0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v11}, Ljp/live2d/ALive2DModel;->getCanvasHeight()F

    move-result v11

    const/4 v12, 0x0

    move v12, v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    move v11, v10

    const/4 v10, 0x0

    .line 294
    :goto_1
    array-length v15, v9

    if-ge v10, v15, :cond_8

    .line 295
    aget v15, v9, v10

    add-int/lit8 v16, v10, 0x1

    .line 296
    aget v16, v9, v16

    cmpg-float v17, v15, v11

    if-gez v17, :cond_4

    move v11, v15

    :cond_4
    cmpl-float v17, v15, v13

    if-lez v17, :cond_5

    move v13, v15

    :cond_5
    cmpg-float v15, v16, v12

    if-gez v15, :cond_6

    move/from16 v12, v16

    :cond_6
    cmpl-float v15, v16, v14

    if-lez v15, :cond_7

    move/from16 v14, v16

    :cond_7
    add-int/lit8 v10, v10, 0x2

    goto :goto_1

    :cond_8
    const/16 v9, 0xa

    .line 307
    new-array v9, v9, [F

    aput v11, v9, v7

    const/4 v10, 0x1

    aput v12, v9, v10

    const/4 v10, 0x2

    aput v13, v9, v10

    const/4 v15, 0x3

    aput v12, v9, v15

    const/4 v5, 0x4

    aput v13, v9, v5

    const/4 v13, 0x5

    aput v14, v9, v13

    const/16 v16, 0x6

    aput v11, v9, v16

    const/16 v16, 0x7

    aput v14, v9, v16

    const/16 v14, 0x8

    aput v11, v9, v14

    const/16 v11, 0x9

    aput v12, v9, v11

    const/16 v11, 0x14

    .line 313
    new-array v11, v11, [F

    fill-array-data v11, :array_0

    int-to-float v12, v13

    .line 315
    invoke-interface {v1, v12}, Ljavax/microedition/khronos/opengles/GL10;->glLineWidth(F)V

    .line 316
    sget-object v12, Ldef/aud;->bPq:Ljava/nio/FloatBuffer;

    invoke-static {v12, v9}, Ldef/aug;->a(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;

    move-result-object v9

    const/16 v12, 0x1406

    invoke-interface {v1, v10, v12, v7, v9}, Ljavax/microedition/khronos/opengles/GL10;->glVertexPointer(IIILjava/nio/Buffer;)V

    .line 317
    sget-object v9, Ldef/aud;->bPr:Ljava/nio/FloatBuffer;

    invoke-static {v9, v11}, Ldef/aug;->a(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;

    move-result-object v9

    invoke-interface {v1, v5, v12, v7, v9}, Ljavax/microedition/khronos/opengles/GL10;->glColorPointer(IIILjava/nio/Buffer;)V

    .line 318
    invoke-interface {v1, v15, v7, v13}, Ljavax/microedition/khronos/opengles/GL10;->glDrawArrays(III)V

    :goto_2
    add-int/lit8 v8, v8, 0x1

    const v5, 0x8076

    goto/16 :goto_0

    .line 321
    :cond_9
    invoke-interface/range {p1 .. p1}, Ljavax/microedition/khronos/opengles/GL10;->glPopMatrix()V

    .line 322
    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    .line 323
    invoke-interface {v1, v3}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    .line 324
    invoke-interface {v1, v4}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    const v2, 0x8076

    .line 325
    invoke-interface {v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f000000    # 0.5f
    .end array-data
.end method


# virtual methods
.method public Yu()V
    .locals 1

    const v0, 0x3dcccccd    # 0.1f

    .line 379
    iput v0, p0, Ldef/aud;->bMP:F

    return-void
.end method

.method public a(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 90
    iput-boolean v0, p0, Ldef/aud;->bMO:Z

    const/4 v1, 0x0

    .line 91
    iput-boolean v1, p0, Ldef/aud;->initialized:Z

    .line 92
    iget-object v2, p0, Ldef/aud;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "modelSettingPath:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "/"

    .line 93
    invoke-virtual {p2, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ldef/aud;->bPt:Ljava/lang/String;

    .line 94
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v2

    check-cast v2, Ldef/aue;

    .line 95
    invoke-virtual {v2, p1}, Ldef/aue;->d(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 97
    sget-boolean p1, Ldef/aub;->bOU:Z

    if-eqz p1, :cond_0

    .line 98
    iget-object p1, p0, Ldef/aud;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "json : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :cond_0
    :try_start_0
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object p1

    invoke-static {p2}, Ldef/auh;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/auc;->D(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object p1

    .line 102
    new-instance p2, Ldef/auk;

    invoke-direct {p2, p1}, Ldef/auk;-><init>(Ljava/io/InputStream;)V

    iput-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    .line 103
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    iget-object p1, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p1}, Ldef/auj;->YC()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 111
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Ldef/aud;->TAG:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2}, Ldef/auj;->YC()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/aud;->TAG:Ljava/lang/String;

    .line 114
    :cond_1
    sget-boolean p1, Ldef/aub;->bOU:Z

    if-eqz p1, :cond_2

    .line 115
    iget-object p1, p0, Ldef/aud;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load model. "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/aud;->bPt:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {v2}, Ldef/auj;->YD()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p1, 0x2

    .line 117
    new-array p2, p1, [Ljava/lang/String;

    iget-object v2, p0, Ldef/aud;->bPt:Ljava/lang/String;

    aput-object v2, p2, v1

    iget-object v2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {v2}, Ldef/auj;->YD()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, v0

    invoke-static {p2}, Ldef/auh;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 118
    invoke-static {p2}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 119
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object p2

    const-string v2, "model"

    invoke-virtual {p2, v2}, Ldef/auc;->eQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 121
    :cond_3
    invoke-virtual {p0, p2}, Ldef/aud;->eM(Ljava/lang/String;)V

    .line 122
    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2}, Ldef/auj;->YF()[Ljava/lang/String;

    move-result-object p2

    .line 123
    array-length v2, p2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 124
    :goto_0
    array-length v4, p2

    if-ge v3, v4, :cond_4

    .line 125
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ldef/aud;->bPt:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, p2, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    const/4 p2, 0x0

    .line 127
    :goto_1
    array-length v3, v2

    if-ge p2, v3, :cond_5

    .line 128
    aget-object v3, v2, p2

    invoke-virtual {p0, p2, v3}, Ldef/aud;->s(ILjava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 132
    :cond_5
    new-array p2, p1, [Ljava/lang/String;

    iget-object v2, p0, Ldef/aud;->bPt:Ljava/lang/String;

    aput-object v2, p2, v1

    iget-object v2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {v2}, Ldef/auj;->YH()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, v0

    invoke-static {p2}, Ldef/auh;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 133
    invoke-static {p2}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 134
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object p2

    const-string v2, "physics"

    invoke-virtual {p2, v2}, Ldef/auc;->eQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 136
    :cond_6
    invoke-static {p2}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 137
    invoke-virtual {p0, p2}, Ldef/aud;->eO(Ljava/lang/String;)V

    .line 140
    :cond_7
    new-array p2, p1, [Ljava/lang/String;

    iget-object v2, p0, Ldef/aud;->bPt:Ljava/lang/String;

    aput-object v2, p2, v1

    iget-object v2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {v2}, Ldef/auj;->YG()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, v0

    invoke-static {p2}, Ldef/auh;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 141
    invoke-static {p2}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 142
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object p2

    const-string v2, "hit_areas"

    invoke-virtual {p2, v2}, Ldef/auc;->eQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 144
    :cond_8
    invoke-static {p2}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 145
    invoke-virtual {p0, p2}, Ldef/aud;->eP(Ljava/lang/String;)V

    .line 149
    :cond_9
    new-array p1, p1, [Ljava/lang/String;

    iget-object p2, p0, Ldef/aud;->bPt:Ljava/lang/String;

    aput-object p2, p1, v1

    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2}, Ldef/auj;->YI()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v0

    invoke-static {p1}, Ldef/auh;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-static {p1}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_a

    .line 151
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object p1

    const-string p2, "pose"

    invoke-virtual {p1, p2}, Ldef/auc;->eQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 153
    :cond_a
    invoke-static {p1}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 154
    invoke-virtual {p0, p1}, Ldef/aud;->eN(Ljava/lang/String;)V

    .line 158
    :cond_b
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 159
    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2, p1}, Ldef/auj;->t(Ljava/util/Map;)Z

    move-result p2

    if-eqz p2, :cond_15

    const-string p2, "width"

    .line 160
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_c

    .line 161
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "width"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->aQ(F)V

    :cond_c
    const-string p2, "height"

    .line 162
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_d

    .line 163
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "height"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->aP(F)V

    :cond_d
    const-string p2, "x"

    .line 164
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_e

    .line 165
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "x"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->setX(F)V

    :cond_e
    const-string p2, "y"

    .line 166
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_f

    .line 167
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "y"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->setY(F)V

    :cond_f
    const-string p2, "center_x"

    .line 168
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_10

    .line 169
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "center_x"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->aN(F)V

    :cond_10
    const-string p2, "center_y"

    .line 170
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_11

    .line 171
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "center_y"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->aO(F)V

    :cond_11
    const-string p2, "top"

    .line 172
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_12

    .line 173
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "top"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->aJ(F)V

    :cond_12
    const-string p2, "bottom"

    .line 174
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_13

    .line 175
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "bottom"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->aK(F)V

    :cond_13
    const-string p2, "left"

    .line 176
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_14

    .line 177
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "left"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/mimikko/live2d/framework/g;->aL(F)V

    :cond_14
    const-string p2, "right"

    .line 178
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_15

    .line 179
    iget-object p2, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    const-string v2, "right"

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p2, p1}, Lcom/mimikko/live2d/framework/g;->aM(F)V

    :cond_15
    const/4 p1, 0x0

    .line 183
    :goto_2
    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2}, Ldef/auj;->YQ()I

    move-result p2

    if-ge p1, p2, :cond_16

    .line 184
    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2, p1}, Ldef/auj;->jF(I)Ljava/lang/String;

    move-result-object p2

    .line 185
    iget-object v2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {v2, p1}, Ldef/auj;->jE(I)F

    move-result v2

    .line 186
    iget-object v3, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v3, p2, v2}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_16
    const/4 p1, 0x0

    .line 189
    :goto_3
    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2}, Ldef/auj;->YR()I

    move-result p2

    if-ge p1, p2, :cond_17

    .line 190
    iget-object p2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {p2, p1}, Ldef/auj;->jH(I)Ljava/lang/String;

    move-result-object p2

    .line 191
    iget-object v2, p0, Ldef/aud;->bPs:Ldef/auj;

    invoke-interface {v2, p1}, Ldef/auj;->jG(I)F

    move-result v2

    .line 192
    iget-object v3, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v3, p2, v2}, Ljp/live2d/ALive2DModel;->g(Ljava/lang/String;F)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 196
    :cond_17
    new-instance p1, Lcom/mimikko/live2d/framework/L2DEyeBlink;

    invoke-direct {p1}, Lcom/mimikko/live2d/framework/L2DEyeBlink;-><init>()V

    iput-object p1, p0, Ldef/aud;->bMJ:Lcom/mimikko/live2d/framework/L2DEyeBlink;

    .line 198
    iput-boolean v1, p0, Ldef/aud;->bMO:Z

    .line 199
    iput-boolean v0, p0, Ldef/aud;->initialized:Z

    return-void

    :catch_0
    move-exception p1

    .line 105
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 107
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1
.end method

.method public b(Ljava/lang/String;FF)Z
    .locals 0

    .line 375
    invoke-virtual {p0, p1, p2, p3}, Ldef/aud;->a(Ljava/lang/String;FF)Z

    move-result p1

    return p1
.end method

.method public c(Ljava/lang/String;II)V
    .locals 1

    const/4 v0, 0x0

    .line 385
    invoke-virtual {p0, v0, p1}, Ldef/aud;->R(Ljava/lang/String;Ljava/lang/String;)Ljp/live2d/motion/a;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 387
    invoke-virtual {p1, p2}, Ljp/live2d/motion/a;->rh(I)V

    .line 388
    invoke-virtual {p1, p3}, Ljp/live2d/motion/a;->ri(I)V

    .line 389
    iget-object p2, p0, Ldef/aud;->bMH:Lcom/mimikko/live2d/framework/h;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Lcom/mimikko/live2d/framework/h;->a(Ljp/live2d/motion/a;Z)I

    :cond_0
    return-void
.end method

.method public c(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 2

    .line 329
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    check-cast v0, Ldef/btw;

    invoke-virtual {v0, p1}, Ldef/btw;->d(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 332
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glPushMatrix()V

    .line 334
    iget-object v0, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Ldef/aud;->bMF:Lcom/mimikko/live2d/framework/g;

    invoke-virtual {v0}, Lcom/mimikko/live2d/framework/g;->getArray()[F

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glMultMatrixf([FI)V

    .line 337
    :cond_0
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->aLi()V

    .line 340
    invoke-interface {p1}, Ljavax/microedition/khronos/opengles/GL10;->glPopMatrix()V

    .line 342
    sget-boolean v0, Ldef/aub;->bOW:Z

    if-eqz v0, :cond_1

    .line 344
    invoke-direct {p0, p1}, Ldef/aud;->b(Ljavax/microedition/khronos/opengles/GL10;)V

    :cond_1
    return-void
.end method

.method public eS(Ljava/lang/String;)V
    .locals 4

    .line 394
    iget-object v0, p0, Ldef/aud;->bMI:Lcom/mimikko/live2d/framework/h;

    invoke-virtual {v0}, Lcom/mimikko/live2d/framework/h;->aLZ()V

    if-eqz p1, :cond_3

    const-string v0, "complete"

    .line 395
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 398
    :cond_0
    invoke-static {p1}, Ldef/aum;->eR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 399
    invoke-static {p1}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result v0

    .line 400
    iget-object v1, p0, Ldef/aud;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startLipSyncMotion: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", isFileExist="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 403
    invoke-virtual {p0, v0, p1}, Ldef/aud;->R(Ljava/lang/String;Ljava/lang/String;)Ljp/live2d/motion/a;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 407
    invoke-virtual {p1, v0}, Ljp/live2d/motion/a;->rh(I)V

    .line 408
    invoke-virtual {p1, v0}, Ljp/live2d/motion/a;->ri(I)V

    .line 409
    iget-object v1, p0, Ldef/aud;->bMI:Lcom/mimikko/live2d/framework/h;

    invoke-virtual {v1, p1, v0}, Lcom/mimikko/live2d/framework/h;->a(Ljp/live2d/motion/a;Z)I

    :cond_2
    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public release()V
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    if-nez v0, :cond_0

    return-void

    .line 76
    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->aLh()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 78
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public update()V
    .locals 11

    .line 203
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    if-nez v0, :cond_1

    .line 204
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 205
    iget-object v0, p0, Ldef/aud;->TAG:Ljava/lang/String;

    const-string v1, "Failed to update."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    .line 209
    :cond_1
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    iget-wide v2, p0, Ldef/aud;->bMX:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 210
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double v0, v0, v2

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v0, v0, v2

    .line 214
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v2}, Ljp/live2d/ALive2DModel;->aLe()V

    .line 215
    iget-object v2, p0, Ldef/aud;->bMH:Lcom/mimikko/live2d/framework/h;

    iget-object v3, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v2, v3}, Lcom/mimikko/live2d/framework/h;->b(Ljp/live2d/ALive2DModel;)Z

    .line 216
    iget-object v2, p0, Ldef/aud;->bMI:Lcom/mimikko/live2d/framework/h;

    iget-object v3, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v2, v3}, Lcom/mimikko/live2d/framework/h;->b(Ljp/live2d/ALive2DModel;)Z

    .line 217
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v2}, Ljp/live2d/ALive2DModel;->aLf()V

    .line 221
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_ANGLE_X"

    iget v4, p0, Ldef/aud;->bMV:F

    const/high16 v5, 0x41f00000    # 30.0f

    mul-float v4, v4, v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v4, v6}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 222
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_ANGLE_Y"

    iget v4, p0, Ldef/aud;->bMW:F

    mul-float v4, v4, v5

    invoke-virtual {v2, v3, v4, v6}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 223
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_ANGLE_Z"

    iget v4, p0, Ldef/aud;->bMV:F

    iget v5, p0, Ldef/aud;->bMW:F

    mul-float v4, v4, v5

    const/high16 v5, -0x3e100000    # -30.0f

    mul-float v4, v4, v5

    invoke-virtual {v2, v3, v4, v6}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 226
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_BODY_ANGLE_X"

    iget v4, p0, Ldef/aud;->bMV:F

    const/high16 v5, 0x41200000    # 10.0f

    mul-float v4, v4, v5

    invoke-virtual {v2, v3, v4, v6}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 229
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_EYE_BALL_X"

    iget v4, p0, Ldef/aud;->bMV:F

    invoke-virtual {v2, v3, v4, v6}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 230
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_EYE_BALL_Y"

    iget v4, p0, Ldef/aud;->bMW:F

    invoke-virtual {v2, v3, v4, v6}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 233
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_ANGLE_X"

    const-wide/high16 v4, 0x402e000000000000L    # 15.0

    const-wide v7, 0x401a2353f7ced917L    # 6.5345

    div-double v7, v0, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    mul-double v7, v7, v4

    double-to-float v4, v7

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-virtual {v2, v3, v4, v5}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 234
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_ANGLE_Y"

    const-wide/high16 v7, 0x4020000000000000L    # 8.0

    const-wide v9, 0x400c46a7ef9db22dL    # 3.5345

    div-double v9, v0, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double v9, v9, v7

    double-to-float v4, v9

    invoke-virtual {v2, v3, v4, v5}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 235
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_ANGLE_Z"

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    const-wide v9, 0x40162353f7ced917L    # 5.5345

    div-double v9, v0, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double v9, v9, v7

    double-to-float v4, v9

    invoke-virtual {v2, v3, v4, v5}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 236
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_BODY_ANGLE_X"

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    const-wide v9, 0x402f11a9fbe76c8bL    # 15.5345

    div-double v9, v0, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double v9, v9, v7

    double-to-float v4, v9

    invoke-virtual {v2, v3, v4, v5}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 237
    iget-object v2, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v3, "PARAM_BREATH"

    const-wide v7, 0x4009e04189374bc7L    # 3.2345

    div-double/2addr v0, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    mul-double v0, v0, v7

    add-double/2addr v0, v7

    double-to-float v0, v0

    invoke-virtual {v2, v3, v0, v6}, Ljp/live2d/ALive2DModel;->c(Ljava/lang/String;FF)V

    .line 240
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v1, "PARAM_ANGLE_Z"

    const/high16 v2, 0x42b40000    # 90.0f

    iget v3, p0, Ldef/aud;->bMS:F

    mul-float v3, v3, v2

    invoke-virtual {v0, v1, v3, v5}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    .line 243
    iget-object v0, p0, Ldef/aud;->bMK:Lcom/mimikko/live2d/framework/j;

    if-eqz v0, :cond_2

    .line 244
    iget-object v0, p0, Ldef/aud;->bMK:Lcom/mimikko/live2d/framework/j;

    iget-object v1, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/j;->a(Ljp/live2d/ALive2DModel;)V

    .line 248
    :cond_2
    iget-boolean v0, p0, Ldef/aud;->bMQ:Z

    if-eqz v0, :cond_3

    .line 249
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    const-string v1, "PARAM_MOUTH_OPEN_Y"

    iget v2, p0, Ldef/aud;->bMR:F

    const v3, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v1, v2, v3}, Ljp/live2d/ALive2DModel;->c(Ljava/lang/String;FF)V

    .line 253
    :cond_3
    iget-object v0, p0, Ldef/aud;->bMM:Lcom/mimikko/live2d/framework/k;

    if-eqz v0, :cond_4

    .line 254
    iget-object v0, p0, Ldef/aud;->bMM:Lcom/mimikko/live2d/framework/k;

    iget-object v1, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/framework/k;->a(Ljp/live2d/ALive2DModel;)V

    .line 256
    :cond_4
    iget-object v0, p0, Ldef/aud;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->update()V

    return-void
.end method

.method public y(FF)Lcom/mimikko/live2d/framework/a;
    .locals 4

    .line 349
    iget-object v0, p0, Ldef/aud;->bML:Lcom/mimikko/live2d/framework/e;

    if-eqz v0, :cond_1

    .line 350
    iget-object v0, p0, Ldef/aud;->bML:Lcom/mimikko/live2d/framework/e;

    invoke-virtual {v0}, Lcom/mimikko/live2d/framework/e;->getCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 353
    iget-object v2, p0, Ldef/aud;->bML:Lcom/mimikko/live2d/framework/e;

    invoke-virtual {v2, v1}, Lcom/mimikko/live2d/framework/e;->js(I)Lcom/mimikko/live2d/framework/a;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 354
    invoke-virtual {v2}, Lcom/mimikko/live2d/framework/a;->XX()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, p1, p2}, Ldef/aud;->b(Ljava/lang/String;FF)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
