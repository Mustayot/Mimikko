.class public Lcom/mimikko/user/function/skin/CustomSkinActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "CustomSkinActivity.java"

# interfaces
.implements Lcom/mimikko/user/function/skin/a$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/skin/b;",
        ">;",
        "Lcom/mimikko/user/function/skin/a$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/skin/custom"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CustomSkinActivity"


# instance fields
.field private dtd:Landroid/widget/SeekBar;

.field private dte:Landroid/widget/SeekBar;

.field private dtf:Landroid/widget/ImageView;

.field private dtg:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;

.field private dth:Landroid/widget/LinearLayout;

.field private dti:Landroid/widget/HorizontalScrollView;

.field private dtj:Landroid/widget/ProgressBar;

.field dtk:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private themeColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->themeColor:I

    .line 55
    new-instance v0, Lcom/mimikko/user/function/skin/CustomSkinActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity$1;-><init>(Lcom/mimikko/user/function/skin/CustomSkinActivity;)V

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtk:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/skin/CustomSkinActivity;)Landroid/widget/SeekBar;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtd:Landroid/widget/SeekBar;

    return-object p0
.end method

.method private synthetic acc()V
    .locals 0

    .line 108
    invoke-static {p0}, Ldef/blp;->ap(Landroid/app/Activity;)V

    return-void
.end method

.method private ahA()V
    .locals 4

    .line 229
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$c;->ThemeColors:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 230
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 231
    new-instance v2, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;-><init>(Landroid/content/Context;)V

    .line 234
    invoke-virtual {v2, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    aget-object v3, v0, v1

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setPaintColor(I)V

    .line 236
    iget-object v3, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dth:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/skin/CustomSkinActivity;)Landroid/widget/SeekBar;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dte:Landroid/widget/SeekBar;

    return-object p0
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 127
    iget-object p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/skin/b;

    invoke-virtual {p1}, Lcom/mimikko/user/function/skin/b;->aBV()V

    return-void
.end method

.method private c(Landroid/widget/SeekBar;I)V
    .locals 3

    .line 87
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$f;->switchBarBackgroundOff_custom:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/4 v0, 0x1

    .line 89
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method private synthetic cI(Landroid/view/View;)V
    .locals 0

    .line 118
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->aBO()V

    return-void
.end method

