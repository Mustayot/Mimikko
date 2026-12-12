.class Lcom/android/launcher3/dragndrop/DragView$b;
.super Ljava/lang/Object;
.source "DragView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/dragndrop/DragView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field private static final WA:Landroid/support/animation/FloatPropertyCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/animation/FloatPropertyCompat<",
            "Lcom/android/launcher3/dragndrop/DragView$b;",
            ">;"
        }
    .end annotation
.end field

.field private static final WB:I = 0xfa0

.field private static final WC:F = 1.0f

.field private static final WD:I = 0x8


# instance fields
.field private final QI:Landroid/support/animation/SpringAnimation;

.field private final WE:F

.field private mValue:F

.field private final mView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 652
    new-instance v0, Lcom/android/launcher3/dragndrop/DragView$b$1;

    const-string v1, "value"

    invoke-direct {v0, v1}, Lcom/android/launcher3/dragndrop/DragView$b$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/dragndrop/DragView$b;->WA:Landroid/support/animation/FloatPropertyCompat;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;F)V
    .locals 3

    .line 677
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 678
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/DragView$b;->mView:Landroid/view/View;

    .line 679
    new-instance v0, Landroid/support/animation/SpringAnimation;

    sget-object v1, Lcom/android/launcher3/dragndrop/DragView$b;->WA:Landroid/support/animation/FloatPropertyCompat;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Landroid/support/animation/SpringAnimation;-><init>(Ljava/lang/Object;Landroid/support/animation/FloatPropertyCompat;F)V

    neg-float v1, p2

    .line 680
    invoke-virtual {v0, v1}, Landroid/support/animation/SpringAnimation;->setMinValue(F)Landroid/support/animation/DynamicAnimation;

    move-result-object v0

    check-cast v0, Landroid/support/animation/SpringAnimation;

    invoke-virtual {v0, p2}, Landroid/support/animation/SpringAnimation;->setMaxValue(F)Landroid/support/animation/DynamicAnimation;

    move-result-object p2

    check-cast p2, Landroid/support/animation/SpringAnimation;

    new-instance v0, Landroid/support/animation/SpringForce;

    invoke-direct {v0, v2}, Landroid/support/animation/SpringForce;-><init>(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 682
    invoke-virtual {v0, v1}, Landroid/support/animation/SpringForce;->setDampingRatio(F)Landroid/support/animation/SpringForce;

    move-result-object v0

    const/high16 v1, 0x457a0000    # 4000.0f

    .line 683
    invoke-virtual {v0, v1}, Landroid/support/animation/SpringForce;->setStiffness(F)Landroid/support/animation/SpringForce;

    move-result-object v0

    .line 681
    invoke-virtual {p2, v0}, Landroid/support/animation/SpringAnimation;->setSpring(Landroid/support/animation/SpringForce;)Landroid/support/animation/SpringAnimation;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/dragndrop/DragView$b;->QI:Landroid/support/animation/SpringAnimation;

    .line 684
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x41000000    # 8.0f

    mul-float p1, p1, p2

    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView$b;->WE:F

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView$b;)F
    .locals 0

    .line 650
    iget p0, p0, Lcom/android/launcher3/dragndrop/DragView$b;->mValue:F

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/dragndrop/DragView$b;F)F
    .locals 0

    .line 650
    iput p1, p0, Lcom/android/launcher3/dragndrop/DragView$b;->mValue:F

    return p1
.end method

.method static synthetic b(Lcom/android/launcher3/dragndrop/DragView$b;)Landroid/view/View;
    .locals 0

    .line 650
    iget-object p0, p0, Lcom/android/launcher3/dragndrop/DragView$b;->mView:Landroid/view/View;

    return-object p0
.end method


# virtual methods
.method public R(F)V
    .locals 3

    .line 688
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/DragView$b;->QI:Landroid/support/animation/SpringAnimation;

    iget v1, p0, Lcom/android/launcher3/dragndrop/DragView$b;->WE:F

    neg-float v1, v1

    iget v2, p0, Lcom/android/launcher3/dragndrop/DragView$b;->WE:F

    invoke-static {p1, v1, v2}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/support/animation/SpringAnimation;->animateToFinalPosition(F)V

    return-void
.end method
