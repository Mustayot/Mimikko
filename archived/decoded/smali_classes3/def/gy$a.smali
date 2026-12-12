.class Ldef/gy$a;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FocusIndicatorHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/gy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private final aca:Landroid/view/View;

.field private final acb:Z

.field final synthetic acc:Ldef/gy;

.field private mCalled:Z


# direct methods
.method public constructor <init>(Ldef/gy;Landroid/view/View;Z)V
    .locals 0

    .line 223
    iput-object p1, p0, Ldef/gy$a;->acc:Ldef/gy;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    const/4 p1, 0x0

    .line 221
    iput-boolean p1, p0, Ldef/gy$a;->mCalled:Z

    .line 224
    iput-object p2, p0, Ldef/gy$a;->aca:Landroid/view/View;

    .line 225
    iput-boolean p3, p0, Ldef/gy$a;->acb:Z

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 230
    iget-boolean p1, p0, Ldef/gy$a;->acb:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 231
    iput-boolean p1, p0, Ldef/gy$a;->mCalled:Z

    :cond_0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 237
    iget-boolean p1, p0, Ldef/gy$a;->mCalled:Z

    if-nez p1, :cond_0

    .line 238
    iget-object p1, p0, Ldef/gy$a;->acc:Ldef/gy;

    iget-object v0, p0, Ldef/gy$a;->aca:Landroid/view/View;

    invoke-virtual {p1, v0}, Ldef/gy;->N(Landroid/view/View;)V

    const/4 p1, 0x1

    .line 239
    iput-boolean p1, p0, Ldef/gy$a;->mCalled:Z

    :cond_0
    return-void
.end method
