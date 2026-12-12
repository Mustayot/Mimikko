.class public Ldef/ban;
.super Ldef/bao;
.source "AccordionTransformer.java"


# instance fields
.field mHeight:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ldef/bao;-><init>()V

    .line 15
    iput p1, p0, Ldef/ban;->mHeight:I

    return-void
.end method


# virtual methods
.method protected b(Landroid/view/View;F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    if-gez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    .line 20
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    :goto_0
    int-to-float v1, v1

    goto :goto_1

    :cond_1
    iget v1, p0, Ldef/ban;->mHeight:I

    goto :goto_0

    :goto_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setPivotY(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_2

    add-float/2addr p2, v1

    goto :goto_2

    :cond_2
    sub-float p2, v1, p2

    .line 21
    :goto_2
    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method
