.class public Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;
.super Landroid/view/ViewGroup;
.source "DrawerLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$b;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$a;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$f;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$d;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$e;,
        Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$g;
    }
.end annotation


# static fields
.field private static final ALLOW_EDGE_LOCK:Z = false

.field static final CAN_HIDE_DESCENDANTS:Z

.field private static final CHILDREN_DISALLOW_INTERCEPT:Z = true

.field private static final DEFAULT_SCRIM_COLOR:I = -0x67000000

.field private static final DRAWER_ELEVATION:I = 0xa

.field static final LAYOUT_ATTRS:[I

.field public static final LOCK_MODE_LOCKED_CLOSED:I = 0x1

.field public static final LOCK_MODE_LOCKED_OPEN:I = 0x2

.field public static final LOCK_MODE_UNDEFINED:I = 0x3

.field public static final LOCK_MODE_UNLOCKED:I = 0x0

.field private static final MIN_DRAWER_MARGIN:I = 0x40

.field private static final MIN_FLING_VELOCITY:I = 0x190

.field private static final PEEK_DELAY:I = 0xa0

.field private static final SET_DRAWER_SHADOW_FROM_ELEVATION:Z

.field public static final STATE_DRAGGING:I = 0x1

.field public static final STATE_IDLE:I = 0x0

.field public static final STATE_SETTLING:I = 0x2

.field private static final TAG:Ljava/lang/String; = "DrawerLayout"

.field private static final THEME_ATTRS:[I

.field private static final TOUCH_SLOP_SENSITIVITY:F = 1.0f


# instance fields
.field private final cuD:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$b;

.field private final cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

.field private final cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

.field private final cuG:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

.field private final cuH:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

.field private cuI:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private cuJ:I

.field private mChildrenCanceledTouch:Z

.field private mDisallowInterceptRequested:Z

.field private mDrawStatusBarBackground:Z

.field private mDrawerElevation:F

.field private mDrawerState:I

.field private mFirstLayout:Z

.field private mInLayout:Z

.field private mInitialMotionX:F

.field private mInitialMotionY:F

.field private mLastInsets:Ljava/lang/Object;

.field private mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;",
            ">;"
        }
    .end annotation
.end field

.field private mLockModeEnd:I

.field private mLockModeLeft:I

.field private mLockModeRight:I

.field private mLockModeStart:I

.field private mMinDrawerMargin:I

.field private final mNonDrawerViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mScrimColor:I

.field private mScrimOpacity:F

.field private mScrimPaint:Landroid/graphics/Paint;

.field private mShadowEnd:Landroid/graphics/drawable/Drawable;

.field private mShadowLeft:Landroid/graphics/drawable/Drawable;

.field private mShadowLeftResolved:Landroid/graphics/drawable/Drawable;

.field private mShadowRight:Landroid/graphics/drawable/Drawable;

.field private mShadowRightResolved:Landroid/graphics/drawable/Drawable;

.field private mShadowStart:Landroid/graphics/drawable/Drawable;

.field private mStatusBarBackground:Landroid/graphics/drawable/Drawable;

.field private mTitleLeft:Ljava/lang/CharSequence;

.field private mTitleRight:Ljava/lang/CharSequence;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    .line 101
    new-array v1, v0, [I

    const/4 v2, 0x0

    const v3, 0x1010434

    aput v3, v1, v2

    sput-object v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->THEME_ATTRS:[I

    .line 181
    new-array v1, v0, [I

    const v3, 0x10100b3

    aput v3, v1, v2

    sput-object v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->LAYOUT_ATTRS:[I

    .line 186
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x13

    if-lt v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sput-boolean v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->CAN_HIDE_DESCENDANTS:Z

    .line 189
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v1, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    sput-boolean v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->SET_DRAWER_SHADOW_FROM_ELEVATION:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 302
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 306
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 310
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 192
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$b;

    invoke-direct {p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$b;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuD:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$b;

    const/high16 p2, -0x67000000

    .line 198
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimColor:I

    .line 200
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimPaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    .line 208
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mFirstLayout:Z

    const/4 p3, 0x3

    .line 210
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeLeft:I

    .line 211
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeRight:I

    .line 212
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeStart:I

    .line 213
    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeEnd:I

    const/4 v0, 0x0

    .line 235
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    .line 236
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    .line 237
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    .line 238
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    const/high16 v1, 0x40000

    .line 311
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDescendantFocusability(I)V

    .line 312
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42800000    # 64.0f

    mul-float v2, v2, v1

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 313
    iput v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mMinDrawerMargin:I

    const/high16 v2, 0x43c80000    # 400.0f

    mul-float v2, v2, v1

    .line 316
    new-instance v3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-direct {v3, p0, p3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;I)V

    iput-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuG:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    .line 317
    new-instance p3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    const/4 v3, 0x5

    invoke-direct {p3, p0, v3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;I)V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuH:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    .line 319
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuG:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p0, v3, p3}, Lcom/mimikko/mimikkoui/launcher3/views/b;->a(Landroid/view/ViewGroup;FLcom/mimikko/mimikkoui/launcher3/views/b$a;)Lcom/mimikko/mimikkoui/launcher3/views/b;

    move-result-object p3

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    .line 320
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p3, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setEdgeTrackingEnabled(I)V

    .line 321
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p3, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setMinVelocity(F)V

    .line 322
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuG:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p3, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->a(Lcom/mimikko/mimikkoui/launcher3/views/b;)V

    .line 324
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuH:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-static {p0, v3, p3}, Lcom/mimikko/mimikkoui/launcher3/views/b;->a(Landroid/view/ViewGroup;FLcom/mimikko/mimikkoui/launcher3/views/b$a;)Lcom/mimikko/mimikkoui/launcher3/views/b;

    move-result-object p3

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    .line 325
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    const/4 v3, 0x2

    invoke-virtual {p3, v3}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setEdgeTrackingEnabled(I)V

    .line 326
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p3, v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setMinVelocity(F)V

    .line 327
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuH:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p3, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->a(Lcom/mimikko/mimikkoui/launcher3/views/b;)V

    .line 330
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setFocusableInTouchMode(Z)V

    .line 332
    invoke-static {p0, p2}, Landroid/support/v4/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V

    .line 335
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$a;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$a;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)V

    invoke-static {p0, p2}, Landroid/support/v4/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroid/support/v4/view/AccessibilityDelegateCompat;)V

    const/4 p2, 0x0

    .line 336
    invoke-static {p0, p2}, Landroid/support/v4/view/ViewGroupCompat;->setMotionEventSplittingEnabled(Landroid/view/ViewGroup;Z)V

    .line 337
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getFitsSystemWindows(Landroid/view/View;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 338
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt p3, v2, :cond_0

    .line 339
    new-instance p3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$1;

    invoke-direct {p3, p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)V

    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    const/16 p3, 0x500

    .line 348
    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setSystemUiVisibility(I)V

    .line 350
    sget-object p3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->THEME_ATTRS:[I

    invoke-virtual {p1, p3}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 352
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 354
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 355
    throw p2

    .line 357
    :cond_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    :cond_1
    :goto_0
    const/high16 p1, 0x41200000    # 10.0f

    mul-float v1, v1, p1

    .line 361
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerElevation:F

    .line 363
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mNonDrawerViews:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)I
    .locals 0

    .line 98
    iget p0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuJ:I

    return p0
.end method

.method static gravityToString(I)Ljava/lang/String;
    .locals 2

    and-int/lit8 v0, p0, 0x3

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const-string p0, "LEFT"

    return-object p0

    :cond_0
    and-int/lit8 v0, p0, 0x5

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    const-string p0, "RIGHT"

    return-object p0

    .line 964
    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hasOpaqueBackground(Landroid/view/View;)Z
    .locals 2

    .line 1277
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 1279
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result p0

    const/4 v1, -0x1

    if-ne p0, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :cond_1
    return v0
.end method

.method private hasPeekingDrawer()Z
    .locals 4

    .line 1790
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 1792
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 1793
    iget-boolean v3, v3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->isPeeking:Z

    if-eqz v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private hasVisibleDrawer()Z
    .locals 1

    .line 1860
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findVisibleDrawer()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static includeChildForAccessibility(Landroid/view/View;)Z
    .locals 2

    .line 2000
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getImportantForAccessibility(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 2002
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getImportantForAccessibility(Landroid/view/View;)I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private mirror(Landroid/graphics/drawable/Drawable;I)Z
    .locals 1

    if-eqz p1, :cond_1

    .line 1160
    invoke-static {p1}, Landroid/support/v4/graphics/drawable/DrawableCompat;->isAutoMirrored(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1164
    :cond_0
    invoke-static {p1, p2}, Landroid/support/v4/graphics/drawable/DrawableCompat;->setLayoutDirection(Landroid/graphics/drawable/Drawable;I)Z

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private resolveLeftShadow()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1118
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    if-nez v0, :cond_0

    .line 1121
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 1123
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mirror(Landroid/graphics/drawable/Drawable;I)Z

    .line 1124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    return-object v0

    .line 1127
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 1129
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mirror(Landroid/graphics/drawable/Drawable;I)Z

    .line 1130
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    return-object v0

    .line 1133
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method private resolveRightShadow()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1137
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    if-nez v0, :cond_0

    .line 1139
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 1141
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mirror(Landroid/graphics/drawable/Drawable;I)Z

    .line 1142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    return-object v0

    .line 1145
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 1147
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mirror(Landroid/graphics/drawable/Drawable;I)Z

    .line 1148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    return-object v0

    .line 1151
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method private resolveShadowDrawables()V
    .locals 1

    .line 1110
    sget-boolean v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->SET_DRAWER_SHADOW_FROM_ELEVATION:Z

    if-eqz v0, :cond_0

    return-void

    .line 1113
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->resolveLeftShadow()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeftResolved:Landroid/graphics/drawable/Drawable;

    .line 1114
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->resolveRightShadow()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRightResolved:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private updateChildrenImportantForAccessibility(Landroid/view/View;Z)V
    .locals 4

    .line 853
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 855
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-nez p2, :cond_0

    .line 856
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    if-eqz p2, :cond_2

    if-ne v2, p1, :cond_2

    :cond_1
    const/4 v3, 0x1

    .line 859
    invoke-static {v2, v3}, Landroid/support/v4/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V

    goto :goto_1

    :cond_2
    const/4 v3, 0x4

    .line 862
    invoke-static {v2, v3}, Landroid/support/v4/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-nez p1, :cond_0

    return-void

    .line 520
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    if-nez v0, :cond_1

    .line 521
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    .line 523
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addFocusables(Ljava/util/ArrayList;II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;II)V"
        }
    .end annotation

    .line 1826
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDescendantFocusability()I

    move-result v0

    const/high16 v1, 0x60000

    if-ne v0, v1, :cond_0

    return-void

    .line 1832
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 1835
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1836
    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1837
    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerOpen(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1839
    invoke-virtual {v4, p1, p2, p3}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    const/4 v3, 0x1

    goto :goto_1

    .line 1842
    :cond_1
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mNonDrawerViews:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-nez v3, :cond_5

    .line 1847
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mNonDrawerViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_2
    if-ge v1, v0, :cond_5

    .line 1849
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mNonDrawerViews:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 1850
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_4

    .line 1851
    invoke-virtual {v2, p1, p2, p3}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;II)V

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1856
    :cond_5
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mNonDrawerViews:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 1972
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1974
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findOpenDrawer()Landroid/view/View;

    move-result-object p2

    if-nez p2, :cond_1

    .line 1975
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 1983
    invoke-static {p1, p2}, Landroid/support/v4/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, 0x4

    .line 1978
    invoke-static {p1, p2}, Landroid/support/v4/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V

    .line 1989
    :goto_1
    sget-boolean p2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->CAN_HIDE_DESCENDANTS:Z

    if-nez p2, :cond_2

    .line 1990
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuD:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$b;

    invoke-static {p1, p2}, Landroid/support/v4/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroid/support/v4/view/AccessibilityDelegateCompat;)V

    :cond_2
    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-nez p1, :cond_0

    return-void

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    if-nez v0, :cond_1

    return-void

    .line 541
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method cancelChildViewTouch()V
    .locals 9

    .line 1876
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mChildrenCanceledTouch:Z

    if-nez v0, :cond_1

    .line 1877
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-wide v1, v3

    .line 1878
    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 1880
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 1882
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1884
    :cond_0
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    const/4 v0, 0x1

    .line 1885
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mChildrenCanceledTouch:Z

    :cond_1
    return-void
.end method

.method checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z
    .locals 0

    .line 903
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerViewAbsoluteGravity(Landroid/view/View;)I

    move-result p1

    and-int/2addr p1, p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 1

    .line 1816
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public closeDrawer(I)V
    .locals 1

    const/4 v0, 0x1

    .line 1704
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawer(IZ)V

    return-void
.end method

.method public closeDrawer(IZ)V
    .locals 2

    .line 1715
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1720
    invoke-virtual {p0, v0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawer(Landroid/view/View;Z)V

    return-void

    .line 1717
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No drawer view found with gravity "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1718
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->gravityToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public closeDrawer(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 1662
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawer(Landroid/view/View;Z)V

    return-void
.end method

.method public closeDrawer(Landroid/view/View;Z)V
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1672
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1676
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 1677
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mFirstLayout:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 1678
    iput v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    .line 1679
    iput v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    if-eqz p2, :cond_2

    .line 1681
    iget p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    or-int/2addr p2, v1

    iput p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 p2, 0x3

    .line 1683
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1684
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    neg-int v0, v0

    .line 1685
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    .line 1684
    invoke-virtual {p2, p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    goto :goto_0

    .line 1687
    :cond_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    invoke-virtual {p2, p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    goto :goto_0

    .line 1690
    :cond_2
    invoke-virtual {p0, p1, v3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->moveDrawerToOffset(Landroid/view/View;F)V

    .line 1691
    iget p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    invoke-virtual {p0, p2, v2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->updateDrawerState(IILandroid/view/View;)V

    .line 1692
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1694
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void

    .line 1673
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "View "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not a sliding drawer"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public closeDrawers()V
    .locals 1

    const/4 v0, 0x0

    .line 1552
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawers(Z)V

    return-void
.end method

.method closeDrawers(Z)V
    .locals 9

    .line 1557
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 1559
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1560
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 1562
    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz p1, :cond_0

    iget-boolean v6, v5, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->isPeeking:Z

    if-nez v6, :cond_0

    goto :goto_2

    .line 1566
    :cond_0
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v6

    const/4 v7, 0x3

    .line 1568
    invoke-virtual {p0, v4, v7}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 1569
    iget-object v7, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    neg-int v6, v6

    .line 1570
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v8

    .line 1569
    invoke-virtual {v7, v4, v6, v8}, Lcom/mimikko/mimikkoui/launcher3/views/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    move-result v4

    or-int/2addr v3, v4

    goto :goto_1

    .line 1572
    :cond_1
    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    .line 1573
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v8

    .line 1572
    invoke-virtual {v6, v4, v7, v8}, Lcom/mimikko/mimikkoui/launcher3/views/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    move-result v4

    or-int/2addr v3, v4

    .line 1576
    :goto_1
    iput-boolean v1, v5, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->isPeeking:Z

    :cond_2
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1579
    :cond_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuG:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->removeCallbacks()V

    .line 1580
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuH:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->removeCallbacks()V

    if-eqz v3, :cond_4

    .line 1583
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    :cond_4
    return-void
.end method

.method public computeScroll()V
    .locals 4

    .line 1261
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 1264
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget v3, v3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    .line 1265
    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1267
    :cond_0
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimOpacity:F

    .line 1269
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->continueSettling(Z)Z

    move-result v0

    .line 1270
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->continueSettling(Z)Z

    move-result v1

    if-nez v0, :cond_1

    if-eqz v1, :cond_2

    .line 1272
    :cond_1
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method dispatchOnDrawerClosed(Landroid/view/View;)V
    .locals 3

    .line 803
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 804
    iget v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    .line 805
    iput v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    .line 807
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 810
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_0
    if-ltz v0, :cond_0

    .line 812
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    invoke-interface {v2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;->onDrawerClosed(Landroid/view/View;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 816
    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->updateChildrenImportantForAccessibility(Landroid/view/View;Z)V

    .line 821
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 822
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getRootView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    const/16 v0, 0x20

    .line 824
    invoke-virtual {p1, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    :cond_1
    return-void
.end method

.method dispatchOnDrawerOpened(Landroid/view/View;)V
    .locals 3

    .line 831
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 832
    iget v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_1

    .line 833
    iput v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    .line 834
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 837
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_0
    if-ltz v0, :cond_0

    .line 839
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    invoke-interface {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;->onDrawerOpened(Landroid/view/View;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 843
    :cond_0
    invoke-direct {p0, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->updateChildrenImportantForAccessibility(Landroid/view/View;Z)V

    .line 846
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x20

    .line 847
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->sendAccessibilityEvent(I)V

    :cond_1
    return-void
.end method

.method dispatchOnDrawerSlide(Landroid/view/View;F)V
    .locals 2

    .line 869
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 872
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 874
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    invoke-interface {v1, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;->onDrawerSlide(Landroid/view/View;F)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .locals 14

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    .line 1353
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getHeight()I

    move-result v3

    .line 1354
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isContentView(Landroid/view/View;)Z

    move-result v4

    .line 1355
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v5

    .line 1357
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    const/4 v7, 0x3

    const/4 v8, 0x0

    if-eqz v4, :cond_4

    .line 1359
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v9

    move v11, v5

    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v5, v9, :cond_3

    .line 1361
    invoke-virtual {p0, v5}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    if-eq v12, v2, :cond_2

    .line 1362
    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    if-nez v13, :cond_2

    .line 1363
    invoke-static {v12}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->hasOpaqueBackground(Landroid/view/View;)Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-virtual {p0, v12}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 1364
    invoke-virtual {v12}, Landroid/view/View;->getHeight()I

    move-result v13

    if-ge v13, v3, :cond_0

    goto :goto_1

    .line 1368
    :cond_0
    invoke-virtual {p0, v12, v7}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 1369
    invoke-virtual {v12}, Landroid/view/View;->getRight()I

    move-result v12

    if-le v12, v10, :cond_2

    move v10, v12

    goto :goto_1

    .line 1372
    :cond_1
    invoke-virtual {v12}, Landroid/view/View;->getLeft()I

    move-result v12

    if-ge v12, v11, :cond_2

    move v11, v12

    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1376
    :cond_3
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getHeight()I

    move-result v3

    invoke-virtual {p1, v10, v8, v11, v3}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    move v8, v10

    goto :goto_2

    :cond_4
    move v11, v5

    .line 1378
    :goto_2
    invoke-super/range {p0 .. p4}, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result v9

    .line 1379
    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1381
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimOpacity:F

    const/4 v5, 0x0

    cmpl-float v3, v3, v5

    if-lez v3, :cond_5

    if-eqz v4, :cond_5

    .line 1382
    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimColor:I

    const/high16 v3, -0x1000000

    and-int/2addr v2, v3

    ushr-int/lit8 v2, v2, 0x18

    int-to-float v2, v2

    .line 1383
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimOpacity:F

    mul-float v2, v2, v3

    float-to-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    .line 1384
    iget v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimColor:I

    const v4, 0xffffff

    and-int/2addr v3, v4

    or-int/2addr v2, v3

    .line 1385
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v2, v8

    const/4 v3, 0x0

    int-to-float v4, v11

    .line 1387
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getHeight()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 1388
    :cond_5
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeftResolved:Landroid/graphics/drawable/Drawable;

    const/high16 v4, 0x437f0000    # 255.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v3, :cond_6

    .line 1389
    invoke-virtual {p0, v2, v7}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1390
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeftResolved:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    .line 1391
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getRight()I

    move-result v7

    .line 1392
    iget-object v8, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v8}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getEdgeSize()I

    move-result v8

    int-to-float v10, v7

    int-to-float v8, v8

    div-float/2addr v10, v8

    .line 1394
    invoke-static {v10, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1395
    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeftResolved:Landroid/graphics/drawable/Drawable;

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTop()I

    move-result v8

    add-int/2addr v3, v7

    .line 1396
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getBottom()I

    move-result v2

    .line 1395
    invoke-virtual {v6, v7, v8, v3, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1397
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeftResolved:Landroid/graphics/drawable/Drawable;

    mul-float v5, v5, v4

    float-to-int v3, v5

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1398
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeftResolved:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_3

    .line 1399
    :cond_6
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRightResolved:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_7

    const/4 v3, 0x5

    .line 1400
    invoke-virtual {p0, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1401
    iget-object v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRightResolved:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    .line 1402
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getLeft()I

    move-result v7

    .line 1403
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v8

    sub-int/2addr v8, v7

    .line 1404
    iget-object v10, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v10}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getEdgeSize()I

    move-result v10

    int-to-float v8, v8

    int-to-float v10, v10

    div-float/2addr v8, v10

    .line 1406
    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1407
    iget-object v6, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRightResolved:Landroid/graphics/drawable/Drawable;

    sub-int v3, v7, v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTop()I

    move-result v8

    .line 1408
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getBottom()I

    move-result v2

    .line 1407
    invoke-virtual {v6, v3, v8, v7, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1409
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRightResolved:Landroid/graphics/drawable/Drawable;

    mul-float v5, v5, v4

    float-to-int v3, v5

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 1410
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRightResolved:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_7
    :goto_3
    return v9
.end method

.method findDrawerWithGravity(I)Landroid/view/View;
    .locals 4

    .line 939
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    .line 938
    invoke-static {p1, v0}, Landroid/support/v4/view/GravityCompat;->getAbsoluteGravity(II)I

    move-result p1

    and-int/lit8 p1, p1, 0x7

    .line 940
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 942
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 943
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerViewAbsoluteGravity(Landroid/view/View;)I

    move-result v3

    and-int/lit8 v3, v3, 0x7

    if-ne v3, p1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method findOpenDrawer()Landroid/view/View;
    .locals 5

    .line 908
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 910
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 911
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 912
    iget v3, v3, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 v4, 0x1

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method findVisibleDrawer()Landroid/view/View;
    .locals 4

    .line 1864
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 1866
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1867
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerVisible(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 1802
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 1821
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 1807
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    return-object v0
.end method

.method public getDrawerElevation()F
    .locals 1

    .line 399
    sget-boolean v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->SET_DRAWER_SHADOW_FROM_ELEVATION:Z

    if-eqz v0, :cond_0

    .line 400
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerElevation:F

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getDrawerLockMode(I)I
    .locals 3

    .line 658
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    const/4 v1, 0x3

    if-eq p1, v1, :cond_9

    const/4 v2, 0x5

    if-eq p1, v2, :cond_6

    const v2, 0x800003

    if-eq p1, v2, :cond_3

    const v2, 0x800005

    if-eq p1, v2, :cond_0

    goto :goto_4

    .line 692
    :cond_0
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeEnd:I

    if-eq p1, v1, :cond_1

    .line 693
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeEnd:I

    return p1

    :cond_1
    if-nez v0, :cond_2

    .line 695
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeRight:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeLeft:I

    :goto_0
    if-eq p1, v1, :cond_c

    return p1

    .line 682
    :cond_3
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeStart:I

    if-eq p1, v1, :cond_4

    .line 683
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeStart:I

    return p1

    :cond_4
    if-nez v0, :cond_5

    .line 685
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeLeft:I

    goto :goto_1

    :cond_5
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeRight:I

    :goto_1
    if-eq p1, v1, :cond_c

    return p1

    .line 672
    :cond_6
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeRight:I

    if-eq p1, v1, :cond_7

    .line 673
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeRight:I

    return p1

    :cond_7
    if-nez v0, :cond_8

    .line 675
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeEnd:I

    goto :goto_2

    :cond_8
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeStart:I

    :goto_2
    if-eq p1, v1, :cond_c

    return p1

    .line 662
    :cond_9
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeLeft:I

    if-eq p1, v1, :cond_a

    .line 663
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeLeft:I

    return p1

    :cond_a
    if-nez v0, :cond_b

    .line 665
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeStart:I

    goto :goto_3

    :cond_b
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeEnd:I

    :goto_3
    if-eq p1, v1, :cond_c

    return p1

    :cond_c
    :goto_4
    const/4 p1, 0x0

    return p1
.end method

.method public getDrawerLockMode(Landroid/view/View;)I
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 715
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 718
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    .line 719
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerLockMode(I)I

    move-result p1

    return p1

    .line 716
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "View "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not a drawer"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDrawerTitle(I)Ljava/lang/CharSequence;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 753
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    .line 752
    invoke-static {p1, v0}, Landroid/support/v4/view/GravityCompat;->getAbsoluteGravity(II)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 755
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mTitleLeft:Ljava/lang/CharSequence;

    return-object p1

    :cond_0
    const/4 v0, 0x5

    if-ne p1, v0, :cond_1

    .line 757
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mTitleRight:Ljava/lang/CharSequence;

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method getDrawerViewAbsoluteGravity(Landroid/view/View;)I
    .locals 1

    .line 898
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    .line 899
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    invoke-static {p1, v0}, Landroid/support/v4/view/GravityCompat;->getAbsoluteGravity(II)I

    move-result p1

    return p1
.end method

.method getDrawerViewOffset(Landroid/view/View;)F
    .locals 0

    .line 890
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    return p1
.end method

.method public getStatusBarBackgroundDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1302
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method isContentView(Landroid/view/View;)Z
    .locals 0

    .line 1416
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isDrawerOpen(I)Z
    .locals 0

    .line 1751
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1753
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerOpen(Landroid/view/View;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isDrawerOpen(Landroid/view/View;)Z
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1734
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1737
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 1738
    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1735
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "View "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not a drawer"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method isDrawerView(Landroid/view/View;)Z
    .locals 2

    .line 1420
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget v0, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    .line 1422
    invoke-static {p1}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result p1

    .line 1421
    invoke-static {v0, p1}, Landroid/support/v4/view/GravityCompat;->getAbsoluteGravity(II)I

    move-result p1

    and-int/lit8 v0, p1, 0x3

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    and-int/lit8 p1, p1, 0x5

    if-eqz p1, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public isDrawerVisible(I)Z
    .locals 0

    .line 1782
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1784
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerVisible(Landroid/view/View;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isDrawerVisible(Landroid/view/View;)Z
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1767
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1770
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1

    .line 1768
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "View "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not a drawer"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method moveDrawerToOffset(Landroid/view/View;F)V
    .locals 2

    .line 920
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerViewOffset(Landroid/view/View;)F

    move-result v0

    .line 921
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    mul-float v1, v1, p2

    float-to-int v1, v1

    sub-int/2addr v1, v0

    const/4 v0, 0x3

    .line 927
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    neg-int v1, v1

    .line 926
    :goto_0
    invoke-virtual {p1, v1}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 928
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerViewOffset(Landroid/view/View;F)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 975
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    const/4 v0, 0x1

    .line 976
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mFirstLayout:Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 969
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    const/4 v0, 0x1

    .line 970
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mFirstLayout:Z

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 1335
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V

    .line 1336
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawStatusBarBackground:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 1338
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 1339
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLastInsets:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLastInsets:Ljava/lang/Object;

    check-cast v0, Landroid/view/WindowInsets;

    .line 1340
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-lez v0, :cond_1

    .line 1345
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v3

    invoke-virtual {v1, v2, v2, v3, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1346
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1437
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1440
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    .line 1441
    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    or-int/2addr v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 1464
    :pswitch_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->checkTouchSlop(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1465
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuG:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->removeCallbacks()V

    .line 1466
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuH:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->removeCallbacks()V

    goto :goto_1

    .line 1473
    :pswitch_1
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawers(Z)V

    .line 1474
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDisallowInterceptRequested:Z

    .line 1475
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mChildrenCanceledTouch:Z

    goto :goto_1

    .line 1447
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1448
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 1449
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInitialMotionX:F

    .line 1450
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInitialMotionY:F

    .line 1451
    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimOpacity:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_0

    .line 1452
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    float-to-int v0, v0

    float-to-int p1, p1

    invoke-virtual {v4, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1453
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isContentView(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1457
    :goto_0
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDisallowInterceptRequested:Z

    .line 1458
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mChildrenCanceledTouch:Z

    goto :goto_2

    :cond_1
    :goto_1
    const/4 p1, 0x0

    :goto_2
    if-nez v1, :cond_3

    if-nez p1, :cond_3

    .line 1479
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->hasPeekingDrawer()Z

    move-result p1

    if-nez p1, :cond_3

    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mChildrenCanceledTouch:Z

    if-eqz p1, :cond_2

    goto :goto_3

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_3
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 1891
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->hasVisibleDrawer()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1892
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    const/4 p1, 0x1

    return p1

    .line 1895
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 1901
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findVisibleDrawer()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1902
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerLockMode(Landroid/view/View;)I

    move-result p2

    if-nez p2, :cond_0

    .line 1903
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawers()V

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1

    .line 1907
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 15

    move-object v0, p0

    const/4 v2, 0x1

    .line 1170
    iput-boolean v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInLayout:Z

    sub-int v3, p4, p2

    .line 1172
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_b

    .line 1174
    invoke-virtual {p0, v6}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 1176
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    const/16 v9, 0x8

    if-ne v8, v9, :cond_0

    goto/16 :goto_6

    .line 1180
    :cond_0
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 1182
    invoke-virtual {p0, v7}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isContentView(Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 1183
    iget v9, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->leftMargin:I

    iget v10, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    iget v11, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->leftMargin:I

    .line 1184
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v12

    add-int/2addr v11, v12

    iget v8, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    .line 1185
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v12

    add-int/2addr v8, v12

    .line 1183
    invoke-virtual {v7, v9, v10, v11, v8}, Landroid/view/View;->layout(IIII)V

    goto/16 :goto_6

    .line 1187
    :cond_1
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    .line 1188
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    const/4 v11, 0x3

    .line 1192
    invoke-virtual {p0, v7, v11}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v11

    if-eqz v11, :cond_2

    neg-int v11, v9

    int-to-float v12, v9

    .line 1193
    iget v13, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    mul-float v13, v13, v12

    float-to-int v13, v13

    add-int/2addr v11, v13

    add-int v13, v9, v11

    int-to-float v13, v13

    div-float/2addr v13, v12

    goto :goto_1

    :cond_2
    int-to-float v11, v9

    .line 1196
    iget v12, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    mul-float v12, v12, v11

    float-to-int v12, v12

    sub-int v12, v3, v12

    sub-int v13, v3, v12

    int-to-float v13, v13

    div-float/2addr v13, v11

    move v11, v12

    .line 1200
    :goto_1
    iget v12, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    cmpl-float v12, v13, v12

    if-eqz v12, :cond_3

    const/4 v12, 0x1

    goto :goto_2

    :cond_3
    const/4 v12, 0x0

    .line 1202
    :goto_2
    iget v14, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    and-int/lit8 v14, v14, 0x70

    const/16 v2, 0x10

    if-eq v14, v2, :cond_5

    const/16 v2, 0x50

    if-eq v14, v2, :cond_4

    .line 1207
    iget v2, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    add-int/2addr v9, v11

    iget v14, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    add-int/2addr v14, v10

    invoke-virtual {v7, v11, v2, v9, v14}, Landroid/view/View;->layout(IIII)V

    goto :goto_4

    :cond_4
    sub-int v2, p5, p3

    .line 1214
    iget v10, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->bottomMargin:I

    sub-int v10, v2, v10

    .line 1215
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    sub-int/2addr v10, v14

    add-int/2addr v9, v11

    iget v14, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr v2, v14

    .line 1214
    invoke-virtual {v7, v11, v10, v9, v2}, Landroid/view/View;->layout(IIII)V

    goto :goto_4

    :cond_5
    sub-int v2, p5, p3

    sub-int v14, v2, v10

    .line 1223
    div-int/lit8 v14, v14, 0x2

    .line 1227
    iget v5, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    if-ge v14, v5, :cond_6

    .line 1228
    iget v14, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    goto :goto_3

    :cond_6
    add-int v5, v14, v10

    .line 1229
    iget v1, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->bottomMargin:I

    sub-int v1, v2, v1

    if-le v5, v1, :cond_7

    .line 1230
    iget v1, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr v2, v1

    sub-int v14, v2, v10

    :cond_7
    :goto_3
    add-int/2addr v9, v11

    add-int/2addr v10, v14

    .line 1232
    invoke-virtual {v7, v11, v14, v9, v10}, Landroid/view/View;->layout(IIII)V

    :goto_4
    if-eqz v12, :cond_8

    .line 1239
    invoke-virtual {p0, v7, v13}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerViewOffset(Landroid/view/View;F)V

    .line 1242
    :cond_8
    iget v1, v8, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_9

    const/4 v5, 0x0

    goto :goto_5

    :cond_9
    const/4 v5, 0x4

    .line 1243
    :goto_5
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eq v1, v5, :cond_a

    .line 1244
    invoke-virtual {v7, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_a
    :goto_6
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x1

    goto/16 :goto_0

    :cond_b
    const/4 v1, 0x0

    .line 1248
    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInLayout:Z

    .line 1249
    iput-boolean v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mFirstLayout:Z

    return-void
.end method

.method protected onMeasure(II)V
    .locals 17

    move-object/from16 v0, p0

    .line 981
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 982
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 983
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    .line 984
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    const/16 v5, 0x12c

    const/high16 v6, 0x40000000    # 2.0f

    if-ne v1, v6, :cond_0

    if-eq v2, v6, :cond_4

    .line 987
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isInEditMode()Z

    move-result v7

    if-eqz v7, :cond_16

    const/high16 v7, -0x80000000

    if-ne v1, v7, :cond_1

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    const/16 v3, 0x12c

    :cond_2
    :goto_0
    if-ne v2, v7, :cond_3

    goto :goto_1

    :cond_3
    if-nez v2, :cond_4

    const/16 v4, 0x12c

    .line 1010
    :cond_4
    :goto_1
    invoke-virtual {v0, v3, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setMeasuredDimension(II)V

    .line 1012
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLastInsets:Ljava/lang/Object;

    const/4 v5, 0x0

    if-eqz v1, :cond_5

    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->getFitsSystemWindows(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    .line 1013
    :goto_2
    invoke-static/range {p0 .. p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v7

    .line 1019
    invoke-virtual/range {p0 .. p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_3
    if-ge v9, v8, :cond_15

    .line 1021
    invoke-virtual {v0, v9}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 1023
    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v13

    const/16 v14, 0x8

    if-ne v13, v14, :cond_6

    goto/16 :goto_7

    .line 1027
    :cond_6
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    const/4 v14, 0x3

    if-eqz v1, :cond_c

    .line 1030
    iget v15, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    invoke-static {v15, v7}, Landroid/support/v4/view/GravityCompat;->getAbsoluteGravity(II)I

    move-result v15

    .line 1031
    invoke-static {v12}, Landroid/support/v4/view/ViewCompat;->getFitsSystemWindows(Landroid/view/View;)Z

    move-result v16

    const/16 v6, 0x15

    if-eqz v16, :cond_9

    .line 1032
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v6, :cond_c

    .line 1033
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLastInsets:Ljava/lang/Object;

    check-cast v2, Landroid/view/WindowInsets;

    if-ne v15, v14, :cond_7

    .line 1035
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v6

    .line 1036
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v15

    .line 1037
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v14

    .line 1035
    invoke-virtual {v2, v6, v15, v5, v14}, Landroid/view/WindowInsets;->replaceSystemWindowInsets(IIII)Landroid/view/WindowInsets;

    move-result-object v2

    goto :goto_4

    :cond_7
    const/4 v6, 0x5

    if-ne v15, v6, :cond_8

    .line 1039
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v6

    .line 1040
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v14

    .line 1041
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v15

    .line 1039
    invoke-virtual {v2, v5, v6, v14, v15}, Landroid/view/WindowInsets;->replaceSystemWindowInsets(IIII)Landroid/view/WindowInsets;

    move-result-object v2

    .line 1043
    :cond_8
    :goto_4
    invoke-virtual {v12, v2}, Landroid/view/View;->dispatchApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    goto :goto_6

    .line 1046
    :cond_9
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v6, :cond_c

    .line 1047
    iget-object v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLastInsets:Ljava/lang/Object;

    check-cast v2, Landroid/view/WindowInsets;

    const/4 v6, 0x3

    if-ne v15, v6, :cond_a

    .line 1049
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v6

    .line 1050
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v14

    .line 1051
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v15

    .line 1049
    invoke-virtual {v2, v6, v14, v5, v15}, Landroid/view/WindowInsets;->replaceSystemWindowInsets(IIII)Landroid/view/WindowInsets;

    move-result-object v2

    goto :goto_5

    :cond_a
    const/4 v6, 0x5

    if-ne v15, v6, :cond_b

    .line 1053
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v6

    .line 1054
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v14

    .line 1055
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v15

    .line 1053
    invoke-virtual {v2, v5, v6, v14, v15}, Landroid/view/WindowInsets;->replaceSystemWindowInsets(IIII)Landroid/view/WindowInsets;

    move-result-object v2

    .line 1057
    :cond_b
    :goto_5
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v6

    iput v6, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->leftMargin:I

    .line 1058
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v6

    iput v6, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    .line 1059
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v6

    iput v6, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->rightMargin:I

    .line 1060
    invoke-virtual {v2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v2

    iput v2, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->bottomMargin:I

    .line 1065
    :cond_c
    :goto_6
    invoke-virtual {v0, v12}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isContentView(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1067
    iget v2, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->leftMargin:I

    sub-int v2, v3, v2

    iget v6, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v2, v6

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v2, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 1069
    iget v14, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    sub-int v14, v4, v14

    iget v13, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr v14, v13

    invoke-static {v14, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v13

    .line 1071
    invoke-virtual {v12, v2, v13}, Landroid/view/View;->measure(II)V

    :goto_7
    move/from16 v15, p1

    move/from16 v13, p2

    goto/16 :goto_b

    :cond_d
    const/high16 v6, 0x40000000    # 2.0f

    .line 1072
    invoke-virtual {v0, v12}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 1073
    sget-boolean v2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->SET_DRAWER_SHADOW_FROM_ELEVATION:Z

    if-eqz v2, :cond_e

    .line 1074
    invoke-static {v12}, Landroid/support/v4/view/ViewCompat;->getElevation(Landroid/view/View;)F

    move-result v2

    iget v14, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerElevation:F

    cmpl-float v2, v2, v14

    if-eqz v2, :cond_e

    .line 1075
    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerElevation:F

    invoke-static {v12, v2}, Landroid/support/v4/view/ViewCompat;->setElevation(Landroid/view/View;F)V

    .line 1079
    :cond_e
    invoke-virtual {v0, v12}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerViewAbsoluteGravity(Landroid/view/View;)I

    move-result v2

    and-int/lit8 v2, v2, 0x7

    const/4 v14, 0x3

    if-ne v2, v14, :cond_f

    const/4 v14, 0x1

    goto :goto_8

    :cond_f
    const/4 v14, 0x0

    :goto_8
    if-eqz v14, :cond_10

    if-nez v10, :cond_11

    :cond_10
    if-nez v14, :cond_12

    if-nez v11, :cond_11

    goto :goto_9

    .line 1085
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Child drawer has absolute gravity "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1086
    invoke-static {v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->gravityToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " but this "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "DrawerLayout"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " already has a drawer view along that edge"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_12
    :goto_9
    if-eqz v14, :cond_13

    const/4 v10, 0x1

    goto :goto_a

    :cond_13
    const/4 v11, 0x1

    .line 1094
    :goto_a
    iget v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mMinDrawerMargin:I

    iget v14, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->leftMargin:I

    add-int/2addr v2, v14

    iget v14, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->rightMargin:I

    add-int/2addr v2, v14

    iget v14, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->width:I

    move/from16 v15, p1

    invoke-static {v15, v2, v14}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildMeasureSpec(III)I

    move-result v2

    .line 1097
    iget v14, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->topMargin:I

    iget v5, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v14, v5

    iget v5, v13, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->height:I

    move/from16 v13, p2

    invoke-static {v13, v14, v5}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildMeasureSpec(III)I

    move-result v5

    .line 1100
    invoke-virtual {v12, v2, v5}, Landroid/view/View;->measure(II)V

    :goto_b
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x0

    goto/16 :goto_3

    .line 1102
    :cond_14
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Child "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " at index "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not have a valid layout_gravity - must be Gravity.LEFT, Gravity.RIGHT or Gravity.NO_GRAVITY"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_15
    return-void

    .line 1005
    :cond_16
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "DrawerLayout must be measured with MeasureSpec.EXACTLY."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 3

    .line 1912
    instance-of v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    if-nez v0, :cond_0

    .line 1913
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 1917
    :cond_0
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    .line 1918
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 1920
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->openDrawerGravity:I

    if-eqz v0, :cond_1

    .line 1921
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->openDrawerGravity:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1923
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->openDrawer(Landroid/view/View;)V

    .line 1927
    :cond_1
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeLeft:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    .line 1928
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeLeft:I

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerLockMode(II)V

    .line 1930
    :cond_2
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeRight:I

    if-eq v0, v1, :cond_3

    .line 1931
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeRight:I

    const/4 v2, 0x5

    invoke-virtual {p0, v0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerLockMode(II)V

    .line 1933
    :cond_3
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeStart:I

    if-eq v0, v1, :cond_4

    .line 1934
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeStart:I

    const v2, 0x800003

    invoke-virtual {p0, v0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerLockMode(II)V

    .line 1936
    :cond_4
    iget v0, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeEnd:I

    if-eq v0, v1, :cond_5

    .line 1937
    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeEnd:I

    const v0, 0x800005

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerLockMode(II)V

    :cond_5
    return-void
.end method

.method public onRtlPropertiesChanged(I)V
    .locals 0

    .line 1330
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->resolveShadowDrawables()V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 9

    .line 1943
    invoke-super {p0}, Landroid/view/ViewGroup;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 1944
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;

    invoke-direct {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1946
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_4

    .line 1948
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 1949
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 1951
    iget v5, v4, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    .line 1953
    :goto_1
    iget v7, v4, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    :goto_2
    if-nez v5, :cond_3

    if-eqz v6, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1957
    :cond_3
    :goto_3
    iget v0, v4, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    iput v0, v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->openDrawerGravity:I

    .line 1962
    :cond_4
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeLeft:I

    iput v0, v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeLeft:I

    .line 1963
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeRight:I

    iput v0, v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeRight:I

    .line 1964
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeStart:I

    iput v0, v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeStart:I

    .line 1965
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeEnd:I

    iput v0, v1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$SavedState;->lockModeEnd:I

    return-object v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1484
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->processTouchEvent(Landroid/view/MotionEvent;)V

    .line 1485
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->processTouchEvent(Landroid/view/MotionEvent;)V

    .line 1487
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_2

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 1502
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1503
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 1505
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    float-to-int v4, v0

    float-to-int v5, p1

    invoke-virtual {v1, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/views/b;->findTopChildUnder(II)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1506
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isContentView(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1507
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInitialMotionX:F

    sub-float/2addr v0, v1

    .line 1508
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInitialMotionY:F

    sub-float/2addr p1, v1

    .line 1509
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getTouchSlop()I

    move-result v1

    mul-float v0, v0, v0

    mul-float p1, p1, p1

    add-float/2addr v0, p1

    mul-int v1, v1, v1

    int-to-float p1, v1

    cmpg-float p1, v0, p1

    if-gez p1, :cond_1

    .line 1512
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findOpenDrawer()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1514
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerLockMode(Landroid/view/View;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 1518
    :goto_1
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawers(Z)V

    .line 1519
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDisallowInterceptRequested:Z

    goto :goto_2

    .line 1492
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 1493
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 1494
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInitialMotionX:F

    .line 1495
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInitialMotionY:F

    .line 1496
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDisallowInterceptRequested:Z

    .line 1497
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mChildrenCanceledTouch:Z

    goto :goto_2

    .line 1524
    :cond_2
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawers(Z)V

    .line 1525
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDisallowInterceptRequested:Z

    .line 1526
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mChildrenCanceledTouch:Z

    :goto_2
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public openDrawer(I)V
    .locals 1

    const/4 v0, 0x1

    .line 1637
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->openDrawer(IZ)V

    return-void
.end method

.method public openDrawer(IZ)V
    .locals 2

    .line 1648
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1653
    invoke-virtual {p0, v0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->openDrawer(Landroid/view/View;Z)V

    return-void

    .line 1650
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No drawer view found with gravity "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1651
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->gravityToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public openDrawer(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    .line 1593
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->openDrawer(Landroid/view/View;Z)V

    return-void
.end method

.method public openDrawer(Landroid/view/View;Z)V
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 1603
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1607
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 1608
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mFirstLayout:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_0

    .line 1609
    iput v2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    const/4 p2, 0x1

    .line 1610
    iput p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    .line 1612
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->updateChildrenImportantForAccessibility(Landroid/view/View;Z)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    if-eqz p2, :cond_2

    .line 1614
    iget p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    or-int/lit8 p2, p2, 0x2

    iput p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->openState:I

    const/4 p2, 0x3

    .line 1616
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1617
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p2, p1, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    goto :goto_0

    .line 1619
    :cond_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1620
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v1

    .line 1619
    invoke-virtual {p2, p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    goto :goto_0

    .line 1623
    :cond_2
    invoke-virtual {p0, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->moveDrawerToOffset(Landroid/view/View;F)V

    .line 1624
    iget p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    invoke-virtual {p0, p2, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->updateDrawerState(IILandroid/view/View;)V

    .line 1625
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1627
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void

    .line 1604
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "View "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not a sliding drawer"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
    .locals 0

    .line 1540
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V

    .line 1542
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDisallowInterceptRequested:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 1544
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawers(Z)V

    :cond_0
    return-void
.end method

.method public requestLayout()V
    .locals 1

    .line 1254
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mInLayout:Z

    if-nez v0, :cond_0

    .line 1255
    invoke-super {p0}, Landroid/view/ViewGroup;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setChildInsets(Ljava/lang/Object;Z)V
    .locals 0
    .annotation build Landroid/support/annotation/RestrictTo;
        value = {
            .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
        }
    .end annotation

    .line 411
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLastInsets:Ljava/lang/Object;

    .line 412
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawStatusBarBackground:Z

    if-nez p2, :cond_0

    .line 413
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setWillNotDraw(Z)V

    .line 414
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->requestLayout()V

    return-void
.end method

.method public setDrawerElevation(F)V
    .locals 2

    .line 382
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerElevation:F

    const/4 p1, 0x0

    .line 383
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 384
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 385
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 386
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerElevation:F

    invoke-static {v0, v1}, Landroid/support/v4/view/ViewCompat;->setElevation(Landroid/view/View;F)V

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setDrawerListener(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 499
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuI:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    if-eqz v0, :cond_0

    .line 500
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuI:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->b(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 503
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;)V

    .line 507
    :cond_1
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuI:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    return-void
.end method

.method public setDrawerLockMode(I)V
    .locals 1

    const/4 v0, 0x3

    .line 558
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerLockMode(II)V

    const/4 v0, 0x5

    .line 559
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerLockMode(II)V

    return-void
.end method

.method public setDrawerLockMode(II)V
    .locals 3

    .line 583
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    .line 582
    invoke-static {p2, v0}, Landroid/support/v4/view/GravityCompat;->getAbsoluteGravity(II)I

    move-result v0

    const/4 v1, 0x3

    if-eq p2, v1, :cond_3

    const/4 v2, 0x5

    if-eq p2, v2, :cond_2

    const v2, 0x800003

    if-eq p2, v2, :cond_1

    const v2, 0x800005

    if-eq p2, v2, :cond_0

    goto :goto_0

    .line 596
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeEnd:I

    goto :goto_0

    .line 593
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeStart:I

    goto :goto_0

    .line 590
    :cond_2
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeRight:I

    goto :goto_0

    .line 587
    :cond_3
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mLockModeLeft:I

    :goto_0
    if-eqz p1, :cond_5

    if-ne v0, v1, :cond_4

    .line 602
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    goto :goto_1

    :cond_4
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    .line 603
    :goto_1
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->cancel()V

    :cond_5
    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 607
    :pswitch_0
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 609
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->openDrawer(Landroid/view/View;)V

    goto :goto_2

    .line 613
    :pswitch_1
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 615
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    :cond_6
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setDrawerLockMode(ILandroid/view/View;)V
    .locals 2
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 641
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 645
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    iget p2, p2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->gravity:I

    .line 646
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerLockMode(II)V

    return-void

    .line 642
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "View "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " is not a drawer with appropriate layout_gravity"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDrawerShadow(II)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 471
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerShadow(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method public setDrawerShadow(Landroid/graphics/drawable/Drawable;I)V
    .locals 2

    .line 437
    sget-boolean v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->SET_DRAWER_SHADOW_FROM_ELEVATION:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const v0, 0x800003

    and-int v1, p2, v0

    if-ne v1, v0, :cond_1

    .line 442
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowStart:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_1
    const v0, 0x800005

    and-int v1, p2, v0

    if-ne v1, v0, :cond_2

    .line 444
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowEnd:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_2
    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 446
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_3
    const/4 v0, 0x5

    and-int/2addr p2, v0

    if-ne p2, v0, :cond_4

    .line 448
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    .line 452
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->resolveShadowDrawables()V

    .line 453
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void

    :cond_4
    return-void
.end method

.method public setDrawerTitle(ILjava/lang/CharSequence;)V
    .locals 1
    .param p2    # Ljava/lang/CharSequence;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 734
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result v0

    .line 733
    invoke-static {p1, v0}, Landroid/support/v4/view/GravityCompat;->getAbsoluteGravity(II)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 736
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mTitleLeft:Ljava/lang/CharSequence;

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    if-ne p1, v0, :cond_1

    .line 738
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mTitleRight:Ljava/lang/CharSequence;

    :cond_1
    :goto_0
    return-void
.end method

.method setDrawerViewOffset(Landroid/view/View;F)V
    .locals 2

    .line 880
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 881
    iget v1, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    cmpl-float v1, p2, v1

    if-nez v1, :cond_0

    return-void

    .line 885
    :cond_0
    iput p2, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    .line 886
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->dispatchOnDrawerSlide(Landroid/view/View;F)V

    return-void
.end method

.method public setOverScrollDistance(I)V
    .locals 0

    .line 372
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuJ:I

    return-void
.end method

.method public setScrimColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 480
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mScrimColor:I

    .line 481
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void
.end method

.method public setStatusBarBackground(I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1312
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    .line 1313
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void
.end method

.method public setStatusBarBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 1291
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    .line 1292
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void
.end method

.method public setStatusBarBackgroundColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 1324
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    .line 1325
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void
.end method

.method public setTension(F)V
    .locals 1

    .line 367
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setTension(F)V

    .line 368
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->setTension(F)V

    return-void
.end method

.method updateDrawerState(IILandroid/view/View;)V
    .locals 3

    .line 767
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuE:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getViewDragState()I

    move-result p1

    .line 768
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cuF:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getViewDragState()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    if-eq p1, v1, :cond_3

    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :cond_3
    :goto_1
    if-eqz p3, :cond_5

    if-nez p2, :cond_5

    .line 780
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 781
    iget p2, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    const/4 v0, 0x0

    cmpl-float p2, p2, v0

    if-nez p2, :cond_4

    .line 782
    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->dispatchOnDrawerClosed(Landroid/view/View;)V

    goto :goto_2

    .line 783
    :cond_4
    iget p1, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->onScreen:F

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-nez p1, :cond_5

    .line 784
    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->dispatchOnDrawerOpened(Landroid/view/View;)V

    .line 788
    :cond_5
    :goto_2
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerState:I

    if-eq v1, p1, :cond_6

    .line 789
    iput v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mDrawerState:I

    .line 791
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    if-eqz p1, :cond_6

    .line 794
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v2

    :goto_3
    if-ltz p1, :cond_6

    .line 796
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->mListeners:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;

    invoke-interface {p2, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$c;->onDrawerStateChanged(I)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_3

    :cond_6
    return-void
.end method
