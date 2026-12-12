.class public abstract Ldef/l;
.super Ljava/lang/Object;
.source "BaseStrokeContent.java"

# interfaces
.implements Ldef/af$a;
.implements Ldef/o;
.implements Ldef/u;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/l$a;
    }
.end annotation


# instance fields
.field private final es:Lcom/airbnb/lottie/h;

.field private final gA:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;>;"
        }
    .end annotation
.end field

.field private final gB:Ldef/af;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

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

.field private final gs:Landroid/graphics/PathMeasure;

.field private final gt:Landroid/graphics/Path;

.field private final gu:Landroid/graphics/RectF;

.field private final gv:Lcom/airbnb/lottie/model/layer/a;

.field private final gw:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/l$a;",
            ">;"
        }
    .end annotation
.end field

.field private final gx:[F

.field private final gy:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final gz:Ldef/af;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/af<",
            "*",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Lcom/airbnb/lottie/h;Lcom/airbnb/lottie/model/layer/a;Landroid/graphics/Paint$Cap;Landroid/graphics/Paint$Join;FLdef/bl;Ldef/bj;Ljava/util/List;Ldef/bj;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/airbnb/lottie/h;",
            "Lcom/airbnb/lottie/model/layer/a;",
            "Landroid/graphics/Paint$Cap;",
            "Landroid/graphics/Paint$Join;",
            "F",
            "Ldef/bl;",
            "Ldef/bj;",
            "Ljava/util/List<",
            "Ldef/bj;",
            ">;",
            "Ldef/bj;",
            ")V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/graphics/PathMeasure;

    invoke-direct {v0}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v0, p0, Ldef/l;->gs:Landroid/graphics/PathMeasure;

    .line 38
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldef/l;->path:Landroid/graphics/Path;

    .line 39
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldef/l;->gt:Landroid/graphics/Path;

    .line 40
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/l;->gw:Ljava/util/List;

    .line 45
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    .line 56
    iput-object p1, p0, Ldef/l;->es:Lcom/airbnb/lottie/h;

    .line 57
    iput-object p2, p0, Ldef/l;->gv:Lcom/airbnb/lottie/model/layer/a;

    .line 59
    iget-object p1, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 60
    iget-object p1, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 61
    iget-object p1, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 62
    iget-object p1, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    .line 64
    invoke-virtual {p6}, Ldef/bl;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/l;->gz:Ldef/af;

    .line 65
    invoke-virtual {p7}, Ldef/bj;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/l;->gy:Ldef/af;

    if-nez p9, :cond_0

    const/4 p1, 0x0

    .line 68
    iput-object p1, p0, Ldef/l;->gB:Ldef/af;

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {p9}, Ldef/bj;->cB()Ldef/af;

    move-result-object p1

    iput-object p1, p0, Ldef/l;->gB:Ldef/af;

    .line 72
    :goto_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p8}, Ljava/util/List;->size()I

    move-result p3

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Ldef/l;->gA:Ljava/util/List;

    .line 73
    invoke-interface {p8}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [F

    iput-object p1, p0, Ldef/l;->gx:[F

    const/4 p1, 0x0

    const/4 p3, 0x0

    .line 75
    :goto_1
    invoke-interface {p8}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_1

    .line 76
    iget-object p4, p0, Ldef/l;->gA:Ljava/util/List;

    invoke-interface {p8, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ldef/bj;

    invoke-virtual {p5}, Ldef/bj;->cB()Ldef/af;

    move-result-object p5

    invoke-interface {p4, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 79
    :cond_1
    iget-object p3, p0, Ldef/l;->gz:Ldef/af;

    invoke-virtual {p2, p3}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 80
    iget-object p3, p0, Ldef/l;->gy:Ldef/af;

    invoke-virtual {p2, p3}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    const/4 p3, 0x0

    .line 81
    :goto_2
    iget-object p4, p0, Ldef/l;->gA:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_2

    .line 82
    iget-object p4, p0, Ldef/l;->gA:Ljava/util/List;

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ldef/af;

    invoke-virtual {p2, p4}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 84
    :cond_2
    iget-object p3, p0, Ldef/l;->gB:Ldef/af;

    if-eqz p3, :cond_3

    .line 85
    iget-object p3, p0, Ldef/l;->gB:Ldef/af;

    invoke-virtual {p2, p3}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    .line 88
    :cond_3
    iget-object p2, p0, Ldef/l;->gz:Ldef/af;

    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 89
    iget-object p2, p0, Ldef/l;->gy:Ldef/af;

    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 91
    :goto_3
    invoke-interface {p8}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_4

    .line 92
    iget-object p2, p0, Ldef/l;->gA:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/af;

    invoke-virtual {p2, p0}, Ldef/af;->b(Ldef/af$a;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 94
    :cond_4
    iget-object p1, p0, Ldef/l;->gB:Ldef/af;

    if-eqz p1, :cond_5

    .line 95
    iget-object p1, p0, Ldef/l;->gB:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    :cond_5
    return-void
.end method

.method private a(Landroid/graphics/Canvas;Ldef/l$a;Landroid/graphics/Matrix;)V
    .locals 11

    const-string v0, "StrokeContent#applyTrimPath"

    .line 176
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 177
    invoke-static {p2}, Ldef/l$a;->b(Ldef/l$a;)Ldef/ad;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "StrokeContent#applyTrimPath"

    .line 178
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void

    .line 181
    :cond_0
    iget-object v0, p0, Ldef/l;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 182
    invoke-static {p2}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 183
    iget-object v1, p0, Ldef/l;->path:Landroid/graphics/Path;

    invoke-static {p2}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/x;

    invoke-interface {v2}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v1, v2, p3}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 185
    :cond_1
    iget-object v0, p0, Ldef/l;->gs:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Ldef/l;->path:Landroid/graphics/Path;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 186
    iget-object v0, p0, Ldef/l;->gs:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    .line 187
    :goto_1
    iget-object v1, p0, Ldef/l;->gs:Landroid/graphics/PathMeasure;

    invoke-virtual {v1}, Landroid/graphics/PathMeasure;->nextContour()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 188
    iget-object v1, p0, Ldef/l;->gs:Landroid/graphics/PathMeasure;

    invoke-virtual {v1}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v1

    add-float/2addr v0, v1

    goto :goto_1

    .line 190
    :cond_2
    invoke-static {p2}, Ldef/l$a;->b(Ldef/l$a;)Ldef/ad;

    move-result-object v1

    invoke-virtual {v1}, Ldef/ad;->cb()Ldef/af;

    move-result-object v1

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    mul-float v1, v1, v0

    const/high16 v3, 0x43b40000    # 360.0f

    div-float/2addr v1, v3

    .line 192
    invoke-static {p2}, Ldef/l$a;->b(Ldef/l$a;)Ldef/ad;

    move-result-object v3

    invoke-virtual {v3}, Ldef/ad;->bZ()Ldef/af;

    move-result-object v3

    invoke-virtual {v3}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    mul-float v3, v3, v0

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    add-float/2addr v3, v1

    .line 194
    invoke-static {p2}, Ldef/l$a;->b(Ldef/l$a;)Ldef/ad;

    move-result-object v5

    invoke-virtual {v5}, Ldef/ad;->ca()Ldef/af;

    move-result-object v5

    invoke-virtual {v5}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    mul-float v5, v5, v0

    div-float/2addr v5, v4

    add-float/2addr v5, v1

    .line 197
    invoke-static {p2}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_2
    if-ltz v1, :cond_a

    .line 198
    iget-object v7, p0, Ldef/l;->gt:Landroid/graphics/Path;

    invoke-static {p2}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/x;

    invoke-interface {v8}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 199
    iget-object v7, p0, Ldef/l;->gt:Landroid/graphics/Path;

    invoke-virtual {v7, p3}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 200
    iget-object v7, p0, Ldef/l;->gs:Landroid/graphics/PathMeasure;

    iget-object v8, p0, Ldef/l;->gt:Landroid/graphics/Path;

    invoke-virtual {v7, v8, v2}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 201
    iget-object v7, p0, Ldef/l;->gs:Landroid/graphics/PathMeasure;

    invoke-virtual {v7}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v9, v5, v0

    if-lez v9, :cond_4

    sub-float v9, v5, v0

    add-float v10, v6, v7

    cmpg-float v10, v9, v10

    if-gez v10, :cond_4

    cmpg-float v10, v6, v9

    if-gez v10, :cond_4

    cmpl-float v10, v3, v0

    if-lez v10, :cond_3

    sub-float v10, v3, v0

    div-float/2addr v10, v7

    goto :goto_3

    :cond_3
    const/4 v10, 0x0

    :goto_3
    div-float/2addr v9, v7

    .line 212
    invoke-static {v9, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 213
    iget-object v9, p0, Ldef/l;->gt:Landroid/graphics/Path;

    invoke-static {v9, v10, v8, v4}, Ldef/dn;->a(Landroid/graphics/Path;FFF)V

    .line 214
    iget-object v8, p0, Ldef/l;->gt:Landroid/graphics/Path;

    iget-object v9, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_6

    :cond_4
    add-float v9, v6, v7

    cmpg-float v10, v9, v3

    if-ltz v10, :cond_9

    cmpl-float v10, v6, v5

    if-lez v10, :cond_5

    goto :goto_6

    :cond_5
    cmpg-float v10, v9, v5

    if-gtz v10, :cond_6

    cmpg-float v10, v3, v6

    if-gez v10, :cond_6

    .line 220
    iget-object v8, p0, Ldef/l;->gt:Landroid/graphics/Path;

    iget-object v9, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_6

    :cond_6
    cmpg-float v10, v3, v6

    if-gez v10, :cond_7

    const/4 v10, 0x0

    goto :goto_4

    :cond_7
    sub-float v10, v3, v6

    div-float/2addr v10, v7

    :goto_4
    cmpl-float v9, v5, v9

    if-lez v9, :cond_8

    goto :goto_5

    :cond_8
    sub-float v8, v5, v6

    div-float/2addr v8, v7

    .line 234
    :goto_5
    iget-object v9, p0, Ldef/l;->gt:Landroid/graphics/Path;

    invoke-static {v9, v10, v8, v4}, Ldef/dn;->a(Landroid/graphics/Path;FFF)V

    .line 235
    iget-object v8, p0, Ldef/l;->gt:Landroid/graphics/Path;

    iget-object v9, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_9
    :goto_6
    add-float/2addr v6, v7

    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_2

    :cond_a
    const-string p1, "StrokeContent#applyTrimPath"

    .line 239
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void
.end method

.method private a(Landroid/graphics/Matrix;)V
    .locals 3

    const-string v0, "StrokeContent#applyDashPattern"

    .line 268
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 269
    iget-object v0, p0, Ldef/l;->gA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "StrokeContent#applyDashPattern"

    .line 270
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void

    .line 274
    :cond_0
    invoke-static {p1}, Ldef/dn;->b(Landroid/graphics/Matrix;)F

    move-result p1

    const/4 v0, 0x0

    .line 275
    :goto_0
    iget-object v1, p0, Ldef/l;->gA:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 276
    iget-object v1, p0, Ldef/l;->gx:[F

    iget-object v2, p0, Ldef/l;->gA:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/af;

    invoke-virtual {v2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aput v2, v1, v0

    .line 281
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1

    .line 282
    iget-object v1, p0, Ldef/l;->gx:[F

    aget v1, v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_2

    .line 283
    iget-object v1, p0, Ldef/l;->gx:[F

    aput v2, v1, v0

    goto :goto_1

    .line 286
    :cond_1
    iget-object v1, p0, Ldef/l;->gx:[F

    aget v1, v1, v0

    const v2, 0x3dcccccd    # 0.1f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_2

    .line 287
    iget-object v1, p0, Ldef/l;->gx:[F

    aput v2, v1, v0

    .line 290
    :cond_2
    :goto_1
    iget-object v1, p0, Ldef/l;->gx:[F

    aget v2, v1, v0

    mul-float v2, v2, p1

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 292
    :cond_3
    iget-object p1, p0, Ldef/l;->gB:Ldef/af;

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_2

    :cond_4
    iget-object p1, p0, Ldef/l;->gB:Ldef/af;

    invoke-virtual {p1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 293
    :goto_2
    iget-object v0, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/DashPathEffect;

    iget-object v2, p0, Ldef/l;->gx:[F

    invoke-direct {v1, v2, p1}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const-string p1, "StrokeContent#applyDashPattern"

    .line 294
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 4

    const-string v0, "StrokeContent#draw"

    .line 139
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    int-to-float p3, p3

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p3, v0

    .line 140
    iget-object v1, p0, Ldef/l;->gz:Ldef/af;

    invoke-virtual {v1}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    mul-float p3, p3, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p3, v1

    mul-float p3, p3, v0

    float-to-int p3, p3

    .line 141
    iget-object v0, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/16 v2, 0xff

    invoke-static {p3, v1, v2}, Ldef/dm;->clamp(III)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 142
    iget-object p3, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    iget-object v0, p0, Ldef/l;->gy:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {p2}, Ldef/dn;->b(Landroid/graphics/Matrix;)F

    move-result v2

    mul-float v0, v0, v2

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 143
    iget-object p3, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p3

    const/4 v0, 0x0

    cmpg-float p3, p3, v0

    if-gtz p3, :cond_0

    const-string p1, "StrokeContent#draw"

    .line 145
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void

    .line 148
    :cond_0
    invoke-direct {p0, p2}, Ldef/l;->a(Landroid/graphics/Matrix;)V

    .line 150
    iget-object p3, p0, Ldef/l;->gC:Ldef/af;

    if-eqz p3, :cond_1

    .line 151
    iget-object p3, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    iget-object v0, p0, Ldef/l;->gC:Ldef/af;

    invoke-virtual {v0}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/ColorFilter;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 154
    :cond_1
    :goto_0
    iget-object p3, p0, Ldef/l;->gw:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    if-ge v1, p3, :cond_4

    .line 155
    iget-object p3, p0, Ldef/l;->gw:Ljava/util/List;

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/l$a;

    .line 158
    invoke-static {p3}, Ldef/l$a;->b(Ldef/l$a;)Ldef/ad;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 159
    invoke-direct {p0, p1, p3, p2}, Ldef/l;->a(Landroid/graphics/Canvas;Ldef/l$a;Landroid/graphics/Matrix;)V

    goto :goto_2

    :cond_2
    const-string v0, "StrokeContent#buildPath"

    .line 161
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Ldef/l;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 163
    invoke-static {p3}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_3

    .line 164
    iget-object v2, p0, Ldef/l;->path:Landroid/graphics/Path;

    invoke-static {p3}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/x;

    invoke-interface {v3}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v3

    invoke-virtual {v2, v3, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_3
    const-string p3, "StrokeContent#buildPath"

    .line 166
    invoke-static {p3}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    const-string p3, "StrokeContent#drawPath"

    .line 167
    invoke-static {p3}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 168
    iget-object p3, p0, Ldef/l;->path:Landroid/graphics/Path;

    iget-object v0, p0, Ldef/l;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const-string p3, "StrokeContent#drawPath"

    .line 169
    invoke-static {p3}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    const-string p1, "StrokeContent#draw"

    .line 172
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

    return-void
.end method

.method public a(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 6

    const-string v0, "StrokeContent#getBounds"

    .line 243
    invoke-static {v0}, Lcom/airbnb/lottie/e;->beginSection(Ljava/lang/String;)V

    .line 244
    iget-object v0, p0, Ldef/l;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 245
    :goto_0
    iget-object v2, p0, Ldef/l;->gw:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 246
    iget-object v2, p0, Ldef/l;->gw:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/l$a;

    const/4 v3, 0x0

    .line 247
    :goto_1
    invoke-static {v2}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 248
    iget-object v4, p0, Ldef/l;->path:Landroid/graphics/Path;

    invoke-static {v2}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/x;

    invoke-interface {v5}, Ldef/x;->getPath()Landroid/graphics/Path;

    move-result-object v5

    invoke-virtual {v4, v5, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 251
    :cond_1
    iget-object p2, p0, Ldef/l;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    invoke-virtual {p2, v1, v0}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 253
    iget-object p2, p0, Ldef/l;->gy:Ldef/af;

    invoke-virtual {p2}, Ldef/af;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    .line 254
    iget-object v0, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    iget-object v1, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    sub-float/2addr v1, p2

    iget-object v2, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, p2

    iget-object v3, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, p2

    iget-object v4, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v4, p2

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 256
    iget-object p2, p0, Ldef/l;->gu:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 258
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

    const-string p1, "StrokeContent#getBounds"

    .line 264
    invoke-static {p1}, Lcom/airbnb/lottie/e;->n(Ljava/lang/String;)F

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

    .line 299
    invoke-static {p1, p2, p3, p4, p0}, Ldef/dm;->a(Ldef/be;ILjava/util/List;Ldef/be;Ldef/u;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ldef/dy;)V
    .locals 1
    .param p2    # Ldef/dy;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CallSuper;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/dy<",
            "TT;>;)V"
        }
    .end annotation

    .line 306
    sget-object v0, Lcom/airbnb/lottie/l;->fG:Ljava/lang/Integer;

    if-ne p1, v0, :cond_0

    .line 307
    iget-object p1, p0, Ldef/l;->gz:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 308
    :cond_0
    sget-object v0, Lcom/airbnb/lottie/l;->fN:Ljava/lang/Float;

    if-ne p1, v0, :cond_1

    .line 309
    iget-object p1, p0, Ldef/l;->gy:Ldef/af;

    invoke-virtual {p1, p2}, Ldef/af;->a(Ldef/dy;)V

    goto :goto_0

    .line 310
    :cond_1
    sget-object v0, Lcom/airbnb/lottie/l;->ga:Landroid/graphics/ColorFilter;

    if-ne p1, v0, :cond_3

    if-nez p2, :cond_2

    const/4 p1, 0x0

    .line 312
    iput-object p1, p0, Ldef/l;->gC:Ldef/af;

    goto :goto_0

    .line 314
    :cond_2
    new-instance p1, Ldef/au;

    invoke-direct {p1, p2}, Ldef/au;-><init>(Ldef/dy;)V

    iput-object p1, p0, Ldef/l;->gC:Ldef/af;

    .line 316
    iget-object p1, p0, Ldef/l;->gC:Ldef/af;

    invoke-virtual {p1, p0}, Ldef/af;->b(Ldef/af$a;)V

    .line 317
    iget-object p1, p0, Ldef/l;->gv:Lcom/airbnb/lottie/model/layer/a;

    iget-object p2, p0, Ldef/l;->gC:Ldef/af;

    invoke-virtual {p1, p2}, Lcom/airbnb/lottie/model/layer/a;->a(Ldef/af;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public b(Ljava/util/List;Ljava/util/List;)V
    .locals 7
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

    .line 105
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    if-ltz v0, :cond_1

    .line 106
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/m;

    .line 107
    instance-of v4, v3, Ldef/ad;

    if-eqz v4, :cond_0

    check-cast v3, Ldef/ad;

    .line 108
    invoke-virtual {v3}, Ldef/ad;->bY()Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    move-result-object v4

    sget-object v5, Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;->Individually:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    if-ne v4, v5, :cond_0

    move-object v2, v3

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    .line 113
    invoke-virtual {v2, p0}, Ldef/ad;->a(Ldef/af$a;)V

    .line 117
    :cond_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    move-object v0, v1

    :goto_1
    if-ltz p1, :cond_7

    .line 118
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/m;

    .line 119
    instance-of v4, v3, Ldef/ad;

    if-eqz v4, :cond_4

    move-object v4, v3

    check-cast v4, Ldef/ad;

    .line 120
    invoke-virtual {v4}, Ldef/ad;->bY()Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    move-result-object v5

    sget-object v6, Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;->Individually:Lcom/airbnb/lottie/model/content/ShapeTrimPath$Type;

    if-ne v5, v6, :cond_4

    if-eqz v0, :cond_3

    .line 122
    iget-object v3, p0, Ldef/l;->gw:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    :cond_3
    new-instance v0, Ldef/l$a;

    invoke-direct {v0, v4, v1}, Ldef/l$a;-><init>(Ldef/ad;Ldef/l$1;)V

    .line 125
    invoke-virtual {v4, p0}, Ldef/ad;->a(Ldef/af$a;)V

    goto :goto_2

    .line 126
    :cond_4
    instance-of v4, v3, Ldef/x;

    if-eqz v4, :cond_6

    if-nez v0, :cond_5

    .line 128
    new-instance v0, Ldef/l$a;

    invoke-direct {v0, v2, v1}, Ldef/l$a;-><init>(Ldef/ad;Ldef/l$1;)V

    .line 130
    :cond_5
    invoke-static {v0}, Ldef/l$a;->a(Ldef/l$a;)Ljava/util/List;

    move-result-object v4

    check-cast v3, Ldef/x;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_2
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_7
    if-eqz v0, :cond_8

    .line 134
    iget-object p1, p0, Ldef/l;->gw:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    return-void
.end method

.method public bP()V
    .locals 1

    .line 100
    iget-object v0, p0, Ldef/l;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->invalidateSelf()V

    return-void
.end method
