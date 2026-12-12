.class public abstract Ldef/aib;
.super Ldef/aid;
.source "ViewAttachAttachedEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ldef/aid;-><init>()V

    return-void
.end method

.method public static az(Landroid/view/View;)Ldef/aib;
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
    new-instance v0, Ldef/ahn;

    invoke-direct {v0, p0}, Ldef/ahn;-><init>(Landroid/view/View;)V

    return-object v0
.end method
