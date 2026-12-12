.class public Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;
.super Landroid/widget/FrameLayout;
.source "BottomPage.java"

# interfaces
.implements Lcom/android/launcher3/w;


# static fields
.field public static clu:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Landroid/widget/ImageView;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ckw:I

.field private clB:I

.field private clC:Landroid/graphics/Canvas;

.field private clD:Landroid/graphics/Bitmap;

.field private clE:Landroid/graphics/Bitmap;

.field private clz:Landroid/widget/ImageView;

.field private crj:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

.field private crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field private paint:Landroid/graphics/Paint;

.field private translateY:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 40
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$1;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "alpha"

    invoke-direct {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clu:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 56
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3}, Landroid/graphics/Canvas;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clC:Landroid/graphics/Canvas;

    .line 57
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->paint:Landroid/graphics/Paint;

    .line 78
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)Landroid/graphics/Bitmap;
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getCurrentLauncherBackground()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/ViewGroup;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->n(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private ajf()V
    .locals 2

    const/4 v0, 0x4

    .line 176
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setVisibility(I)V

    .line 177
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->ajg()V

    .line 178
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 181
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private ajg()V
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clD:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clD:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 187
    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clD:Landroid/graphics/Bitmap;

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clE:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 190
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clE:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 191
    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clE:Landroid/graphics/Bitmap;

    :cond_1
    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)Landroid/widget/ImageView;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/ViewGroup;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->o(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private synthetic bk(Landroid/view/View;)V
    .locals 1

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->dB(Z)V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->ajf()V

    return-void
.end method

.method private getCurrentLauncherBackground()Landroid/graphics/Bitmap;
    .locals 9

    .line 196
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clB:I

    int-to-float v0, v0

    invoke-static {}, Ldef/bjp;->avq()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v6, v0

    .line 197
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->ckw:I

    int-to-float v0, v0

    invoke-static {}, Ldef/bjp;->avq()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v7, v0

    .line 198
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->ajg()V

    .line 199
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clD:Landroid/graphics/Bitmap;

    .line 203
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clE:Landroid/graphics/Bitmap;

    .line 208
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    .line 209
    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->getCurrentX()F

    move-result v8

    .line 211
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clC:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clE:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clD:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 216
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v5

    .line 211
    invoke-static/range {v1 .. v8}, Ldef/bjp;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/app/Activity;IIF)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic lambda$eze_JqJpydB4pYhW3biGkDVZrmw(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->bk(Landroid/view/View;)V

    return-void
.end method

.method private n(Landroid/view/ViewGroup;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 231
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    .line 232
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 233
    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->translateY:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 234
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 235
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 236
    invoke-virtual {v4, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    mul-int/lit8 v4, v1, 0x1e

    int-to-long v4, v4

    .line 237
    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0x96

    .line 238
    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v4, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$4;

    invoke-direct {v4, p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/View;)V

    .line 239
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 245
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private o(Landroid/view/ViewGroup;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 255
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 257
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 258
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/4 v4, 0x0

    .line 259
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->translateY:I

    int-to-float v4, v4

    .line 260
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    sub-int v4, v0, v1

    mul-int/lit8 v4, v4, 0xf

    int-to-long v4, v4

    .line 261
    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v4, 0x3c

    .line 262
    invoke-virtual {v3, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v4, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$5;

    invoke-direct {v4, p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$5;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/View;)V

    .line 263
    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    .line 269
    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method protected b(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    .line 82
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/a;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 85
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    .line 86
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 89
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    new-instance v4, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/-$$Lambda$BottomPage$eze_JqJpydB4pYhW3biGkDVZrmw;

    invoke-direct {v4, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/-$$Lambda$BottomPage$eze_JqJpydB4pYhW3biGkDVZrmw;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    invoke-virtual {p0, v3, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    invoke-direct {v1, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crj:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    .line 95
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    sget p2, Lcom/android/launcher3/ba$g;->bottom_panel_height:I

    .line 97
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    invoke-direct {p1, v2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0x51

    .line 98
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 99
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crj:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getPresenter()Ldef/ayv;

    move-result-object p2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p2, v1}, Ldef/ayv;->a(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    .line 100
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crj:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    invoke-virtual {p0, p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 103
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->paint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p2, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 p1, 0x0

    .line 106
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setAlpha(F)V

    .line 108
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clB:I

    .line 109
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->ckw:I

    .line 111
    sget p1, Lcom/android/launcher3/ba$g;->bottom_panel_translate_y:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->translateY:I

    return-void
.end method

.method public dJ(Z)Landroid/animation/Animator;
    .locals 6

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 117
    :goto_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    sget-object v3, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clu:Landroid/util/Property;

    const/4 v4, 0x2

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v2, v4, v5

    const/4 v2, 0x1

    aput v0, v4, v2

    invoke-static {v1, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    if-eqz p1, :cond_2

    .line 120
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V

    invoke-virtual {v0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_2

    .line 142
    :cond_2
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$3;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$3;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V

    invoke-virtual {v0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :goto_2
    return-object v0
.end method

.method public dT(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 164
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getCurrentLauncherBackground()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 165
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 166
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 167
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 168
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_0

    .line 170
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method public getBlurBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getBlurView()Landroid/view/View;
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->clz:Landroid/widget/ImageView;

    return-object v0
.end method

.method public setChildVisibility(I)V
    .locals 4

    .line 305
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crj:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crj:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    .line 306
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 310
    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 312
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 313
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setInsets(Landroid/graphics/Rect;)V
    .locals 2

    .line 289
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 291
    iget v1, p1, Landroid/graphics/Rect;->left:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    const/4 v1, 0x0

    .line 292
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 293
    iget v1, p1, Landroid/graphics/Rect;->right:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 295
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->crj:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iput p1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 296
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
