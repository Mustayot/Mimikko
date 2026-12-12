.class public Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "AppHiderPasswordActivity.java"

# interfaces
.implements Lcom/uchia/patternview/UltimatePatternView$c;


# annotations
.annotation build Ldef/ff;
    path = "/apphider/password"
.end annotation


# instance fields
.field private cnr:Lcom/uchia/patternview/UltimatePatternView;

.field private cns:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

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

    .line 25
    sget v0, Lcom/android/launcher3/ba$m;->activity_app_hider_password:I

    return v0
.end method

.method public gu(Ljava/lang/String;)V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->cns:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;->gv(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 60
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->cnr:Lcom/uchia/patternview/UltimatePatternView;

    sget-object v0, Lcom/uchia/patternview/rules/enums/DisplayMode;->Wrong:Lcom/uchia/patternview/rules/enums/DisplayMode;

    invoke-virtual {p1, v0}, Lcom/uchia/patternview/UltimatePatternView;->setDisplayMode(Lcom/uchia/patternview/rules/enums/DisplayMode;)V

    goto :goto_0

    .line 62
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->cnr:Lcom/uchia/patternview/UltimatePatternView;

    invoke-virtual {p1}, Lcom/uchia/patternview/UltimatePatternView;->aEX()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 38
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 40
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 41
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->avt()V

    .line 42
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->cns:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/a;

    const/16 p1, 0xf

    .line 43
    invoke-static {p0, p1}, Ldef/bjp;->N(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 44
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v1, 0x33000000

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 45
    new-instance v1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v2, 0x2

    new-array v2, v2, [Landroid/graphics/drawable/Drawable;

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    aput-object v3, v2, p1

    const/4 p1, 0x1

    aput-object v0, v2, p1

    invoke-direct {v1, v2}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 46
    sget p1, Lcom/android/launcher3/ba$j;->root:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 47
    sget p1, Lcom/android/launcher3/ba$j;->pattern_view:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/uchia/patternview/UltimatePatternView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->cnr:Lcom/uchia/patternview/UltimatePatternView;

    .line 50
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->cnr:Lcom/uchia/patternview/UltimatePatternView;

    invoke-virtual {p1, p0}, Lcom/uchia/patternview/UltimatePatternView;->setOnPatternDetectedListener(Lcom/uchia/patternview/UltimatePatternView$c;)V

    .line 51
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderPasswordActivity;->cnr:Lcom/uchia/patternview/UltimatePatternView;

    sget v0, Lcom/android/launcher3/ba$h;->ic_app_hider_number_delete:I

    .line 52
    invoke-static {p0, v0}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 51
    invoke-virtual {p1, v0}, Lcom/uchia/patternview/UltimatePatternView;->setDeleteIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
