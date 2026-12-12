.class public Lcom/mimikko/servant/function/setting/MyServantSettingActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "MyServantSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/setting/MyServantSettingActivity$b;,
        Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/servant/settings"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MyServantSettingActivit"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected getLayoutId()I
    .locals 1

    .line 49
    sget v0, Lcom/mimikko/servant/b$l;->activity_servant_setting_fragment:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x1

    .line 54
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity;->eP(Z)V

    .line 55
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$i;->fl_container:I

    new-instance v2, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;

    invoke-direct {v2}, Lcom/mimikko/servant/function/setting/MyServantSettingActivity$a;-><init>()V

    .line 59
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 62
    :cond_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    return-void
.end method
