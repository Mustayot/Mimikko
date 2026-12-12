.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuickMenuSettingActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "QuickMenuSettingActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/quick_menu_setting"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 19
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_settings_fragment:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x1

    .line 24
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuickMenuSettingActivity;->eP(Z)V

    if-nez p1, :cond_0

    .line 26
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuickMenuSettingActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 27
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->fl_container:I

    new-instance v2, Ldef/axj;

    invoke-direct {v2}, Ldef/axj;-><init>()V

    .line 28
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 31
    :cond_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    return-void
.end method
