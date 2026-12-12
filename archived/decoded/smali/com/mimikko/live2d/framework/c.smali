.class public Lcom/mimikko/live2d/framework/c;
.super Ljava/lang/Object;
.source "L2DBaseModel.java"


# instance fields
.field protected bME:Ljp/live2d/ALive2DModel;

.field protected bMF:Lcom/mimikko/live2d/framework/g;

.field protected bMG:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljp/live2d/motion/a;",
            ">;"
        }
    .end annotation
.end field

.field protected bMH:Lcom/mimikko/live2d/framework/h;

.field protected bMI:Lcom/mimikko/live2d/framework/h;

.field protected bMJ:Lcom/mimikko/live2d/framework/L2DEyeBlink;

.field protected bMK:Lcom/mimikko/live2d/framework/j;

.field protected bML:Lcom/mimikko/live2d/framework/e;

.field protected bMM:Lcom/mimikko/live2d/framework/k;

.field protected bMN:Z

.field protected bMO:Z

.field protected bMP:F

.field protected bMQ:Z

.field protected bMR:F

.field protected bMS:F

.field protected bMT:F

.field protected bMU:F

.field protected bMV:F

.field protected bMW:F

.field protected bMX:J

.field protected initialized:Z

.field protected motions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljp/live2d/motion/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    .line 23
    iput-object v0, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    .line 38
    iput-boolean v0, p0, Lcom/mimikko/live2d/framework/c;->initialized:Z

    .line 39
    iput-boolean v0, p0, Lcom/mimikko/live2d/framework/c;->bMO:Z

    const/4 v1, 0x0

    .line 41
    iput v1, p0, Lcom/mimikko/live2d/framework/c;->bMP:F

    .line 42
    iput-boolean v0, p0, Lcom/mimikko/live2d/framework/c;->bMQ:Z

    .line 46
    iput v1, p0, Lcom/mimikko/live2d/framework/c;->bMS:F

    .line 47
    iput v1, p0, Lcom/mimikko/live2d/framework/c;->bMT:F

    .line 48
    iput v1, p0, Lcom/mimikko/live2d/framework/c;->bMU:F

    .line 51
    iput v1, p0, Lcom/mimikko/live2d/framework/c;->bMV:F

    .line 52
    iput v1, p0, Lcom/mimikko/live2d/framework/c;->bMW:F

    .line 59
    new-instance v0, Lcom/mimikko/live2d/framework/h;

    invoke-direct {v0}, Lcom/mimikko/live2d/framework/h;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/c;->bMH:Lcom/mimikko/live2d/framework/h;

    .line 61
    new-instance v0, Lcom/mimikko/live2d/framework/h;

    invoke-direct {v0}, Lcom/mimikko/live2d/framework/h;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/c;->bMI:Lcom/mimikko/live2d/framework/h;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/c;->motions:Ljava/util/Map;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/c;->bMG:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public R(Ljava/lang/String;Ljava/lang/String;)Ljp/live2d/motion/a;
    .locals 3

    .line 179
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v0

    .line 180
    iget-boolean v1, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load Motion : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x0

    .line 186
    invoke-interface {v0, p2}, Lcom/mimikko/live2d/framework/b;->eJ(Ljava/lang/String;)[B

    move-result-object p2

    if-eqz p2, :cond_1

    .line 188
    invoke-static {p2}, Ljp/live2d/motion/b;->ah([B)Ljp/live2d/motion/b;

    move-result-object v1

    :cond_1
    if-eqz p1, :cond_2

    .line 192
    iget-object p2, p0, Lcom/mimikko/live2d/framework/c;->motions:Ljava/util/Map;

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v1
.end method

.method public S(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 199
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v0

    .line 200
    iget-boolean v1, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load Expression : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    .line 203
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/live2d/framework/c;->bMG:Ljava/util/Map;

    invoke-interface {v0, p2}, Lcom/mimikko/live2d/framework/b;->eJ(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p2}, Lcom/mimikko/live2d/framework/d;->X([B)Lcom/mimikko/live2d/framework/d;

    move-result-object p2

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 205
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public XY()Lcom/mimikko/live2d/framework/g;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    return-object v0
.end method

.method public XZ()Z
    .locals 1

    .line 96
    iget-boolean v0, p0, Lcom/mimikko/live2d/framework/c;->bMO:Z

    return v0
.end method

.method public Ya()Ljp/live2d/ALive2DModel;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    return-object v0
.end method

.method public Yb()Ljp/live2d/motion/d;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bMH:Lcom/mimikko/live2d/framework/h;

    return-object v0
.end method

.method public Yc()Ljp/live2d/motion/d;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bMI:Lcom/mimikko/live2d/framework/h;

    return-object v0
.end method

.method public a(Ljava/lang/String;FF)Z
    .locals 10

    .line 242
    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0, p1}, Ljp/live2d/ALive2DModel;->mK(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return v0

    .line 244
    :cond_0
    iget-object v1, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v1, p1}, Ljp/live2d/ALive2DModel;->qT(I)[F

    move-result-object p1

    .line 246
    iget-object v1, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v1}, Ljp/live2d/ALive2DModel;->getCanvasWidth()F

    move-result v1

    .line 248
    iget-object v2, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v2}, Ljp/live2d/ALive2DModel;->getCanvasHeight()F

    move-result v2

    const/4 v3, 0x0

    move v5, v2

    const/4 v4, 0x0

    const/4 v6, 0x0

    move v2, v1

    const/4 v1, 0x0

    .line 251
    :goto_0
    array-length v7, p1

    if-ge v1, v7, :cond_5

    .line 252
    aget v7, p1, v1

    add-int/lit8 v8, v1, 0x1

    .line 253
    aget v8, p1, v8

    cmpg-float v9, v7, v2

    if-gez v9, :cond_1

    move v2, v7

    :cond_1
    cmpl-float v9, v7, v4

    if-lez v9, :cond_2

    move v4, v7

    :cond_2
    cmpg-float v7, v8, v5

    if-gez v7, :cond_3

    move v5, v8

    :cond_3
    cmpl-float v7, v8, v6

    if-lez v7, :cond_4

    move v6, v8

    :cond_4
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 260
    :cond_5
    iget-object p1, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    invoke-virtual {p1, p2}, Lcom/mimikko/live2d/framework/g;->aF(F)F

    move-result p1

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    .line 261
    :goto_1
    iget-object p2, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    invoke-virtual {p2, p3}, Lcom/mimikko/live2d/framework/g;->aG(F)F

    move-result v3

    :cond_7
    cmpg-float p2, v2, p1

    if-gtz p2, :cond_8

    cmpg-float p1, p1, v4

    if-gtz p1, :cond_8

    cmpg-float p1, v5, v3

    if-gtz p1, :cond_8

    cmpg-float p1, v3, v6

    if-gtz p1, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public aC(F)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/mimikko/live2d/framework/c;->bMR:F

    return-void
.end method

.method public cF(Z)V
    .locals 0

    .line 91
    iput-boolean p1, p0, Lcom/mimikko/live2d/framework/c;->initialized:Z

    return-void
.end method

.method public cG(Z)V
    .locals 0

    .line 101
    iput-boolean p1, p0, Lcom/mimikko/live2d/framework/c;->bMO:Z

    return-void
.end method

.method public cH(Z)V
    .locals 0

    .line 111
    iput-boolean p1, p0, Lcom/mimikko/live2d/framework/c;->bMQ:Z

    return-void
.end method

.method public eM(Ljava/lang/String;)V
    .locals 3

    .line 148
    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    if-eqz v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->aLh()V

    .line 151
    :cond_0
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v0

    .line 154
    iget-boolean v1, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load model : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    .line 156
    :cond_1
    invoke-interface {v0, p1}, Lcom/mimikko/live2d/framework/b;->eL(Ljava/lang/String;)Ljp/live2d/ALive2DModel;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    .line 157
    iget-object p1, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {p1}, Ljp/live2d/ALive2DModel;->aLf()V

    .line 159
    invoke-static {}, Ljp/live2d/Live2D;->getError()I

    move-result p1

    sget v1, Ljp/live2d/Live2D;->dLG:I

    if-eq p1, v1, :cond_2

    const-string p1, "Error : Failed to loadModelData()."

    .line 161
    invoke-interface {v0, p1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    return-void

    .line 165
    :cond_2
    new-instance p1, Lcom/mimikko/live2d/framework/g;

    iget-object v0, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->getCanvasWidth()F

    move-result v0

    iget-object v1, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-virtual {v1}, Ljp/live2d/ALive2DModel;->getCanvasHeight()F

    move-result v1

    invoke-direct {p1, v0, v1}, Lcom/mimikko/live2d/framework/g;-><init>(FF)V

    iput-object p1, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    .line 166
    iget-object p1, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p1, v0}, Lcom/mimikko/live2d/framework/g;->aQ(F)V

    .line 167
    iget-object p1, p0, Lcom/mimikko/live2d/framework/c;->bMF:Lcom/mimikko/live2d/framework/g;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lcom/mimikko/live2d/framework/g;->w(FF)V

    return-void
.end method

.method public eN(Ljava/lang/String;)V
    .locals 3

    .line 210
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v0

    .line 211
    iget-boolean v1, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load Pose : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    .line 213
    :cond_0
    :try_start_0
    invoke-interface {v0, p1}, Lcom/mimikko/live2d/framework/b;->eJ(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/live2d/framework/k;->aa([B)Lcom/mimikko/live2d/framework/k;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/live2d/framework/c;->bMM:Lcom/mimikko/live2d/framework/k;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "L2DBaseModel"

    const-string v1, "loadPose: "

    .line 215
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public eO(Ljava/lang/String;)V
    .locals 3

    .line 220
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v0

    .line 221
    iget-boolean v1, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load Physics : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    .line 223
    :cond_0
    :try_start_0
    invoke-interface {v0, p1}, Lcom/mimikko/live2d/framework/b;->eJ(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/live2d/framework/j;->Z([B)Lcom/mimikko/live2d/framework/j;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/live2d/framework/c;->bMK:Lcom/mimikko/live2d/framework/j;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "L2DBaseModel"

    const-string v1, "loadPhysics: "

    .line 225
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public eP(Ljava/lang/String;)V
    .locals 3

    .line 230
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v0

    .line 231
    iget-boolean v1, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load HitAreas : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    .line 233
    :cond_0
    :try_start_0
    invoke-interface {v0, p1}, Lcom/mimikko/live2d/framework/b;->eJ(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/live2d/framework/e;->Y([B)Lcom/mimikko/live2d/framework/e;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/live2d/framework/c;->bML:Lcom/mimikko/live2d/framework/e;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "L2DBaseModel"

    const-string v1, "loadHitAreas: "

    .line 235
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public i(FFF)V
    .locals 0

    .line 121
    iput p1, p0, Lcom/mimikko/live2d/framework/c;->bMS:F

    .line 122
    iput p2, p0, Lcom/mimikko/live2d/framework/c;->bMT:F

    .line 123
    iput p3, p0, Lcom/mimikko/live2d/framework/c;->bMU:F

    return-void
.end method

.method public isInitialized()Z
    .locals 1

    .line 86
    iget-boolean v0, p0, Lcom/mimikko/live2d/framework/c;->initialized:Z

    return v0
.end method

.method public s(FF)V
    .locals 0

    .line 128
    iput p1, p0, Lcom/mimikko/live2d/framework/c;->bMV:F

    .line 129
    iput p2, p0, Lcom/mimikko/live2d/framework/c;->bMW:F

    return-void
.end method

.method public s(ILjava/lang/String;)V
    .locals 3

    .line 172
    invoke-static {}, Lcom/mimikko/live2d/framework/o;->Ys()Lcom/mimikko/live2d/framework/b;

    move-result-object v0

    .line 173
    iget-boolean v1, p0, Lcom/mimikko/live2d/framework/c;->bMN:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Load Texture : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/live2d/framework/b;->log(Ljava/lang/String;)V

    .line 175
    :cond_0
    iget-object v1, p0, Lcom/mimikko/live2d/framework/c;->bME:Ljp/live2d/ALive2DModel;

    invoke-interface {v0, v1, p1, p2}, Lcom/mimikko/live2d/framework/b;->a(Ljp/live2d/ALive2DModel;ILjava/lang/String;)V

    return-void
.end method
