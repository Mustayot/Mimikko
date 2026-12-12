.class public Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ServantNoticeSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$a;,
        Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/servant/setting/random_notice"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantNoticeSettingAct"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected getLayoutId()I
    .locals 1

    .line 31
    sget v0, Lcom/mimikko/servant/b$l;->activity_servant_notice_setting:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x1

    .line 36
    invoke-virtual {p0, v0}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity;->eP(Z)V

    .line 37
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    if-nez p1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 40
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$i;->fl_container:I

    new-instance v2, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;

    invoke-direct {v2}, Lcom/mimikko/servant/function/setting/ServantNoticeSettingActivity$b;-><init>()V

    .line 41
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 42
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 44
    :cond_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    return-void
.end method
