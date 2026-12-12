.class Lcom/android/launcher3/CellLayout$3;
.super Ljava/lang/Object;
.source "CellLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/CellLayout;->a(Landroid/view/View;IIIIZZ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic tA:Lcom/android/launcher3/CellLayout$LayoutParams;

.field final synthetic tB:I

.field final synthetic tC:I

.field final synthetic tD:I

.field final synthetic tE:I

.field final synthetic tz:Lcom/android/launcher3/CellLayout;

.field final synthetic val$child:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout$LayoutParams;IIIILandroid/view/View;)V
    .locals 0

    .line 1105
    iput-object p1, p0, Lcom/android/launcher3/CellLayout$3;->tz:Lcom/android/launcher3/CellLayout;

    iput-object p2, p0, Lcom/android/launcher3/CellLayout$3;->tA:Lcom/android/launcher3/CellLayout$LayoutParams;

    iput p3, p0, Lcom/android/launcher3/CellLayout$3;->tB:I

    iput p4, p0, Lcom/android/launcher3/CellLayout$3;->tC:I

    iput p5, p0, Lcom/android/launcher3/CellLayout$3;->tD:I

    iput p6, p0, Lcom/android/launcher3/CellLayout$3;->tE:I

    iput-object p7, p0, Lcom/android/launcher3/CellLayout$3;->val$child:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1108
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 1109
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$3;->tA:Lcom/android/launcher3/CellLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p1

    iget v2, p0, Lcom/android/launcher3/CellLayout$3;->tB:I

    int-to-float v2, v2

    mul-float v2, v2, v1

    iget v3, p0, Lcom/android/launcher3/CellLayout$3;->tC:I

    int-to-float v3, v3

    mul-float v3, v3, p1

    add-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    .line 1110
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$3;->tA:Lcom/android/launcher3/CellLayout$LayoutParams;

    iget v2, p0, Lcom/android/launcher3/CellLayout$3;->tD:I

    int-to-float v2, v2

    mul-float v1, v1, v2

    iget v2, p0, Lcom/android/launcher3/CellLayout$3;->tE:I

    int-to-float v2, v2

    mul-float p1, p1, v2

    add-float/2addr v1, p1

    float-to-int p1, v1

    iput p1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    .line 1111
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$3;->val$child:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method
