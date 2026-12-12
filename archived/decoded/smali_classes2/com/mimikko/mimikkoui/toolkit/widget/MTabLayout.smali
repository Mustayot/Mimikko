.class public Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;
.super Landroid/widget/HorizontalScrollView;
.source "MTabLayout.java"


# annotations
.annotation runtime Landroid/support/v4/view/ViewPager$DecorView;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$d;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$j;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$g;,
        Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$b;
    }
.end annotation


# static fields
.field private static final ANIMATION_DURATION:I = 0x12c

.field static final DEFAULT_GAP_TEXT_ICON:I = 0x8

.field private static final DEFAULT_HEIGHT:I = 0x30

.field private static final DEFAULT_HEIGHT_WITH_TEXT_ICON:I = 0x48

.field static final FIXED_WRAP_GUTTER_MIN:I = 0x10

.field public static final GRAVITY_CENTER:I = 0x1

.field public static final GRAVITY_FILL:I = 0x0

.field private static final INVALID_WIDTH:I = -0x1

.field public static final MODE_FIXED:I = 0x1

.field public static final MODE_SCROLLABLE:I = 0x0

.field private static final TAB_MIN_WIDTH_MARGIN:I = 0x38

.field static final cTQ:I = 0x18

.field private static final cTR:I = 0x18

.field private static final cTS:Landroid/support/v4/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/Pools$Pool<",
            "Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field bYc:Landroid/support/v4/view/ViewPager;

.field private cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

.field private final cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

.field cTV:I

.field cTW:I

.field cTX:I

.field cTY:I

.field cTZ:I

.field cUa:Landroid/content/res/ColorStateList;

.field cUb:F

.field cUc:F

.field final cUd:I

.field cUe:I

.field private final cUf:I

.field private final cUg:I

.field private cUh:I

.field private cUi:I

.field private cUj:I

.field private cUk:I

.field cUl:I

.field private cUm:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

.field private final cUn:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;",
            ">;"
        }
    .end annotation
.end field

.field private cUo:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

.field private cUp:Landroid/animation/ValueAnimator;

.field private cUq:Landroid/support/v4/view/PagerAdapter;

.field private cUr:Landroid/database/DataSetObserver;

.field private cUs:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

.field private cUt:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

.field private cUu:Z

.field private cUv:I

.field private final cUw:Landroid/support/v4/util/Pools$Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/Pools$Pool<",
            "Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;",
            ">;"
        }
    .end annotation
.end field

.field mMode:I

