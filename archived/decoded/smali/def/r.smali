.class public Ldef/r;
.super Ljava/lang/Object;
.source "GradientFillContent.java"

# interfaces
.implements Ldef/af$a;
.implements Ldef/o;
.implements Ldef/u;


# static fields
.field private static final gO:I = 0x20


# instance fields
.field private final es:Lcom/airbnb/lottie/h;

.field private gC:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Landroid/graphics/ColorFilter;",
            "Landroid/graphics/ColorFilter;",
            ">;"
        }
    .end annotation
.end field

.field private final gD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/x;",
            ">;"
        }
    .end annotation
.end field

.field private final gN:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Lcom/airbnb/lottie/model/content/c;",
            "Lcom/airbnb/lottie/model/content/c;",
            ">;"
        }
    .end annotation
.end field

.field private final gP:Landroid/support/v4/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/LongSparseArray<",
            "Landroid/graphics/LinearGradient;",
            ">;"
        }
    .end annotation
.end field

.field private final gQ:Landroid/support/v4/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/LongSparseArray<",
            "Landroid/graphics/RadialGradient;",
            ">;"
        }
    .end annotation
.end field

.field private final gR:Landroid/graphics/Matrix;

.field private final gS:Landroid/graphics/RectF;

.field private final gT:Lcom/airbnb/lottie/model/content/GradientType;

.field private final gU:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final gV:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final gW:I

.field private final gv:Lcom/airbnb/lottie/model/layer/a;

.field private final gz:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Lcom/airbnb/lottie/model/content/d;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Landroid/support/v4/util/LongSparseArray;

    invoke-direct {v0}, Landroid/support/v4/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Ldef/r;->gP:Landroid/support/v4/util/LongSparseArray;

    .line 44
    new-instance v0, Landroid/support/v4/util/LongSparseArray;

    invoke-direct {v0}, Landroid/support/v4/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Ldef/r;->gQ:Landroid/support/v4/util/LongSparseArray;

    .line 45
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldef/r;->gR:Landroid/graphics/Matrix;

    .line 46
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldef/r;->path:Landroid/graphics/Path;

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/r;->paint:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldef/r;->gS:Landroid/graphics/RectF;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/r;->gD:Ljava/util/List;

    .line 60
    iput-object p2, p0, Ldef/r;->gv:Lcom/airbnb/lottie/model/layer/a;

    .line 61
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/d;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/r;->name:Ljava/lang/String;

    .line 62
    iput-object p1, p0, Ldef/r;->es:Lcom/airbnb/lottie/h;

    .line 63
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/d;->cO()Lcom/airbnb/lottie/model/content/GradientType;

    move-result-object v0

    iput-object v0, p0, Ldef/r;->gT:Lcom/airbnb/lottie/model/content/GradientType;

    .line 64
    iget-object v0, p0, Ldef/r;->path:Landroid/graphics/Path;

    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/d;->getFillType()Landroid/graphics/Path$FillType;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 65
    invoke-virtual {p1}, Lcom/airbnb/lottie/h;->getComposition()Lcom/airbnb/lottie/f;

    move-result-object p1

    invoke-virtual {p1}, Lcom/airbnb/lottie/f;->bn()F

    move-result p1

    const/high16 v0, 0x42000000    # 32.0f

    div-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Ldef/r;->gW:I

    .line 67
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/d;->cP()Ldef/bk;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bk;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/r;->gN:Ldef/af;

    .line 68
    iget-object p1, p0, Ldef/r;->gN:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 69
    iget-object p1, p0, Ldef/r;->gN:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 71
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/d;->cH()Ldef/bl;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bl;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/r;->gz:Ldef/af;

    .line 72
    iget-object p1, p0, Ldef/r;->gz:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 73
    iget-object p1, p0, Ldef/r;->gz:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 75
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/d;->cQ()Ldef/bn;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bn;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/r;->gU:Ldef/af;

    .line 76
    iget-object p1, p0, Ldef/r;->gU:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 77
    iget-object p1, p0, Ldef/r;->gU:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 79
    invoke-virtual {p3}, Lcom/airbnb/lottie/model/content/d;->cR()Ldef/bn;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bn;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/r;->gV:Ldef/af;

    .line 80
    iget-object p1, p0, Ldef/r;->gV:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 81
    iget-object p1, p0, Ldef/r;->gV:Ldef/af;

    invoke-virtual {p2, p1}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    return-void
.end method

