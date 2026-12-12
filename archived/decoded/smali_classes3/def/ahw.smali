.class public abstract Ldef/ahw;
.super Ldef/ahu;
.source "MenuItemActionViewExpandEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ldef/ahu;-><init>()V

    return-void
.end method

.method public static b(Landroid/view/MenuItem;)Ldef/ahw;
    .locals 1
    .param p0    # Landroid/view/MenuItem;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 12
    new-instance v0, Ldef/ahm;

    invoke-direct {v0, p0}, Ldef/ahm;-><init>(Landroid/view/MenuItem;)V

    return-object v0
.end method
