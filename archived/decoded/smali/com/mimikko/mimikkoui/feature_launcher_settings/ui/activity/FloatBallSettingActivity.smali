.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "FloatBallSettingActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/launcher_settings/float_ball"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatBallSettingActivit"


# instance fields
.field private cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

.field private cbg:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

.field private cbh:Landroid/widget/LinearLayout;

.field private cbi:I
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private cbj:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 1

    .line 53
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    if-eqz p1, :cond_0

    .line 54
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-interface {p1, p0}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->dP(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 55
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbg:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbg:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    :cond_0
    return-void
.end method

.method private aep()V
    .locals 6

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbh:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 112
    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbh:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    .line 113
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getPaintColor()I

    move-result v4

    iget v5, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbi:I

    if-ne v4, v5, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v3, v4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setIsShowOut(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static synthetic lambda$NvZT0LOd3F9Hig0MOKF2TcOkVQ8(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->aK(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected getLayoutId()I
    .locals 1

    .line 40
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_float_ball_setting:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 7

    .line 46
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 47
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->eP(Z)V

    .line 48
    const-class v0, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-static {v0}, Ldef/ec;->k(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    .line 50
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->switch_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbg:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    .line 51
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->switch_float_ball:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 52
    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$FloatBallSettingActivity$NvZT0LOd3F9Hig0MOKF2TcOkVQ8;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$FloatBallSettingActivity$NvZT0LOd3F9Hig0MOKF2TcOkVQ8;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbg:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-interface {v1, p0}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->dO(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setChecked(Z)V

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-interface {v0, p0}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->dQ(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbi:I

    .line 63
    :cond_0
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    .line 64
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbg:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->avd()Z

    move-result v2

    xor-int/2addr v2, p1

    invoke-static {v1, v0, v2}, Ldef/bhs;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;IZ)V

    .line 66
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->theme_colors_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbh:Landroid/widget/LinearLayout;

    .line 67
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$c;->float_ball_theme_colors:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 68
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 69
    new-instance v5, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    invoke-direct {v5, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    .line 71
    invoke-virtual {v5, v4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setPaintColor(I)V

    .line 72
    iget v6, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbi:I

    if-ne v4, v6, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v5, v4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setIsShowOut(Z)V

    .line 73
    invoke-virtual {v5, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v4, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbh:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 77
    :cond_2
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->preview_container:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    if-eqz v0, :cond_3

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-interface {v0, p0, p1}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->b(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbj:Landroid/view/View;

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbj:Landroid/view/View;

    if-eqz v0, :cond_3

    .line 81
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3e19999a    # 0.15f

    mul-float v0, v0, v1

    float-to-int v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 82
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 83
    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 82
    invoke-virtual {p1, v0, v2, v0, v1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbj:Landroid/view/View;

    iget v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbi:I

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->p(Landroid/view/View;I)V

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbj:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_3
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 93
    instance-of v0, p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    if-eqz v0, :cond_0

    .line 94
    check-cast p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    .line 95
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getPaintColor()I

    move-result p1

    .line 96
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbi:I

    if-eq v0, p1, :cond_0

    .line 97
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbi:I

    .line 98
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->aep()V

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    if-eqz v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    invoke-interface {v0, p0, p1}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->v(Landroid/content/Context;I)V

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbj:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 102
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbf:Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbj:Landroid/view/View;

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/FloatBallSettingActivity;->cbi:I

    invoke-interface {p1, v0, v1}, Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;->p(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
