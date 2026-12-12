.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;
.super Landroid/app/Service;
.source "UpdateMimikkoProcessSkinDataService.java"

# interfaces
.implements Ldef/bib;


# static fields
.field public static final TAG:Ljava/lang/String; = "UpdateWallPaperSkinDataService"


# instance fields
.field private cXQ:Landroid/os/Binder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 23
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService$1;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;->cXQ:Landroid/os/Binder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public aus()V
    .locals 7

    .line 38
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avf()V

    .line 39
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bja;->gB(Landroid/content/Context;)V

    .line 40
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bja;->gC(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 42
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->ave()Lcom/mimikko/common/bean/SkinInfo;

    move-result-object v0

    .line 43
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 44
    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinThemeColor()I

    move-result v3

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinAlpha()I

    move-result v4

    .line 45
    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinFuzzy()I

    move-result v5

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinImgUrl()Ljava/lang/String;

    move-result-object v6

    .line 43
    invoke-virtual/range {v1 .. v6}, Ldef/bja;->a(Landroid/content/Context;IIILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 33
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/service/UpdateMimikkoProcessSkinDataService;->cXQ:Landroid/os/Binder;

    return-object p1
.end method
