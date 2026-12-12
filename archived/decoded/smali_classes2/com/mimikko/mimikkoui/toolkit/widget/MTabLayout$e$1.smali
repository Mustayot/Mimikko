.class Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;
.super Ljava/lang/Object;
.source "MTabLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->animateIndicatorToPosition(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cUG:I

.field final synthetic cUH:I

.field final synthetic cUI:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

.field final synthetic val$startLeft:I

.field final synthetic val$startRight:I


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;IIII)V
    .locals 0

    .line 2027
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->cUI:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->val$startLeft:I

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->cUG:I

    iput p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->val$startRight:I

    iput p5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->cUH:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 2030
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 2031
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->cUI:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->val$startLeft:I

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->cUG:I

    .line 2032
    invoke-static {v1, v2, p1}, Ldef/bgn;->lerp(IIF)I

    move-result v1

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->val$startRight:I

    iget v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e$1;->cUH:I

    .line 2033
    invoke-static {v2, v3, p1}, Ldef/bgn;->lerp(IIF)I

    move-result p1

    .line 2031
    invoke-virtual {v0, v1, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setIndicatorPosition(II)V

    return-void
.end method