.method private bS()Landroid/graphics/LinearGradient;
    .locals 13

    .line 148
    invoke-direct {p0}, Ldef/r;->bU()I

    move-result v0

    .line 149
    iget-object v1, p0, Ldef/r;->gP:Landroid/support/v4/util/LongSparseArray;

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/support/v4/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/LinearGradient;

    if-eqz v0, :cond_0

    return-object v0

    .line 153
    :cond_0
    iget-object v0, p0, Ldef/r;->gU:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    .line 154
    iget-object v1, p0, Ldef/r;->gV:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    .line 155
    iget-object v4, p0, Ldef/r;->gN:Ldef/af;

    invoke-virtual {v4}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/airbnb/lottie/model/content/c;

    .line 156
    invoke-virtual {v4}, Lcom/airbnb/lottie/model/content/c;->getColors()[I

    move-result-object v10

    .line 157
    invoke-virtual {v4}, Lcom/airbnb/lottie/model/content/c;->cN()[F

    move-result-object v11

    .line 158
    new-instance v4, Landroid/graphics/LinearGradient;

    iget v6, v0, Landroid/graphics/PointF;->x:F

    iget v7, v0, Landroid/graphics/PointF;->y:F

    iget v8, v1, Landroid/graphics/PointF;->x:F

    iget v9, v1, Landroid/graphics/PointF;->y:F

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v5, v4

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 160
    iget-object v0, p0, Ldef/r;->gP:Landroid/support/v4/util/LongSparseArray;

    invoke-virtual {v0, v2, v3, v4}, Landroid/support/v4/util/LongSparseArray;->put(JLjava/lang/Object;)V

    return-object v4
.end method

.method private bT()Landroid/graphics/RadialGradient;
    .locals 12

    .line 165
    invoke-direct {p0}, Ldef/r;->bU()I

    move-result v0

    .line 166
    iget-object v1, p0, Ldef/r;->gQ:Landroid/support/v4/util/LongSparseArray;

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/support/v4/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RadialGradient;

    if-eqz v0, :cond_0

    return-object v0

    .line 170
    :cond_0
    iget-object v0, p0, Ldef/r;->gU:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    .line 171
    iget-object v1, p0, Ldef/r;->gV:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    .line 172
    iget-object v4, p0, Ldef/r;->gN:Ldef/af;

    invoke-virtual {v4}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/airbnb/lottie/model/content/c;

    .line 173
    invoke-virtual {v4}, Lcom/airbnb/lottie/model/content/c;->getColors()[I

    move-result-object v9

    .line 174
    invoke-virtual {v4}, Lcom/airbnb/lottie/model/content/c;->cN()[F

    move-result-object v10

    .line 175
    iget v6, v0, Landroid/graphics/PointF;->x:F

    .line 176
    iget v7, v0, Landroid/graphics/PointF;->y:F

    .line 177
    iget v0, v1, Landroid/graphics/PointF;->x:F

    .line 178
    iget v1, v1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, v6

    float-to-double v4, v0

    sub-float/2addr v1, v7

    float-to-double v0, v1

    .line 179
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v8, v0

    .line 180
    new-instance v0, Landroid/graphics/RadialGradient;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v5, v0

    invoke-direct/range {v5 .. v11}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 181
    iget-object v1, p0, Ldef/r;->gQ:Landroid/support/v4/util/LongSparseArray;

    invoke-virtual {v1, v2, v3, v0}, Landroid/support/v4/util/LongSparseArray;->put(JLjava/lang/Object;)V

    return-object v0
.end method

.method private bU()I
    .locals 4

    .line 186
    iget-object v0, p0, Ldef/r;->gU:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getProgress()F

    move-result v0

    iget v1, p0, Ldef/r;->gW:I

    int-to-float v1, v1

    mul-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 187
    iget-object v1, p0, Ldef/r;->gV:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getProgress()F

    move-result v1

    iget v2, p0, Ldef/r;->gW:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 188
    iget-object v2, p0, Ldef/r;->gN:Ldef/af;

    invoke-virtual {v2}, Ldef/af;->getProgress()F

    move-result v2

    iget v3, p0, Ldef/r;->gW:I

    int-to-float v3, v3

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    if-eqz v0, :cond_0

    const/16 v3, 0x20f

    mul-int v3, v3, v0

    goto :goto_0

    :cond_0
    const/16 v3, 0x11

    :goto_0
    if-eqz v1, :cond_1

    mul-int/lit8 v3, v3, 0x1f

    mul-int v3, v3, v1

    :cond_1
    if-eqz v2, :cond_2

    mul-int/lit8 v3, v3, 0x1f

    mul-int v3, v3, v2

    :cond_2
    return v3
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 4

    const-string v0, "GradientFillContent#draw"

    .line 98
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Ldef/r;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 100
    :goto_0
    iget-object v2, p0, Ldef/r;->gD:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 101
    iget-object v2, p0, Ldef/r;->path:Landroid/graphics/Path;

    iget-object v3, p0, Ldef/r;->gD:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/x;

    invoke-interface {v3}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v3

    invoke-virtual {v2, v3, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 104
    :cond_0
    iget-object v1, p0, Ldef/r;->path:Landroid/graphics/Path;

    iget-object v2, p0, Ldef/r;->gS:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 107
    iget-object v1, p0, Ldef/r;->gT:Lcom/airbnb/lottie/model/content/GradientType;

    sget-object v2, Lcom/airbnb/lottie/model/content/GradientType;->Linear:Lcom/airbnb/lottie/model/content/GradientType;

    if-ne v1, v2, :cond_1

    .line 108
    invoke-direct {p0}, Ldef/r;->bS()Landroid/graphics/LinearGradient;

    move-result-object v1

    goto :goto_1

    .line 110
    :cond_1
    invoke-direct {p0}, Ldef/r;->bT()Landroid/graphics/RadialGradient;

    move-result-object v1

    .line 112
    :goto_1
    iget-object v2, p0, Ldef/r;->gR:Landroid/graphics/Matrix;

    invoke-virtual {v2, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 113
    iget-object p2, p0, Ldef/r;->gR:Landroid/graphics/Matrix;

    invoke-virtual {v1, p2}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 114
    iget-object p2, p0, Ldef/r;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 116
    iget-object p2, p0, Ldef/r;->gC:Ldef/af;

    if-eqz p2, :cond_2

    .line 117
    iget-object p2, p0, Ldef/r;->paint:Landroid/graphics/Paint;

    iget-object v1, p0, Ldef/r;->gC:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/ColorFilter;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_2
    int-to-float p2, p3

    const/high16 p3, 0x437f0000    # 255.0f

    div-float/2addr p2, p3

    .line 120
    iget-object v1, p0, Ldef/r;->gz:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    mul-float p2, p2, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p2, v1

    mul-float p2, p2, p3

    float-to-int p2, p2

    .line 121
    iget-object p3, p0, Ldef/r;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-static {p2, v0, v1}, Ldef/dm;->clamp(III)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 123
    iget-object p2, p0, Ldef/r;->path:Landroid/graphics/Path;

    iget-object p3, p0, Ldef/r;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const-string p1, "GradientFillContent#draw"

    .line 124
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void
.end method

.method public a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 4

    .line 128
    iget-object v0, p0, Ldef/r;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 129
    :goto_0
    iget-object v2, p0, Ldef/r;->gD:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 130
    iget-object v2, p0, Ldef/r;->path:Landroid/graphics/Path;

    iget-object v3, p0, Ldef/r;->gD:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/x;

    invoke-interface {v3}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v3

    invoke-virtual {v2, v3, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 133
    :cond_0
    iget-object p2, p0, Ldef/r;->path:Landroid/graphics/Path;

    invoke-virtual {p2, p1, v0}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 135
    iget p2, p1, Landroid/graphics/RectF;->left:F

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p2, v0

    iget v1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v0

    iget v2, p1, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v0

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v0

    invoke-virtual {p1, p2, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public a(Ldef/be;ILjava/util/List;Ldef/be;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/be;",
            "I",
            "Ljava/util/List<",
            "Ldef/be;",
            ">;",
            "Ldef/be;",
            ")V"
        }
    .end annotation

    .line 204
    invoke-static {p1, p2, p3, p4, p0}, Ldef/dm;->a(Ldef/be;ILjava/util/List;Ldef/be;Ldef/u;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ldef/dy;)V
    .locals 1
    .param p2    # Ldef/dy;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/dy<",
            "TT;>;)V"
        }
    .end annotation

    .line 210
    sget-object v0, Lcom/airbnb/lottie/l;->ga:Landroid/graphics/ColorFilter;

    if-ne p1, v0, :cond_1

    if-nez p2, :cond_0

    const/4 p1, 0x0

    .line 212
    iput-object p1, p0, Ldef/r;->gC:Ldef/af;

    goto :goto_0

    .line 214
    :cond_0
    new-instance p1, Ldef/au;

    invoke-direct {p1, p2}, Ldef/au;-><init>(Ldef/dy;)V

    iput-object p1, p0, Ldef/r;->gC:Ldef/af;

    .line 216
    iget-object p1, p0, Ldef/r;->gC:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 217
    iget-object p1, p0, Ldef/r;->gv:Lcom/airbnb/lottie/model/layer/a;

    iget-object p2, p0, Ldef/r;->gC:Ldef/af;

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public b(Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/m;",
            ">;",
            "Ljava/util/List<",
            "Ldef/m;",
            ">;)V"
        }
    .end annotation

    const/4 p1, 0x0

    .line 89
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 90
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/m;

    .line 91
    instance-of v1, v0, Ldef/x;

    if-eqz v1, :cond_0

    .line 92
    iget-object v1, p0, Ldef/r;->gD:Ljava/util/List;

    check-cast v0, Ldef/x;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public bP()V
    .locals 1

    .line 85
    iget-object v0, p0, Ldef/r;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Ldef/r;->name:Ljava/lang/String;

    return-object v0
.end method
