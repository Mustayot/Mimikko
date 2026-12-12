.class public abstract Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "MvpActivity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Ldef/bih;",
        ">",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;"
    }
.end annotation


# instance fields
.field protected cYO:Ldef/bih;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TP;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract acj()Ldef/bih;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 17
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->acj()Ldef/bih;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->cYO:Ldef/bih;

    .line 18
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->cYO:Ldef/bih;

    invoke-interface {v0, p0}, Ldef/bih;->ar(Ljava/lang/Object;)V

    .line 19
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 27
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 28
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->cYO:Ldef/bih;

    if-eqz v0, :cond_0

    .line 29
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->cYO:Ldef/bih;

    invoke-interface {v0}, Ldef/bih;->onDestroy()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->cYO:Ldef/bih;

    :cond_0
    return-void
.end method
