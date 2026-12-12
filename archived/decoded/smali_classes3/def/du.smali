.class abstract Ldef/du;
.super Ldef/dy;
.source "LottieInterpolatedValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/dy<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final ln:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final lo:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final lp:Landroid/view/animation/Interpolator;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    .line 13
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Ldef/du;-><init>(Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;",
            "Landroid/view/animation/Interpolator;",
            ")V"
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ldef/dy;-><init>()V

    .line 17
    iput-object p1, p0, Ldef/du;->ln:Ljava/lang/Object;

    .line 18
    iput-object p2, p0, Ldef/du;->lo:Ljava/lang/Object;

    .line 19
    iput-object p3, p0, Ldef/du;->lp:Landroid/view/animation/Interpolator;

    return-void
.end method


# virtual methods
.method public a(Ldef/dq;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dq<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Ldef/du;->lp:Landroid/view/animation/Interpolator;

    invoke-virtual {p1}, Ldef/dq;->eh()F

    move-result p1

    invoke-interface {v0, p1}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result p1

    .line 24
    iget-object v0, p0, Ldef/du;->ln:Ljava/lang/Object;

    iget-object v1, p0, Ldef/du;->lo:Ljava/lang/Object;

    invoke-virtual {p0, v0, v1, p1}, Ldef/du;->a(Ljava/lang/Object;Ljava/lang/Object;F)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method abstract a(Ljava/lang/Object;Ljava/lang/Object;F)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;F)TT;"
        }
    .end annotation
.end method
