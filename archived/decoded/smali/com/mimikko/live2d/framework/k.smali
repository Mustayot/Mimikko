.class public Lcom/mimikko/live2d/framework/k;
.super Ljava/lang/Object;
.source "L2DPose.java"


# instance fields
.field private bNv:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Lcom/mimikko/live2d/framework/i;",
            ">;"
        }
    .end annotation
.end field

.field private bNw:Ljp/live2d/ALive2DModel;

.field private lastTime:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 23
    iput-wide v0, p0, Lcom/mimikko/live2d/framework/k;->lastTime:J

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lcom/mimikko/live2d/framework/k;->bNw:Ljp/live2d/ALive2DModel;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/framework/k;->bNv:Ljava/util/ArrayList;

    return-void
.end method

.method public static C(Ljava/io/InputStream;)Lcom/mimikko/live2d/framework/k;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 169
    invoke-static {p0}, Ldef/bvj;->I(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 170
    invoke-static {p0}, Lcom/mimikko/live2d/framework/k;->aa([B)Lcom/mimikko/live2d/framework/k;

    move-result-object p0

    return-object p0
.end method

.method public static aa([B)Lcom/mimikko/live2d/framework/k;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 175
    new-instance v0, Lcom/mimikko/live2d/framework/k;

    invoke-direct {v0}, Lcom/mimikko/live2d/framework/k;-><init>()V

    .line 177
    invoke-static {p0}, Ldef/bvh;->aj([B)Ldef/bvh$a;

    move-result-object p0

    const-string v1, "parts_visible"

    .line 180
    invoke-virtual {p0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p0

    const/4 v1, 0x0

    .line 181
    invoke-virtual {p0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    .line 184
    invoke-virtual {p0, v4}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v5

    const-string v6, "group"

    .line 187
    invoke-virtual {v5, v6}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v5

    .line 188
    invoke-virtual {v5, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 189
    new-array v7, v6, [Lcom/mimikko/live2d/framework/i;

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v6, :cond_2

    .line 191
    invoke-virtual {v5, v8}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v9

    .line 192
    new-instance v10, Lcom/mimikko/live2d/framework/i;

    const-string v11, "id"

    invoke-virtual {v9, v11}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v11

    invoke-virtual {v11}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Lcom/mimikko/live2d/framework/i;-><init>(Ljava/lang/String;)V

    .line 193
    aput-object v10, v7, v8

    const-string v11, "link"

    .line 196
    invoke-virtual {v9, v11}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v11

    if-nez v11, :cond_0

    goto :goto_3

    :cond_0
    const-string v11, "link"

    .line 197
    invoke-virtual {v9, v11}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v9

    .line 198
    invoke-virtual {v9, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    .line 199
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iput-object v12, v10, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v11, :cond_1

    .line 202
    new-instance v13, Lcom/mimikko/live2d/framework/i;

    invoke-virtual {v9, v12}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object v14

    invoke-virtual {v14}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Lcom/mimikko/live2d/framework/i;-><init>(Ljava/lang/String;)V

    .line 203
    iget-object v14, v10, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_1
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 206
    :cond_2
    iget-object v5, v0, Lcom/mimikko/live2d/framework/k;->bNv:Ljava/util/ArrayList;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method


# virtual methods
.method public a(Ljp/live2d/ALive2DModel;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/framework/k;->bNw:Ljp/live2d/ALive2DModel;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 38
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/framework/k;->d(Ljp/live2d/ALive2DModel;)V

    .line 41
    :cond_1
    iput-object p1, p0, Lcom/mimikko/live2d/framework/k;->bNw:Ljp/live2d/ALive2DModel;

    .line 43
    invoke-static {}, Ldef/bvl;->aMs()J

    move-result-wide v0

    .line 44
    iget-wide v2, p0, Lcom/mimikko/live2d/framework/k;->lastTime:J

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    cmp-long v7, v2, v4

    if-nez v7, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    iget-wide v2, p0, Lcom/mimikko/live2d/framework/k;->lastTime:J

    sub-long v2, v0, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 45
    :goto_0
    iput-wide v0, p0, Lcom/mimikko/live2d/framework/k;->lastTime:J

    cmpg-float v0, v2, v6

    if-gez v0, :cond_3

    const/4 v2, 0x0

    :cond_3
    const/4 v0, 0x0

    .line 50
    :goto_1
    iget-object v1, p0, Lcom/mimikko/live2d/framework/k;->bNv:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 51
    iget-object v1, p0, Lcom/mimikko/live2d/framework/k;->bNv:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/mimikko/live2d/framework/i;

    invoke-virtual {p0, p1, v1, v2}, Lcom/mimikko/live2d/framework/k;->a(Ljp/live2d/ALive2DModel;[Lcom/mimikko/live2d/framework/i;F)V

    .line 52
    iget-object v1, p0, Lcom/mimikko/live2d/framework/k;->bNv:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/mimikko/live2d/framework/i;

    invoke-virtual {p0, p1, v1}, Lcom/mimikko/live2d/framework/k;->a(Ljp/live2d/ALive2DModel;[Lcom/mimikko/live2d/framework/i;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return-void
.end method

.method public a(Ljp/live2d/ALive2DModel;[Lcom/mimikko/live2d/framework/i;)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 150
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_4

    .line 151
    aget-object v2, p2, v1

    .line 153
    iget-object v3, v2, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    if-nez v3, :cond_0

    goto :goto_3

    .line 154
    :cond_0
    iget v3, v2, Lcom/mimikko/live2d/framework/i;->bNs:I

    if-gez v3, :cond_1

    goto :goto_3

    .line 156
    :cond_1
    iget v3, v2, Lcom/mimikko/live2d/framework/i;->bNs:I

    invoke-virtual {p1, v3}, Ljp/live2d/ALive2DModel;->qR(I)F

    move-result v3

    const/4 v4, 0x0

    .line 158
    :goto_1
    iget-object v5, v2, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 159
    iget-object v5, v2, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/live2d/framework/i;

    .line 161
    iget v6, v5, Lcom/mimikko/live2d/framework/i;->bNs:I

    if-gez v6, :cond_2

    goto :goto_2

    .line 162
    :cond_2
    iget v5, v5, Lcom/mimikko/live2d/framework/i;->bNs:I

    invoke-virtual {p1, v5, v3}, Ljp/live2d/ALive2DModel;->r(IF)V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public a(Ljp/live2d/ALive2DModel;[Lcom/mimikko/live2d/framework/i;F)V
    .locals 10

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    .line 91
    :goto_0
    array-length v5, p2

    const/high16 v6, 0x3f000000    # 0.5f

    if-ge v2, v5, :cond_4

    .line 92
    aget-object v5, p2, v2

    iget v5, v5, Lcom/mimikko/live2d/framework/i;->bNs:I

    .line 93
    aget-object v7, p2, v2

    iget v7, v7, Lcom/mimikko/live2d/framework/i;->bNr:I

    if-gez v5, :cond_0

    goto :goto_1

    .line 97
    :cond_0
    invoke-virtual {p1, v7}, Ljp/live2d/ALive2DModel;->qQ(I)F

    move-result v7

    const/4 v8, 0x0

    cmpl-float v7, v7, v8

    if-eqz v7, :cond_3

    if-ltz v3, :cond_1

    goto :goto_2

    .line 102
    :cond_1
    invoke-virtual {p1, v5}, Ljp/live2d/ALive2DModel;->qR(I)F

    move-result v3

    div-float v4, p3, v6

    add-float/2addr v3, v4

    cmpl-float v4, v3, v1

    if-lez v4, :cond_2

    move v3, v2

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    move v4, v3

    move v3, v2

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    if-gez v3, :cond_5

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    .line 118
    :cond_5
    :goto_3
    array-length p3, p2

    if-ge v0, p3, :cond_b

    .line 119
    aget-object p3, p2, v0

    iget p3, p3, Lcom/mimikko/live2d/framework/i;->bNs:I

    if-gez p3, :cond_6

    goto :goto_5

    :cond_6
    if-ne v3, v0, :cond_7

    .line 124
    invoke-virtual {p1, p3, v4}, Ljp/live2d/ALive2DModel;->r(IF)V

    goto :goto_5

    .line 126
    :cond_7
    invoke-virtual {p1, p3}, Ljp/live2d/ALive2DModel;->qR(I)F

    move-result v2

    cmpg-float v5, v4, v6

    if-gez v5, :cond_8

    const/high16 v5, -0x41000000    # -0.5f

    mul-float v5, v5, v4

    div-float/2addr v5, v6

    add-float/2addr v5, v1

    goto :goto_4

    :cond_8
    sub-float v5, v1, v4

    mul-float v5, v5, v6

    div-float/2addr v5, v6

    :goto_4
    sub-float v7, v1, v5

    sub-float v8, v1, v4

    mul-float v7, v7, v8

    const v9, 0x3e19999a    # 0.15f

    cmpl-float v7, v7, v9

    if-lez v7, :cond_9

    div-float/2addr v9, v8

    sub-float v5, v1, v9

    :cond_9
    cmpl-float v7, v2, v5

    if-lez v7, :cond_a

    move v2, v5

    .line 143
    :cond_a
    invoke-virtual {p1, p3, v2}, Ljp/live2d/ALive2DModel;->r(IF)V

    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_b
    return-void
.end method

.method public d(Ljp/live2d/ALive2DModel;)V
    .locals 10

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 60
    :goto_0
    iget-object v2, p0, Lcom/mimikko/live2d/framework/k;->bNv:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 61
    iget-object v2, p0, Lcom/mimikko/live2d/framework/k;->bNv:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/mimikko/live2d/framework/i;

    const/4 v3, 0x0

    .line 62
    :goto_1
    array-length v4, v2

    if-ge v3, v4, :cond_7

    .line 63
    aget-object v4, v2, v3

    invoke-virtual {v4, p1}, Lcom/mimikko/live2d/framework/i;->c(Ljp/live2d/ALive2DModel;)V

    .line 65
    aget-object v4, v2, v3

    iget v4, v4, Lcom/mimikko/live2d/framework/i;->bNs:I

    .line 66
    aget-object v5, v2, v3

    iget v5, v5, Lcom/mimikko/live2d/framework/i;->bNr:I

    if-gez v4, :cond_1

    goto :goto_5

    .line 69
    :cond_1
    invoke-virtual {p1, v5}, Ljp/live2d/ALive2DModel;->qQ(I)F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-eqz v6, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v6, :cond_3

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_3
    const/4 v9, 0x0

    .line 70
    :goto_3
    invoke-virtual {p1, v4, v9}, Ljp/live2d/ALive2DModel;->r(IF)V

    if-eqz v6, :cond_4

    const/high16 v7, 0x3f800000    # 1.0f

    .line 71
    :cond_4
    invoke-virtual {p1, v5, v7}, Ljp/live2d/ALive2DModel;->o(IF)V

    .line 73
    aget-object v4, v2, v3

    iget-object v4, v4, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    if-nez v4, :cond_5

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    .line 74
    :goto_4
    aget-object v5, v2, v3

    iget-object v5, v5, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_6

    .line 75
    aget-object v5, v2, v3

    iget-object v5, v5, Lcom/mimikko/live2d/framework/i;->bNt:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/live2d/framework/i;

    invoke-virtual {v5, p1}, Lcom/mimikko/live2d/framework/i;->c(Ljp/live2d/ALive2DModel;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_6
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_8
    return-void
.end method
