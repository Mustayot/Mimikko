.class public Ldef/dq;
.super Ljava/lang/Object;
.source "LottieFrameInfo.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private eO:F

.field private eP:F

.field private ln:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private lo:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private lv:F

.field private lw:F

.field private lx:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ldef/dq;
    .locals 0
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFTT;TT;FFF)",
            "Ldef/dq<",
            "TT;>;"
        }
    .end annotation

    .line 28
    iput p1, p0, Ldef/dq;->eO:F

    .line 29
    iput p2, p0, Ldef/dq;->eP:F

    .line 30
    iput-object p3, p0, Ldef/dq;->ln:Ljava/lang/Object;

    .line 31
    iput-object p4, p0, Ldef/dq;->lo:Ljava/lang/Object;

    .line 32
    iput p5, p0, Ldef/dq;->lv:F

    .line 33
    iput p6, p0, Ldef/dq;->lw:F

    .line 34
    iput p7, p0, Ldef/dq;->lx:F

    return-object p0
.end method

.method public bo()F
    .locals 1

    .line 39
    iget v0, p0, Ldef/dq;->eO:F

    return v0
.end method

.method public bp()F
    .locals 1

    .line 43
    iget v0, p0, Ldef/dq;->eP:F

    return v0
.end method

.method public ed()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Ldef/dq;->ln:Ljava/lang/Object;

    return-object v0
.end method

.method public ee()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Ldef/dq;->lo:Ljava/lang/Object;

    return-object v0
.end method

.method public ef()F
    .locals 1

    .line 55
    iget v0, p0, Ldef/dq;->lv:F

    return v0
.end method

.method public eg()F
    .locals 1

    .line 59
    iget v0, p0, Ldef/dq;->lw:F

    return v0
.end method

.method public eh()F
    .locals 1

    .line 63
    iget v0, p0, Ldef/dq;->lx:F

    return v0
.end method
