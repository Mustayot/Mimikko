.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/ScrollSettingActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ScrollSettingActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/scroll_setting"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected getLayoutId()I
    .locals 1

    .line 19
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_settings_fragment:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 3

    if-nez p1, :cond_0

    .line 25
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/ScrollSettingActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 26
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->fl_container:I

    new-instance v2, Ldef/axk;

    invoke-direct {v2}, Ldef/axk;-><init>()V

    .line 27
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 28
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 30
    :cond_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 31
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/ScrollSettingActivity;->eP(Z)V

    return-void
.end method
