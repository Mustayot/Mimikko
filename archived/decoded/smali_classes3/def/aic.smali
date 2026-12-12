.class public abstract Ldef/aic;
.super Ldef/aid;
.source "ViewAttachDetachedEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ldef/aid;-><init>()V

    return-void
.end method

.method public static aA(Landroid/view/View;)Ldef/aic;
    .locals 1
    .param p0    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 19
    new-instance v0, Ldef/aho;

    invoke-direct {v0, p0}, Ldef/aho;-><init>(Landroid/view/View;)V

    return-object v0
.end method
