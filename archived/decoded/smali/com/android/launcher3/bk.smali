.class Lcom/android/launcher3/bk;
.super Ljava/lang/Object;
.source "WorkspaceStateTransitionAnimation.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# instance fields
.field private final MZ:Lcom/android/launcher3/z;

.field private final Na:Landroid/view/animation/DecelerateInterpolator;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Lcom/android/launcher3/z;

    const v1, 0x3eb33333    # 0.35f

    invoke-direct {v0, v1}, Lcom/android/launcher3/z;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/bk;->MZ:Lcom/android/launcher3/z;

    .line 86
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/bk;->Na:Landroid/view/animation/DecelerateInterpolator;

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/android/launcher3/bk;->Na:Landroid/view/animation/DecelerateInterpolator;

    iget-object v1, p0, Lcom/android/launcher3/bk;->MZ:Lcom/android/launcher3/z;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/z;->getInterpolation(F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result p1

    return p1
.end method