.method public static synthetic lambda$PlZKGrfp88_yy0lhZV0wmmOxyEE(Lcom/mimikko/user/function/skin/CustomSkinActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->acc()V

    return-void
.end method

.method public static synthetic lambda$VIiR-VEVvpyEHopeBEAwbSxtmx8(Lcom/mimikko/user/function/skin/CustomSkinActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$h3netIJshG7wOjquGXrfyEH_C_A(Lcom/mimikko/user/function/skin/CustomSkinActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->cI(Landroid/view/View;)V

    return-void
.end method

.method private v(IZ)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 255
    :goto_0
    iget-object v2, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dth:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 256
    iget-object v2, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dth:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 257
    instance-of v3, v2, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    if-eqz v3, :cond_1

    .line 258
    check-cast v2, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    .line 259
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getPaintColor()I

    move-result v3

    if-ne p1, v3, :cond_0

    .line 260
    iget-object v3, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtf:Landroid/widget/ImageView;

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    const/4 v3, 0x1

    .line 261
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setIsShowOut(Z)V

    .line 262
    iput p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->themeColor:I

    if-eqz p2, :cond_1

    .line 264
    iget-object v3, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dti:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v3, v2, v0}, Landroid/widget/HorizontalScrollView;->scrollTo(II)V

    goto :goto_1

    .line 267
    :cond_0
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setIsShowOut(Z)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method protected aBN()Lcom/mimikko/user/function/skin/b;
    .locals 1

    .line 94
    new-instance v0, Lcom/mimikko/user/function/skin/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/skin/b;-><init>()V

    return-object v0
.end method

.method public aBO()V
    .locals 7

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 155
    invoke-static {p0, v0}, Lcom/mimikko/common/utils/e;->checkPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 156
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtg:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    move-object v2, v0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :goto_1
    if-nez v2, :cond_1

    return-void

    .line 161
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->cYO:Ldef/bih;

    move-object v1, v0

    check-cast v1, Lcom/mimikko/user/function/skin/b;

    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtd:Landroid/widget/SeekBar;

    .line 162
    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v3

    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dte:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v4

    iget v5, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->themeColor:I

    const/4 v6, 0x1

    .line 161
    invoke-virtual/range {v1 .. v6}, Lcom/mimikko/user/function/skin/b;->a(Landroid/graphics/Bitmap;IIIZ)V

    goto :goto_2

    .line 165
    :cond_2
    sget v0, Lcom/mimikko/user/b$q;->msg_need_premission:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->fB(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public aBP()I
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtd:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    return v0
.end method

.method public aBQ()I
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dte:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    return v0
.end method

.method public aBR()V
    .locals 2

    .line 283
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtg:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public aBS()V
    .locals 2

    .line 289
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtj:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtj:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public aBT()Z
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtj:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aBU()V
    .locals 2

    .line 302
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtj:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    .line 303
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtj:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public abY()V
    .locals 2

    .line 99
    sget v0, Lcom/mimikko/user/b$i;->iv_bg:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtg:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;

    .line 100
    sget v0, Lcom/mimikko/user/b$i;->iv_change:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtf:Landroid/widget/ImageView;

    .line 101
    sget v0, Lcom/mimikko/user/b$i;->sb_alpha:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtd:Landroid/widget/SeekBar;

    .line 102
    sget v0, Lcom/mimikko/user/b$i;->sb_fuzzy:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dte:Landroid/widget/SeekBar;

    .line 103
    sget v0, Lcom/mimikko/user/b$i;->ll_theme_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dth:Landroid/widget/LinearLayout;

    .line 104
    sget v0, Lcom/mimikko/user/b$i;->hori_scroll:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dti:Landroid/widget/HorizontalScrollView;

    .line 105
    sget v0, Lcom/mimikko/user/b$i;->pb_loading:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtj:Landroid/widget/ProgressBar;

    .line 107
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$CustomSkinActivity$PlZKGrfp88_yy0lhZV0wmmOxyEE;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$CustomSkinActivity$PlZKGrfp88_yy0lhZV0wmmOxyEE;-><init>(Lcom/mimikko/user/function/skin/CustomSkinActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 2

    .line 114
    invoke-direct {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->ahA()V

    const/4 v0, 0x1

    .line 116
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->eP(Z)V

    .line 118
    sget v0, Lcom/mimikko/user/b$q;->skin_menu_text:I

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$CustomSkinActivity$h3netIJshG7wOjquGXrfyEH_C_A;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$CustomSkinActivity$h3netIJshG7wOjquGXrfyEH_C_A;-><init>(Lcom/mimikko/user/function/skin/CustomSkinActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->b(ILandroid/view/View$OnClickListener;)V

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 121
    invoke-static {p0, v0}, Lcom/mimikko/common/utils/e;->g(Landroid/app/Activity;Ljava/lang/String;)Z

    return-void
.end method

.method public acf()V
    .locals 2

    .line 127
    sget v0, Lcom/mimikko/user/b$i;->btn_change_bg:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$CustomSkinActivity$VIiR-VEVvpyEHopeBEAwbSxtmx8;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$CustomSkinActivity$VIiR-VEVvpyEHopeBEAwbSxtmx8;-><init>(Lcom/mimikko/user/function/skin/CustomSkinActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 129
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtd:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtk:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 130
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dte:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtk:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 132
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/skin/b;

    invoke-virtual {v0}, Lcom/mimikko/user/function/skin/b;->init()V

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 33
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->aBN()Lcom/mimikko/user/function/skin/b;

    move-result-object v0

    return-object v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 77
    sget v0, Lcom/mimikko/user/b$l;->activity_custom_skin:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 82
    iget-object p2, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtd:Landroid/widget/SeekBar;

    invoke-direct {p0, p2, p1}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->c(Landroid/widget/SeekBar;I)V

    .line 83
    iget-object p2, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dte:Landroid/widget/SeekBar;

    invoke-direct {p0, p2, p1}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->c(Landroid/widget/SeekBar;I)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 275
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_0

    if-eqz p3, :cond_0

    .line 277
    iget-object p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->cYO:Ldef/bih;

    check-cast p1, Lcom/mimikko/user/function/skin/b;

    invoke-virtual {p1, p3}, Lcom/mimikko/user/function/skin/b;->u(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 137
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onBackPressed()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 146
    instance-of v0, p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    if-eqz v0, :cond_0

    .line 148
    check-cast p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;

    .line 150
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getPaintColor()I

    move-result p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->v(IZ)V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 309
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    .line 310
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->aBU()V

    return-void
.end method

.method public onFinish()V
    .locals 0

    .line 193
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->finish()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 243
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 245
    iget p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->themeColor:I

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/mimikko/user/function/skin/CustomSkinActivity;->v(IZ)V

    :cond_0
    return-void
.end method

.method public ph(I)V
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtd:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method public pi(I)V
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dte:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method public pj(I)V
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtg:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;

    add-int/lit8 p1, p1, 0x33

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->setBackgroundAlpha(I)V

    return-void
.end method

.method public pk(I)V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->cYO:Ldef/bih;

    check-cast v0, Lcom/mimikko/user/function/skin/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/skin/b;->pl(I)V

    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->dtg:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setThemeColor(I)V
    .locals 0

    .line 182
    iput p1, p0, Lcom/mimikko/user/function/skin/CustomSkinActivity;->themeColor:I

    return-void
.end method
