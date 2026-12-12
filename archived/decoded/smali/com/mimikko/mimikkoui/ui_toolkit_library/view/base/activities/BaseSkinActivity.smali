.class public abstract Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "BaseSkinActivity.java"

# interfaces
.implements Ldef/bii;
.implements Lskin/support/widget/g;


# instance fields
.field private cYL:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    return-void
.end method

.method private a(Landroid/view/View;Landroid/graphics/Bitmap;I)V
    .locals 2

    .line 113
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 114
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avh()I

    move-result p1

    sget p2, Ldef/bic$f;->contentBackgroundCustom:I

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bic$f;->textColorWhite:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 114
    invoke-virtual {p0, p3, p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(IIII)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->avw()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;Landroid/view/View;Landroid/graphics/Bitmap;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->a(Landroid/view/View;Landroid/graphics/Bitmap;I)V

    return-void
.end method

.method private avw()V
    .locals 2

    .line 150
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 152
    sget v1, Ldef/bic$f;->activityBackgroundGray:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public abY()V
    .locals 0

    return-void
.end method

.method public aca()V
    .locals 0

    return-void
.end method

.method public acf()V
    .locals 0

    return-void
.end method

.method public aeq()V
    .locals 7

    .line 71
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 72
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->cYL:Z

    if-eqz v1, :cond_4

    .line 73
    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->cYK:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " skin local prefenreces  skin_name = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v3

    invoke-virtual {v3}, Ldef/cmp;->bcn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",  skin_strategy = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v3

    invoke-virtual {v3}, Ldef/cmp;->bco()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " , is custom = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bja;->avd()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->avd()Z

    move-result v1

    if-nez v1, :cond_1

    .line 75
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bja;->gC(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bja;->gz(Landroid/content/Context;)V

    .line 78
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->avw()V

    return-void

    .line 82
    :cond_1
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/bja;->gC(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 83
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->ave()Lcom/mimikko/common/bean/SkinInfo;

    move-result-object v0

    .line 84
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 85
    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinThemeColor()I

    move-result v3

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinAlpha()I

    move-result v4

    .line 86
    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinFuzzy()I

    move-result v5

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinImgUrl()Ljava/lang/String;

    move-result-object v6

    .line 84
    invoke-virtual/range {v1 .. v6}, Ldef/bja;->a(Landroid/content/Context;IIILjava/lang/String;)V

    return-void

    .line 90
    :cond_2
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->auZ()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_3

    .line 92
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity$1;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;Landroid/view/View;)V

    invoke-virtual {v1, p0, v2}, Ldef/bja;->a(Landroid/content/Context;Ldef/bjh;)V

    goto :goto_0

    .line 107
    :cond_3
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->a(Landroid/view/View;Landroid/graphics/Bitmap;I)V

    :cond_4
    :goto_0
    return-void
.end method

.method protected ajP()V
    .locals 0

    return-void
.end method

.method public aqC()Landroid/support/v7/widget/Toolbar;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    return-object v0
.end method

.method protected avv()V
    .locals 0

    .line 120
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    return-void
.end method

.method public fB(Ljava/lang/String;)V
    .locals 0

    .line 136
    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    return-object p0
.end method

.method protected o(IIII)V
    .locals 0

    return-void
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 0

    .line 45
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 33
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->avv()V

    .line 34
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->ajP()V

    .line 35
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 36
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->cYL:Z

    .line 38
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    .line 39
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aca()V

    .line 40
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->acf()V

    .line 41
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 146
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method public onFinish()V
    .locals 0

    .line 158
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onBackPressed()V

    return-void
.end method
