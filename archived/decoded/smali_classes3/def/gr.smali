.class public Ldef/gr;
.super Ljava/lang/Object;
.source "SpringAnimationHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/gr$a;,
        Ldef/gr$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final Rr:F = 0.175f

.field public static final Rs:I = 0x0

.field public static final Rt:I = 0x1

.field private static final TAG:Ljava/lang/String; = "SpringAnimationHandler"


# instance fields
.field private Ru:I

.field private Rv:F

.field private Rw:Z

.field private Rx:Ldef/gr$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/gr$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field private Ry:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/support/animation/SpringAnimation;",
            ">;"
        }
    .end annotation
.end field

.field private mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(ILdef/gr$a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ldef/gr$a<",
            "TT;>;)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Ldef/gr;->Rv:F

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Ldef/gr;->Rw:Z

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    .line 68
    iput p1, p0, Ldef/gr;->Ru:I

    .line 69
    iput-object p2, p0, Ldef/gr;->Rx:Ldef/gr$a;

    return-void
.end method

.method public static a(Landroid/view/View;Landroid/support/animation/FloatPropertyCompat;F)Landroid/support/animation/SpringAnimation;
    .locals 1

    .line 256
    new-instance v0, Landroid/support/animation/SpringAnimation;

    invoke-direct {v0, p0, p1, p2}, Landroid/support/animation/SpringAnimation;-><init>(Ljava/lang/Object;Landroid/support/animation/FloatPropertyCompat;F)V

    .line 257
    new-instance p0, Landroid/support/animation/SpringForce;

    invoke-direct {p0, p2}, Landroid/support/animation/SpringForce;-><init>(F)V

    invoke-virtual {v0, p0}, Landroid/support/animation/SpringAnimation;->setSpring(Landroid/support/animation/SpringForce;)Landroid/support/animation/SpringAnimation;

    return-object v0
.end method

.method private b(FIZ)V
    .locals 4

    .line 146
    iget-boolean v0, p0, Ldef/gr;->Rw:Z

    if-eqz v0, :cond_0

    .line 147
    invoke-direct {p0}, Ldef/gr;->oD()F

    move-result v0

    iput v0, p0, Ldef/gr;->Rv:F

    .line 150
    :cond_0
    iget-object v0, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 152
    iget-object v2, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/animation/SpringAnimation;

    int-to-float v3, p2

    invoke-virtual {v2, v3}, Landroid/support/animation/SpringAnimation;->setStartValue(F)Landroid/support/animation/DynamicAnimation;

    if-eqz p3, :cond_1

    .line 154
    iget-object v2, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/animation/SpringAnimation;

    iget v3, p0, Ldef/gr;->Rv:F

    invoke-virtual {v2, v3}, Landroid/support/animation/SpringAnimation;->setStartVelocity(F)Landroid/support/animation/DynamicAnimation;

    .line 156
    :cond_1
    iget-object v2, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/animation/SpringAnimation;

    invoke-virtual {v2, p1}, Landroid/support/animation/SpringAnimation;->animateToFinalPosition(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 159
    :cond_2
    invoke-virtual {p0}, Ldef/gr;->reset()V

    return-void
.end method

.method private oD()F
    .locals 2

    .line 206
    invoke-direct {p0}, Ldef/gr;->oF()Landroid/view/VelocityTracker;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 208
    invoke-direct {p0}, Ldef/gr;->oE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    invoke-direct {p0}, Ldef/gr;->oF()Landroid/view/VelocityTracker;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    goto :goto_0

    .line 210
    :cond_0
    invoke-direct {p0}, Ldef/gr;->oF()Landroid/view/VelocityTracker;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    :goto_0
    const v1, 0x3e333333    # 0.175f

    mul-float v0, v0, v1

    return v0
.end method

.method private oE()Z
    .locals 1

    .line 218
    iget v0, p0, Ldef/gr;->Ru:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private oF()Landroid/view/VelocityTracker;
    .locals 1

    .line 222
    iget-object v0, p0, Ldef/gr;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 223
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Ldef/gr;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 225
    :cond_0
    iget-object v0, p0, Ldef/gr;->mVelocityTracker:Landroid/view/VelocityTracker;

    return-object v0
.end method


# virtual methods
.method public a(FIF)V
    .locals 0

    .line 172
    iput p3, p0, Ldef/gr;->Rv:F

    const/4 p3, 0x0

    .line 173
    iput-boolean p3, p0, Ldef/gr;->Rw:Z

    const/4 p3, 0x1

    .line 174
    invoke-direct {p0, p1, p2, p3}, Ldef/gr;->b(FIZ)V

    return-void
.end method

.method public a(Landroid/support/animation/SpringAnimation;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 80
    iget-object p2, p0, Ldef/gr;->Rx:Ldef/gr$a;

    invoke-interface {p2, p1}, Ldef/gr$a;->a(Landroid/support/animation/SpringAnimation;)V

    .line 82
    :cond_0
    iget p2, p0, Ldef/gr;->Rv:F

    invoke-virtual {p1, p2}, Landroid/support/animation/SpringAnimation;->setStartVelocity(F)Landroid/support/animation/DynamicAnimation;

    .line 83
    iget-object p2, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Landroid/view/View;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "TT;)V"
        }
    .end annotation

    .line 93
    sget v0, Lcom/android/launcher3/ba$j;->spring_animation_tag:I

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/animation/SpringAnimation;

    if-nez v0, :cond_0

    .line 95
    iget-object v0, p0, Ldef/gr;->Rx:Ldef/gr$a;

    invoke-interface {v0, p2}, Ldef/gr$a;->q(Ljava/lang/Object;)Landroid/support/animation/SpringAnimation;

    move-result-object v0

    .line 96
    sget v1, Lcom/android/launcher3/ba$j;->spring_animation_tag:I

    invoke-virtual {p1, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 98
    :cond_0
    iget-object p1, p0, Ldef/gr;->Rx:Ldef/gr$a;

    invoke-interface {p1, v0, p2}, Ldef/gr$a;->a(Landroid/support/animation/SpringAnimation;Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 99
    invoke-virtual {p0, v0, p1}, Ldef/gr;->a(Landroid/support/animation/SpringAnimation;Z)V

    return-void
.end method

.method public addMovement(Landroid/view/MotionEvent;)V
    .locals 2

    .line 117
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 122
    :cond_0
    invoke-virtual {p0}, Ldef/gr;->reset()V

    .line 126
    :goto_0
    invoke-direct {p0}, Ldef/gr;->oF()Landroid/view/VelocityTracker;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 p1, 0x1

    .line 127
    iput-boolean p1, p0, Ldef/gr;->Rw:Z

    return-void
.end method

.method public b(Landroid/support/animation/SpringAnimation;)V
    .locals 1

    .line 110
    invoke-virtual {p1}, Landroid/support/animation/SpringAnimation;->canSkipToEnd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {p1}, Landroid/support/animation/SpringAnimation;->skipToEnd()V

    .line 113
    :cond_0
    iget-object v0, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public h(FI)V
    .locals 1

    .line 131
    iget-boolean v0, p0, Ldef/gr;->Rw:Z

    invoke-direct {p0, p1, p2, v0}, Ldef/gr;->b(FIZ)V

    return-void
.end method

.method public isRunning()Z
    .locals 2

    .line 180
    iget-object v0, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/animation/SpringAnimation;

    invoke-virtual {v0}, Landroid/support/animation/SpringAnimation;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public remove(Landroid/view/View;)V
    .locals 1

    .line 106
    sget v0, Lcom/android/launcher3/ba$j;->spring_animation_tag:I

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/support/animation/SpringAnimation;

    invoke-virtual {p0, p1}, Ldef/gr;->b(Landroid/support/animation/SpringAnimation;)V

    return-void
.end method

.method public reset()V
    .locals 1

    .line 196
    iget-object v0, p0, Ldef/gr;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Ldef/gr;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 198
    iput-object v0, p0, Ldef/gr;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    const/4 v0, 0x0

    .line 200
    iput v0, p0, Ldef/gr;->Rv:F

    const/4 v0, 0x0

    .line 201
    iput-boolean v0, p0, Ldef/gr;->Rw:Z

    return-void
.end method

.method public skipToEnd()V
    .locals 3

    .line 187
    iget-object v0, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 189
    iget-object v2, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/animation/SpringAnimation;

    invoke-virtual {v2}, Landroid/support/animation/SpringAnimation;->canSkipToEnd()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 190
    iget-object v2, p0, Ldef/gr;->Ry:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/animation/SpringAnimation;

    invoke-virtual {v2}, Landroid/support/animation/SpringAnimation;->skipToEnd()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
