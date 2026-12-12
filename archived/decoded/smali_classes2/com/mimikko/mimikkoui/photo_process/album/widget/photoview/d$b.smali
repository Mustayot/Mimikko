.class Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field private QX:I

.field private aSP:I

.field final synthetic cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

.field private final cHl:Ldef/bdk;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;Landroid/content/Context;)V
    .locals 0

    .line 1075
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1076
    invoke-static {p2}, Ldef/bdk;->fq(Landroid/content/Context;)Ldef/bdk;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHl:Ldef/bdk;

    return-void
.end method


# virtual methods
.method public GR()V
    .locals 2

    .line 1080
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHl:Ldef/bdk;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/bdk;->forceFinished(Z)V

    return-void
.end method

.method public j(IIII)V
    .locals 14

    move-object v0, p0

    .line 1085
    iget-object v1, v0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 1090
    :cond_0
    iget v2, v1, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v4

    move v2, p1

    int-to-float v2, v2

    .line 1093
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v5, 0x0

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1

    .line 1095
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v3

    sub-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    move v9, v2

    const/4 v8, 0x0

    goto :goto_0

    :cond_1
    move v8, v4

    move v9, v8

    .line 1100
    :goto_0
    iget v2, v1, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v3, p2

    int-to-float v3, v3

    .line 1101
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v6

    cmpg-float v6, v3, v6

    if-gez v6, :cond_2

    .line 1103
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move v11, v1

    const/4 v10, 0x0

    goto :goto_1

    :cond_2
    move v10, v2

    move v11, v10

    .line 1108
    :goto_1
    iput v4, v0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->aSP:I

    .line 1109
    iput v2, v0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->QX:I

    if-ne v4, v9, :cond_3

    if-eq v2, v11, :cond_4

    .line 1113
    :cond_3
    iget-object v3, v0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHl:Ldef/bdk;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v5, v2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-virtual/range {v3 .. v13}, Ldef/bdk;->fling(IIIIIIIIII)V

    :cond_4
    return-void
.end method

.method public run()V
    .locals 6

    .line 1120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHl:Ldef/bdk;

    invoke-virtual {v0}, Ldef/bdk;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1124
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arf()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1125
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHl:Ldef/bdk;

    invoke-virtual {v1}, Ldef/bdk;->computeScrollOffset()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1127
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHl:Ldef/bdk;

    invoke-virtual {v1}, Ldef/bdk;->getCurrX()I

    move-result v1

    .line 1128
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHl:Ldef/bdk;

    invoke-virtual {v2}, Ldef/bdk;->getCurrY()I

    move-result v2

    .line 1130
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-static {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->e(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)Landroid/graphics/Matrix;

    move-result-object v3

    iget v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->aSP:I

    sub-int/2addr v4, v1

    int-to-float v4, v4

    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->QX:I

    sub-int/2addr v5, v2

    int-to-float v5, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1131
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->cHk:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-static {v4}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->f(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)Landroid/graphics/Matrix;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->a(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;Landroid/graphics/Matrix;)V

    .line 1133
    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->aSP:I

    .line 1134
    iput v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$b;->QX:I

    .line 1137
    invoke-static {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/a;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
