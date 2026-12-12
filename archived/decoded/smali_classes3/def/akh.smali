.class public abstract Ldef/akh;
.super Ljava/lang/Object;
.source "RatingBarChangeEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/widget/RatingBar;FZ)Ldef/akh;
    .locals 1
    .param p0    # Landroid/widget/RatingBar;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 13
    new-instance v0, Ldef/aju;

    invoke-direct {v0, p0, p1, p2}, Ldef/aju;-><init>(Landroid/widget/RatingBar;FZ)V

    return-object v0
.end method


# virtual methods
.method public abstract Pf()Landroid/widget/RatingBar;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract Pg()F
.end method

.method public abstract Ph()Z
.end method
