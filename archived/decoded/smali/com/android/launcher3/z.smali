.class Lcom/android/launcher3/z;
.super Ljava/lang/Object;
.source "WorkspaceStateTransitionAnimation.java"

# interfaces
.implements Landroid/animation/TimeInterpolator;


# instance fields
.field private zd:Lcom/android/launcher3/bj;


# direct methods
.method public constructor <init>(F)V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Lcom/android/launcher3/bj;

    invoke-direct {v0, p1}, Lcom/android/launcher3/bj;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/z;->zd:Lcom/android/launcher3/bj;

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/z;->zd:Lcom/android/launcher3/bj;

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float p1, v1, p1

    invoke-virtual {v0, p1}, Lcom/android/launcher3/bj;->getInterpolation(F)F

    move-result p1

    sub-float/2addr v1, p1

    return v1
.end method
