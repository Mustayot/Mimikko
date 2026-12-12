.class public Lcom/mimikko/user/function/task/TaskCenterActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "TaskCenterActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/user/task_center"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TaskCenterActivity"

.field private static final dtw:Ljava/lang/String; = "TaskCenterFragment"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 28
    sget v0, Lcom/mimikko/user/b$l;->activity_task_center:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 3

    .line 33
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 35
    invoke-static {}, Lcom/mimikko/user/function/task/b;->aCe()Lcom/mimikko/user/function/task/b;

    move-result-object p1

    .line 36
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/TaskCenterActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$i;->fl_container:I

    const-string v2, "TaskCenterFragment"

    .line 37
    invoke-virtual {v0, v1, p1, v2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object p1

    .line 38
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 44
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onResume()V

    .line 45
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/TaskCenterActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const-string v1, "TaskCenterFragment"

    .line 46
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/function/task/b;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 48
    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/task/b;->setUserVisibleHint(Z)V

    :cond_0
    return-void
.end method