.field private final mTabs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 158
    new-instance v0, Landroid/support/v4/util/Pools$SynchronizedPool;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/support/v4/util/Pools$SynchronizedPool;-><init>(I)V

    sput-object v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTS:Landroid/support/v4/util/Pools$Pool;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 291
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 295
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5

    .line 299
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    const v0, 0x7fffffff

    .line 258
    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUe:I

    .line 273
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    .line 288
    new-instance v0, Landroid/support/v4/util/Pools$SimplePool;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Landroid/support/v4/util/Pools$SimplePool;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUw:Landroid/support/v4/util/Pools$Pool;

    .line 301
    invoke-static {p1}, Ldef/bgo;->checkAppCompatTheme(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 304
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setHorizontalScrollBarEnabled(Z)V

    .line 307
    new-instance v1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    .line 308
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-super {p0, v1, v0, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 311
    sget-object v1, Ldef/bfp$m;->MTabLayout:[I

    sget v2, Ldef/bfp$l;->MTabLayoutStyle:I

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 314
    iget-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    sget v1, Ldef/bfp$m;->MTabLayout_mt_tabIndicatorHeight:I

    .line 315
    invoke-virtual {p2, v1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    .line 314
    invoke-virtual {p3, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setSelectedIndicatorHeight(I)V

    .line 316
    iget-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    sget v1, Ldef/bfp$m;->MTabLayout_mt_tabIndicatorColor:I

    invoke-virtual {p2, v1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {p3, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setSelectedIndicatorColor(I)V

    .line 317
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabIndicatorPadding:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUj:I

    .line 318
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabIndicatorWidth:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUk:I

    .line 321
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabPadding:I

    .line 322
    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTY:I

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTX:I

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTW:I

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTV:I

    .line 323
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabPaddingStart:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTV:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTV:I

    .line 325
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabPaddingTop:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTW:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTW:I

    .line 327
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabPaddingEnd:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTX:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTX:I

    .line 329
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabPaddingBottom:I

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTY:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTY:I

    .line 332
    sget p3, Ldef/bfp$m;->MTabLayout_mt_tabTextAppearance:I

    sget v1, Ldef/bfp$l;->MTabTextAppearance:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTZ:I

    .line 336
    iget p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTZ:I

    sget-object v1, Landroid/support/v7/appcompat/R$styleable;->TextAppearance:[I

    invoke-virtual {p1, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 339
    :try_start_0
    sget p3, Landroid/support/v7/appcompat/R$styleable;->TextAppearance_android_textSize:I

    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUb:F

    .line 341
    sget p3, Landroid/support/v7/appcompat/R$styleable;->TextAppearance_android_textColor:I

    invoke-virtual {p1, p3}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    iput-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUa:Landroid/content/res/ColorStateList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 346
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabTextSize:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 347
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabTextSize:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUb:F

    .line 350
    :cond_0
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 352
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUa:Landroid/content/res/ColorStateList;

    .line 355
    :cond_1
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabSelectedTextColor:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 359
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabSelectedTextColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 360
    iget-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUa:Landroid/content/res/ColorStateList;

    invoke-virtual {p3}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p3

    invoke-static {p3, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUa:Landroid/content/res/ColorStateList;

    .line 363
    :cond_2
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabMinWidth:I

    invoke-virtual {p2, p1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUf:I

    .line 365
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabMaxWidth:I

    invoke-virtual {p2, p1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUg:I

    .line 367
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabBackground:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUd:I

    .line 368
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabContentStart:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUi:I

    .line 369
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabMode:I

    const/4 p3, 0x1

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    .line 370
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabGravity:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUl:I

    .line 372
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getResources()Landroid/content/res/Resources;

    .line 373
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabTextMultiLineSize:I

    iget p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUc:F

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUc:F

    .line 375
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabScrollableTabMinWidth:I

    iget p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUh:I

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUh:I

    .line 377
    sget p1, Ldef/bfp$m;->MTabLayout_mt_tabMinHeight:I

    const/16 p3, 0x30

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->dpToPx(I)I

    move-result p3

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUv:I

    .line 379
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 381
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->applyModeAndGravity()V

    return-void

    :catchall_0
    move-exception p2

    .line 344
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 345
    throw p2
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)I
    .locals 0

    .line 145
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUj:I

    return p0
.end method

.method private a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 499
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->aul()Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object v0

    .line 500
    iget-object v1, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->mText:Ljava/lang/CharSequence;

    if-eqz v1, :cond_0

    .line 501
    iget-object v1, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->mText:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->q(Ljava/lang/CharSequence;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    .line 503
    :cond_0
    iget-object v1, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->mIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 504
    iget-object v1, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->mIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->F(Landroid/graphics/drawable/Drawable;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    .line 506
    :cond_1
    iget v1, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->cTP:I

    if-eqz v1, :cond_2

    .line 507
    iget v1, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->cTP:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->nZ(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    .line 509
    :cond_2
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 510
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->r(Ljava/lang/CharSequence;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    .line 512
    :cond_3
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    return-void
.end method

.method private addViewInternal(Landroid/view/View;)V
    .locals 1

    .line 987
    instance-of v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;

    if-eqz v0, :cond_0

    .line 988
    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabItem;)V

    return-void

    .line 990
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Only TabItem instances can be added to MTabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private animateToTab(I)V
    .locals 6

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 1087
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->isLaidOut(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    .line 1088
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->childrenNeedLayout()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1095
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getScrollX()I

    move-result v0

    .line 1096
    invoke-direct {p0, p1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->calculateScrollXForTab(IF)I

    move-result v2

    if-eq v0, v2, :cond_2

    .line 1099
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->ensureScrollAnimator()V

    .line 1101
    iget-object v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    const/4 v4, 0x2

    new-array v4, v4, [I

    const/4 v5, 0x0

    aput v0, v4, v5

    aput v2, v4, v1

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    .line 1102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1106
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    const/16 v1, 0x12c

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->animateIndicatorToPosition(II)V

    return-void

    .line 1091
    :cond_3
    :goto_0
    invoke-virtual {p0, p1, v2, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setScrollPosition(IFZ)V

    return-void
.end method

.method private applyModeAndGravity()V
    .locals 3

    .line 1215
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1217
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUi:I

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTV:I

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1219
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-static {v2, v0, v1, v1, v1}, Landroid/support/v4/view/ViewCompat;->setPaddingRelative(Landroid/view/View;IIII)V

    .line 1221
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 1223
    :pswitch_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setGravity(I)V

    goto :goto_1

    .line 1226
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    const v2, 0x800003

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setGravity(I)V

    .line 1230
    :goto_1
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->updateTabViews(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)I
    .locals 0

    .line 145
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUk:I

    return p0
.end method

.method private b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;I)V
    .locals 1

    .line 952
    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->setPosition(I)V

    .line 953
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 955
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_0
    add-int/lit8 p2, p2, 0x1

    if-ge p2, p1, :cond_0

    .line 957
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->setPosition(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private c(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 941
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUw:Landroid/support/v4/util/Pools$Pool;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUw:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {v0}, Landroid/support/v4/util/Pools$Pool;->acquire()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 943
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;Landroid/content/Context;)V

    .line 945
    :cond_1
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;->l(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    const/4 p1, 0x1

    .line 946
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;->setFocusable(Z)V

    .line 947
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getTabMinWidth()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;->setMinimumWidth(I)V

    return-object v0
.end method

.method private calculateScrollXForTab(IF)I
    .locals 3

    .line 1193
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 1194
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    .line 1195
    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v2

    if-ge p1, v2, :cond_0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    .line 1196
    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 1198
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz p1, :cond_2

    .line 1199
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 1202
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result p1

    div-int/lit8 v0, v2, 0x2

    add-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    add-int/2addr v2, v1

    int-to-float v0, v2

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    mul-float v0, v0, p2

    float-to-int p2, v0

    .line 1206
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    if-nez v0, :cond_3

    add-int/2addr p1, p2

    goto :goto_2

    :cond_3
    sub-int/2addr p1, p2

    :goto_2
    return p1

    :cond_4
    return v1
.end method

.method private static createColorStateList(II)Landroid/content/res/ColorStateList;
    .locals 4

    const/4 v0, 0x2

    .line 2066
    new-array v1, v0, [[I

    .line 2067
    new-array v0, v0, [I

    .line 2070
    sget-object v2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->SELECTED_STATE_SET:[I

    const/4 v3, 0x0

    aput-object v2, v1, v3

    aput p1, v0, v3

    .line 2075
    sget-object p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->EMPTY_STATE_SET:[I

    const/4 v2, 0x1

    aput-object p1, v1, v2

    aput p0, v0, v2

    .line 2079
    new-instance p0, Landroid/content/res/ColorStateList;

    invoke-direct {p0, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p0
.end method

.method private createLayoutParamsForTabs()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 995
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 997
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V

    return-object v0
.end method

.method private d(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 3

    .line 962
    iget-object v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    .line 963
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result p1

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->createLayoutParamsForTabs()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, p1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private ensureScrollAnimator()V
    .locals 3

    .line 1110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    .line 1111
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    .line 1112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    sget-object v1, Ldef/bgn;->cSQ:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1114
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$1;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_0
    return-void
.end method

.method private f(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 1176
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;->i(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private g(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 1182
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;->j(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getDefaultHeight()I
    .locals 5

    .line 2084
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 2085
    iget-object v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    if-eqz v3, :cond_0

    .line 2086
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    const/16 v0, 0x48

    .line 2091
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->dpToPx(I)I

    move-result v0

    goto :goto_2

    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUv:I

    :goto_2
    return v0
.end method

.method private getScrollPosition()F
    .locals 1

    .line 445
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getIndicatorPosition()F

    move-result v0

    return v0
.end method

.method private getTabMinWidth()I
    .locals 2

    .line 2095
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUf:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 2097
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUf:I

    return v0

    .line 2100
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUh:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getTabScrollRange()I
    .locals 2

    .line 891
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    .line 892
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 891
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private h(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1187
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 1188
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;->k(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private removeTabViewAt(I)V
    .locals 2

    .line 1073
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    .line 1074
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->removeViewAt(I)V

    if-eqz v0, :cond_0

    .line 1076
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;->reset()V

    .line 1077
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUw:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {p1, v0}, Landroid/support/v4/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    .line 1079
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->requestLayout()V

    return-void
.end method

.method private setSelectedTabView(I)V
    .locals 5

    .line 1129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 1132
    iget-object v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-ne v2, p1, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 1133
    :goto_1
    invoke-virtual {v3, v4}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setupWithViewPager(Landroid/support/v4/view/ViewPager;ZZ)V
    .locals 2
    .param p1    # Landroid/support/v4/view/ViewPager;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 791
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    if-eqz v0, :cond_1

    .line 793
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUs:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

    if-eqz v0, :cond_0

    .line 794
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUs:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->removeOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 796
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUt:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

    if-eqz v0, :cond_1

    .line 797
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUt:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->removeOnAdapterChangeListener(Landroid/support/v4/view/ViewPager$OnAdapterChangeListener;)V

    .line 801
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUo:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 803
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUo:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;)V

    .line 804
    iput-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUo:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    :cond_2
    if-eqz p1, :cond_6

    .line 808
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    .line 811
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUs:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

    if-nez v0, :cond_3

    .line 812
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUs:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

    .line 814
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUs:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;->reset()V

    .line 815
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUs:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$h;

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 818
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$j;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$j;-><init>(Landroid/support/v4/view/ViewPager;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUo:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    .line 819
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUo:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;)V

    .line 821
    invoke-virtual {p1}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 825
    invoke-virtual {p0, v0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setPagerAdapter(Landroid/support/v4/view/PagerAdapter;Z)V

    .line 829
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUt:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

    if-nez v0, :cond_5

    .line 830
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUt:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

    .line 832
    :cond_5
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUt:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;->setAutoRefresh(Z)V

    .line 833
    iget-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUt:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$a;

    invoke-virtual {p1, p2}, Landroid/support/v4/view/ViewPager;->addOnAdapterChangeListener(Landroid/support/v4/view/ViewPager$OnAdapterChangeListener;)V

    .line 836
    invoke-virtual {p1}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setScrollPosition(IFZ)V

    goto :goto_0

    .line 840
    :cond_6
    iput-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    const/4 p1, 0x0

    .line 841
    invoke-virtual {p0, v1, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setPagerAdapter(Landroid/support/v4/view/PagerAdapter;Z)V

    .line 844
    :goto_0
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUu:Z

    return-void
.end method

.method private updateAllTabs()V
    .locals 3

    .line 935
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 936
    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->updateView()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 2

    .line 1002
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUl:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 1003
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1004
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    .line 1006
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/4 v0, 0x0

    .line 1007
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    :goto_0
    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 544
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 545
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 455
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;Z)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;I)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 466
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;IZ)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;IZ)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 487
    iget-object v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-ne v0, p0, :cond_1

    .line 490
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;I)V

    .line 491
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->d(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    if-eqz p3, :cond_0

    .line 494
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->select()V

    :cond_0
    return-void

    .line 488
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Tab belongs to a different MTabLayout."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;Z)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 476
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;IZ)V

    return-void
.end method

.method public addView(Landroid/view/View;)V
    .locals 0

    .line 968
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .locals 0

    .line 973
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 983
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 978
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->addViewInternal(Landroid/view/View;)V

    return-void
.end method

.method public aul()Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 575
    sget-object v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTS:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {v0}, Landroid/support/v4/util/Pools$Pool;->acquire()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    if-nez v0, :cond_0

    .line 577
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;-><init>()V

    .line 579
    :cond_0
    iput-object p0, v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    .line 580
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->c(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    move-result-object v1

    iput-object v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    return-object v0
.end method

.method public b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 556
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 1

    .line 617
    iget-object v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-ne v0, p0, :cond_0

    .line 621
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->removeTabAt(I)V

    return-void

    .line 618
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab does not belong to this MTabLayout."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;Z)V
    .locals 4

    .line 1143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    if-ne v0, p1, :cond_0

    if-eqz v0, :cond_6

    .line 1147
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->h(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    .line 1148
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->animateToTab(I)V

    goto :goto_2

    :cond_0
    const/4 v1, -0x1

    if-eqz p1, :cond_1

    .line 1151
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result v2

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_0
    if-eqz p2, :cond_4

    if-eqz v0, :cond_2

    .line 1153
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result p2

    if-ne p2, v1, :cond_3

    :cond_2
    if-eq v2, v1, :cond_3

    const/4 p2, 0x0

    const/4 v3, 0x1

    .line 1156
    invoke-virtual {p0, v2, p2, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setScrollPosition(IFZ)V

    goto :goto_1

    .line 1158
    :cond_3
    invoke-direct {p0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->animateToTab(I)V

    :goto_1
    if-eq v2, v1, :cond_4

    .line 1161
    invoke-direct {p0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setSelectedTabView(I)V

    :cond_4
    if-eqz v0, :cond_5

    .line 1165
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->g(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    .line 1167
    :cond_5
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    if-eqz p1, :cond_6

    .line 1169
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->f(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public clearOnTabSelectedListeners()V
    .locals 1

    .line 563
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUn:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method dpToPx(I)I
    .locals 1

    .line 1012
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method e(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V
    .locals 1

    const/4 v0, 0x1

    .line 1139
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;Z)V

    return-void
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0

    .line 144
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 0

    .line 2109
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object p1

    return-object p1
.end method

.method public getSelectedTabPosition()I
    .locals 1

    .line 607
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public getTabCount()I
    .locals 1

    .line 590
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getTabGravity()I
    .locals 1

    .line 722
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUl:I

    return v0
.end method

.method getTabMaxWidth()I
    .locals 1

    .line 2113
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUe:I

    return v0
.end method

.method public getTabMode()I
    .locals 1

    .line 698
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    return v0
.end method

.method public getTabTextColors()Landroid/content/res/ColorStateList;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 742
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUa:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public nY(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    if-ltz p1, :cond_1

    .line 598
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getTabCount()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 865
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onAttachedToWindow()V

    .line 867
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    if-nez v0, :cond_0

    .line 870
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 871
    instance-of v1, v0, Landroid/support/v4/view/ViewPager;

    if-eqz v1, :cond_0

    .line 874
    check-cast v0, Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;ZZ)V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 881
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onDetachedFromWindow()V

    .line 883
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUu:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 885
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;)V

    const/4 v0, 0x0

    .line 886
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUu:Z

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 1019
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getDefaultHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    .line 1020
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, -0x80000000

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v1, v2, :cond_1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1027
    :cond_0
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    goto :goto_0

    .line 1023
    :cond_1
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 1022
    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1031
    :goto_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 1032
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    if-eqz v1, :cond_3

    .line 1035
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUg:I

    if-lez v1, :cond_2

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUg:I

    goto :goto_1

    :cond_2
    const/16 v1, 0x38

    .line 1037
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->dpToPx(I)I

    move-result v1

    sub-int/2addr v0, v1

    :goto_1
    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUe:I

    .line 1041
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->onMeasure(II)V

    .line 1043
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getChildCount()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    const/4 p1, 0x0

    .line 1046
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1049
    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    packed-switch v2, :pswitch_data_0

    goto :goto_3

    .line 1057
    :pswitch_0
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getMeasuredWidth()I

    move-result v4

    if-eq v2, v4, :cond_4

    :goto_2
    const/4 p1, 0x1

    goto :goto_3

    .line 1053
    :pswitch_1
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getMeasuredWidth()I

    move-result v4

    if-ge v2, v4, :cond_4

    goto :goto_2

    :cond_4
    :goto_3
    if-eqz p1, :cond_5

    .line 1063
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getPaddingTop()I

    move-result p1

    .line 1064
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getPaddingBottom()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1063
    invoke-static {p2, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getChildMeasureSpec(III)I

    move-result p1

    .line 1066
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getMeasuredWidth()I

    move-result p2

    .line 1065
    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 1067
    invoke-virtual {v1, p2, p1}, Landroid/view/View;->measure(II)V

    :cond_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method populateFromPagerAdapter()V
    .locals 5

    .line 916
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->removeAllTabs()V

    .line 918
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUq:Landroid/support/v4/view/PagerAdapter;

    if-eqz v0, :cond_1

    .line 919
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUq:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 921
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->aul()Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object v3

    iget-object v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUq:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v4, v2}, Landroid/support/v4/view/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->q(Ljava/lang/CharSequence;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object v3

    invoke-virtual {p0, v3, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 925
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    if-eqz v1, :cond_1

    if-lez v0, :cond_1

    .line 926
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    .line 927
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getSelectedTabPosition()I

    move-result v1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getTabCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 928
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->nY(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->e(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    :cond_1
    return-void
.end method

.method public removeAllTabs()V
    .locals 3

    .line 655
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 656
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->removeTabViewAt(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 659
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 660
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    .line 661
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 662
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->reset()V

    .line 663
    sget-object v2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTS:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {v2, v1}, Landroid/support/v4/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 666
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    return-void
.end method

.method public removeTabAt(I)V
    .locals 5

    .line 631
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTT:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->getPosition()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 632
    :goto_0
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->removeTabViewAt(I)V

    .line 634
    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    if-eqz v2, :cond_1

    .line 636
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->reset()V

    .line 637
    sget-object v3, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTS:Landroid/support/v4/util/Pools$Pool;

    invoke-interface {v3, v2}, Landroid/support/v4/util/Pools$Pool;->release(Ljava/lang/Object;)Z

    .line 640
    :cond_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, p1

    :goto_1
    if-ge v3, v2, :cond_2

    .line 642
    iget-object v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    invoke-virtual {v4, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->setPosition(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    if-ne v0, p1, :cond_4

    .line 646
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mTabs:Ljava/util/ArrayList;

    add-int/lit8 p1, p1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    :goto_2
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->e(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    :cond_4
    return-void
.end method

.method public setOnTabSelectedListener(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 523
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUm:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    if-eqz v0, :cond_0

    .line 524
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUm:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->b(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;)V

    .line 528
    :cond_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUm:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;

    if-eqz p1, :cond_1

    .line 530
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->a(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$c;)V

    :cond_1
    return-void
.end method

.method setPagerAdapter(Landroid/support/v4/view/PagerAdapter;Z)V
    .locals 2
    .param p1    # Landroid/support/v4/view/PagerAdapter;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 896
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUq:Landroid/support/v4/view/PagerAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUr:Landroid/database/DataSetObserver;

    if-eqz v0, :cond_0

    .line 898
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUq:Landroid/support/v4/view/PagerAdapter;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUr:Landroid/database/DataSetObserver;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/PagerAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 901
    :cond_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUq:Landroid/support/v4/view/PagerAdapter;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 905
    iget-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUr:Landroid/database/DataSetObserver;

    if-nez p2, :cond_1

    .line 906
    new-instance p2, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$d;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$d;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUr:Landroid/database/DataSetObserver;

    .line 908
    :cond_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUr:Landroid/database/DataSetObserver;

    invoke-virtual {p1, p2}, Landroid/support/v4/view/PagerAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 912
    :cond_2
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->populateFromPagerAdapter()V

    return-void
.end method

.method setScrollAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 1124
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->ensureScrollAnimator()V

    .line 1125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public setScrollPosition(IFZ)V
    .locals 1

    const/4 v0, 0x1

    .line 417
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setScrollPosition(IFZZ)V

    return-void
.end method

.method setScrollPosition(IFZZ)V
    .locals 2

    int-to-float v0, p1

    add-float/2addr v0, p2

    .line 422
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-ltz v0, :cond_4

    .line 423
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p4, :cond_1

    .line 429
    iget-object p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {p4, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setIndicatorPositionFromTabPosition(IF)V

    .line 433
    :cond_1
    iget-object p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    if-eqz p4, :cond_2

    iget-object p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p4

    if-eqz p4, :cond_2

    .line 434
    iget-object p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUp:Landroid/animation/ValueAnimator;

    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->cancel()V

    .line 436
    :cond_2
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->calculateScrollXForTab(IF)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->scrollTo(II)V

    if-eqz p3, :cond_3

    .line 440
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setSelectedTabView(I)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method public setSelectedTabIndicatorColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 392
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setSelectedIndicatorColor(I)V

    return-void
.end method

.method public setSelectedTabIndicatorHeight(I)V
    .locals 1

    .line 403
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->setSelectedIndicatorHeight(I)V

    return-void
.end method

.method public setTabGravity(I)V
    .locals 1

    .line 709
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUl:I

    if-eq v0, p1, :cond_0

    .line 710
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUl:I

    .line 711
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->applyModeAndGravity()V

    :cond_0
    return-void
.end method

.method public setTabMode(I)V
    .locals 1

    .line 685
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    if-eq p1, v0, :cond_0

    .line 686
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->mMode:I

    .line 687
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->applyModeAndGravity()V

    :cond_0
    return-void
.end method

.method public setTabTextColors(II)V
    .locals 0

    .line 752
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setTabTextColors(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setTabTextColors(Landroid/content/res/ColorStateList;)V
    .locals 1
    .param p1    # Landroid/content/res/ColorStateList;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 731
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUa:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_0

    .line 732
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cUa:Landroid/content/res/ColorStateList;

    .line 733
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->updateAllTabs()V

    :cond_0
    return-void
.end method

.method public setTabsFromPagerAdapter(Landroid/support/v4/view/PagerAdapter;)V
    .locals 1
    .param p1    # Landroid/support/v4/view/PagerAdapter;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 854
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setPagerAdapter(Landroid/support/v4/view/PagerAdapter;Z)V

    return-void
.end method

.method public setupWithViewPager(Landroid/support/v4/view/ViewPager;)V
    .locals 1
    .param p1    # Landroid/support/v4/view/ViewPager;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 764
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;Z)V

    return-void
.end method

.method public setupWithViewPager(Landroid/support/v4/view/ViewPager;Z)V
    .locals 1
    .param p1    # Landroid/support/v4/view/ViewPager;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 786
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;ZZ)V

    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 1

    .line 860
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getTabScrollRange()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method updateTabViews(Z)V
    .locals 3

    const/4 v0, 0x0

    .line 1234
    :goto_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1235
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->cTU:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$e;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1236
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getTabMinWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setMinimumWidth(I)V

    .line 1237
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V

    if-eqz p1, :cond_0

    .line 1239
    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
