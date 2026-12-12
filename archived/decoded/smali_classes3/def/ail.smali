.class public abstract Ldef/ail;
.super Ldef/aij;
.source "ViewGroupHierarchyChildViewAddEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ldef/aij;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/ViewGroup;Landroid/view/View;)Ldef/ail;
    .locals 1
    .param p0    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 21
    new-instance v0, Ldef/ahp;

    invoke-direct {v0, p0, p1}, Ldef/ahp;-><init>(Landroid/view/ViewGroup;Landroid/view/View;)V

    return-object v0
.end method
