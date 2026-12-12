.class public Lcom/android/launcher3/BubbleTextView;
.super Landroid/widget/TextView;
.source "BubbleTextView.java"

# interfaces
.implements Lcom/android/launcher3/t$e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/BubbleTextView$a;
    }
.end annotation


# static fields
.field private static final rL:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/BubbleTextView;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final rM:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/BubbleTextView;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final rr:I = 0x0

.field private static final rs:I = 0x1

.field private static final rt:I = 0x2

.field private static final ru:[I


# instance fields
.field private mIcon:Landroid/graphics/drawable/Drawable;

.field private final mIconSize:I

.field private mTextColor:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private final pD:Lcom/android/launcher3/Launcher;

.field private rA:Landroid/graphics/Bitmap;

.field private final rB:Z

.field private final rC:Z

.field private rD:Z

.field private rE:Ldef/gs;

.field private rF:Ldef/gt;

.field private rG:Lcom/android/launcher3/graphics/IconPalette;

.field private rH:F

.field private rI:Z

.field private rJ:Landroid/graphics/Point;

.field private rK:Landroid/graphics/Rect;

.field private rN:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private rO:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private rP:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private rQ:Lcom/android/launcher3/t$d;

.field private final rv:Z

.field private final rw:Lcom/android/launcher3/h;

.field private final rx:Lcom/android/launcher3/graphics/HolographicOutlineHelper;

.field private final ry:Lcom/android/launcher3/bd;

.field private final rz:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    .line 68
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x10100a7

    aput v2, v0, v1

    sput-object v0, Lcom/android/launcher3/BubbleTextView;->ru:[I

    .line 96
    new-instance v0, Lcom/android/launcher3/BubbleTextView$1;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "badgeScale"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/BubbleTextView$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/BubbleTextView;->rL:Landroid/util/Property;

    .line 110
    new-instance v0, Lcom/android/launcher3/BubbleTextView$2;

    const-class v1, Ljava/lang/Integer;

    const-string v2, "textAlpha"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/BubbleTextView$2;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/BubbleTextView;->rM:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 133
    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/BubbleTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 137
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/BubbleTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 141
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rD:Z

    .line 93
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/BubbleTextView;->rJ:Landroid/graphics/Point;

    .line 94
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/BubbleTextView;->rK:Landroid/graphics/Rect;

    const/4 v1, 0x0

    .line 127
    iput-boolean v1, p0, Lcom/android/launcher3/BubbleTextView;->rP:Z

    .line 142
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v2

    iput-object v2, p0, Lcom/android/launcher3/BubbleTextView;->pD:Lcom/android/launcher3/Launcher;

    .line 143
    iget-object v2, p0, Lcom/android/launcher3/BubbleTextView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v2

    .line 144
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    int-to-float v3, v3

    iput v3, p0, Lcom/android/launcher3/BubbleTextView;->rz:F

    .line 146
    sget-object v3, Lcom/android/launcher3/ba$s;->BubbleTextView:[I

    invoke-virtual {p1, p2, v3, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 148
    sget p2, Lcom/android/launcher3/ba$s;->BubbleTextView_layoutHorizontal:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/BubbleTextView;->rC:Z

    .line 149
    sget p2, Lcom/android/launcher3/ba$s;->BubbleTextView_deferShadowGeneration:I

    .line 150
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/BubbleTextView;->rB:Z

    .line 152
    sget p2, Lcom/android/launcher3/ba$s;->BubbleTextView_iconDisplay:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    .line 153
    iget p3, v2, Lcom/android/launcher3/k;->vy:I

    if-nez p2, :cond_0

    .line 155
    iget p2, v2, Lcom/android/launcher3/k;->vz:I

    int-to-float p2, p2

    invoke-virtual {p0, v1, p2}, Lcom/android/launcher3/BubbleTextView;->setTextSize(IF)V

    .line 156
    iget p2, v2, Lcom/android/launcher3/k;->vA:I

    invoke-virtual {p0, p2}, Lcom/android/launcher3/BubbleTextView;->setCompoundDrawablePadding(I)V

    goto :goto_0

    :cond_0
    if-ne p2, v0, :cond_1

    .line 158
    iget p2, v2, Lcom/android/launcher3/k;->wd:F

    invoke-virtual {p0, v1, p2}, Lcom/android/launcher3/BubbleTextView;->setTextSize(IF)V

    .line 159
    iget p2, v2, Lcom/android/launcher3/k;->wb:I

    invoke-virtual {p0, p2}, Lcom/android/launcher3/BubbleTextView;->setCompoundDrawablePadding(I)V

    .line 160
    iget p3, v2, Lcom/android/launcher3/k;->wa:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    .line 162
    iget p2, v2, Lcom/android/launcher3/k;->vM:I

    int-to-float p2, p2

    invoke-virtual {p0, v1, p2}, Lcom/android/launcher3/BubbleTextView;->setTextSize(IF)V

    .line 163
    iget p2, v2, Lcom/android/launcher3/k;->vN:I

    invoke-virtual {p0, p2}, Lcom/android/launcher3/BubbleTextView;->setCompoundDrawablePadding(I)V

    .line 164
    iget p3, v2, Lcom/android/launcher3/k;->vL:I

    .line 166
    :cond_2
    :goto_0
    sget p2, Lcom/android/launcher3/ba$s;->BubbleTextView_centerVertically:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/BubbleTextView;->rv:Z

    .line 168
    sget p2, Lcom/android/launcher3/ba$s;->BubbleTextView_iconSizeOverride:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    .line 170
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 172
    new-instance p1, Lcom/android/launcher3/h;

    invoke-direct {p1, p0}, Lcom/android/launcher3/h;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rw:Lcom/android/launcher3/h;

    .line 173
    new-instance p1, Lcom/android/launcher3/bd;

    new-instance p2, Lcom/android/launcher3/bc;

    invoke-direct {p2, p0}, Lcom/android/launcher3/bc;-><init>(Landroid/view/View;)V

    invoke-direct {p1, p2, p0}, Lcom/android/launcher3/bd;-><init>(Lcom/android/launcher3/bd$a;Landroid/view/View;)V

    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->ry:Lcom/android/launcher3/bd;

    .line 175
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rx:Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    .line 176
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getAccessibilityDelegate()Lcom/android/launcher3/accessibility/LauncherAccessibilityDelegate;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/BubbleTextView;)F
    .locals 0

    .line 62
    iget p0, p0, Lcom/android/launcher3/BubbleTextView;->rH:F

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/BubbleTextView;F)F
    .locals 0

    .line 62
    iput p1, p0, Lcom/android/launcher3/BubbleTextView;->rH:F

    return p1
.end method

.method private a(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)V
    .locals 3

    .line 220
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/graphics/DrawableFactory;->get(Landroid/content/Context;)Lcom/android/launcher3/graphics/DrawableFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/graphics/DrawableFactory;->newIcon(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)Lcom/android/launcher3/n;

    move-result-object p1

    .line 221
    invoke-virtual {p2}, Lcom/android/launcher3/aa;->gK()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/n;->setIsDisabled(Z)V

    .line 222
    invoke-direct {p0, p1}, Lcom/android/launcher3/BubbleTextView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 223
    iget-object p1, p2, Lcom/android/launcher3/aa;->title:Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object p1, p2, Lcom/android/launcher3/aa;->xC:Ljava/lang/CharSequence;

    if-eqz p1, :cond_1

    .line 225
    invoke-virtual {p2}, Lcom/android/launcher3/aa;->gK()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 226
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$q;->disabled_app_label:I

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object p2, p2, Lcom/android/launcher3/aa;->xC:Ljava/lang/CharSequence;

    aput-object p2, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    iget-object p1, p2, Lcom/android/launcher3/aa;->xC:Ljava/lang/CharSequence;

    .line 225
    :goto_0
    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/BubbleTextView;I)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lcom/android/launcher3/BubbleTextView;->setTextAlpha(I)V

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/BubbleTextView;)I
    .locals 0

    .line 62
    invoke-direct {p0}, Lcom/android/launcher3/BubbleTextView;->getTextAlpha()I

    move-result p0

    return p0
.end method

.method private getTextAlpha()I
    .locals 1

    .line 462
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getCurrentTextColor()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    return v0
.end method

.method private hd()Z
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rE:Ldef/gs;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic hh()V
    .locals 2

    .line 638
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/bb;

    if-eqz v0, :cond_0

    .line 639
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/bb;

    .line 640
    iget-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    invoke-direct {p0, v1, v0}, Lcom/android/launcher3/BubbleTextView;->a(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$arss02oq1PjuL-PIHaw2-inZmpQ(Lcom/android/launcher3/BubbleTextView;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/launcher3/BubbleTextView;->hh()V

    return-void
.end method

.method private setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    .line 552
    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    .line 553
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    iget v1, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 554
    iget-boolean p1, p0, Lcom/android/launcher3/BubbleTextView;->rD:Z

    if-eqz p1, :cond_0

    .line 555
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->b(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method private setTextAlpha(I)V
    .locals 1

    .line 458
    iget v0, p0, Lcom/android/launcher3/BubbleTextView;->mTextColor:I

    invoke-static {v0, p1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    invoke-super {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public N(I)Lcom/android/launcher3/graphics/PreloadIconDrawable;
    .locals 10

    .line 497
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/ab;

    if-eqz v0, :cond_2

    .line 498
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/ab;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez p1, :cond_0

    .line 500
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$q;->app_downloading_title:I

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, v0, Lcom/android/launcher3/ab;->title:Ljava/lang/CharSequence;

    aput-object v6, v5, v2

    .line 501
    invoke-static {}, Ljava/text/NumberFormat;->getPercentInstance()Ljava/text/NumberFormat;

    move-result-object v2

    int-to-double v6, p1

    const-wide v8, 0x3f847ae147ae147bL    # 0.01

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v8

    invoke-virtual {v2, v6, v7}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v1

    .line 500
    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 502
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$q;->app_waiting_download_title:I

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v5, v0, Lcom/android/launcher3/ab;->title:Ljava/lang/CharSequence;

    aput-object v5, v1, v2

    invoke-virtual {v3, v4, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 499
    :goto_0
    invoke-virtual {p0, v1}, Lcom/android/launcher3/BubbleTextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 504
    iget-object v1, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_2

    .line 506
    iget-object v1, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    instance-of v1, v1, Lcom/android/launcher3/graphics/PreloadIconDrawable;

    if-eqz v1, :cond_1

    .line 507
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    check-cast v0, Lcom/android/launcher3/graphics/PreloadIconDrawable;

    .line 508
    invoke-virtual {v0, p1}, Lcom/android/launcher3/graphics/PreloadIconDrawable;->setLevel(I)Z

    goto :goto_1

    .line 510
    :cond_1
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/graphics/DrawableFactory;->get(Landroid/content/Context;)Lcom/android/launcher3/graphics/DrawableFactory;

    move-result-object v1

    iget-object v0, v0, Lcom/android/launcher3/ab;->zi:Landroid/graphics/Bitmap;

    .line 511
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/graphics/DrawableFactory;->newPendingIcon(Landroid/graphics/Bitmap;Landroid/content/Context;)Lcom/android/launcher3/graphics/PreloadIconDrawable;

    move-result-object v0

    .line 512
    invoke-virtual {v0, p1}, Lcom/android/launcher3/graphics/PreloadIconDrawable;->setLevel(I)Z

    .line 513
    invoke-direct {p0, v0}, Lcom/android/launcher3/BubbleTextView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    return-object v0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public Q(Z)V
    .locals 1

    .line 393
    iget-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rI:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 396
    :cond_0
    iput-boolean p1, p0, Lcom/android/launcher3/BubbleTextView;->rI:Z

    if-eqz p1, :cond_1

    .line 399
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->invalidate()V

    goto :goto_0

    .line 400
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/BubbleTextView;->hd()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 401
    sget-object p1, Lcom/android/launcher3/BubbleTextView;->rL:Landroid/util/Property;

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {p0, p1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    :cond_2
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public R(Z)Landroid/animation/ObjectAnimator;
    .locals 3

    .line 470
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->he()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/android/launcher3/BubbleTextView;->mTextColor:I

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 471
    :goto_0
    sget-object v0, Lcom/android/launcher3/BubbleTextView;->rM:Landroid/util/Property;

    const/4 v2, 0x1

    new-array v2, v2, [I

    aput p1, v2, v1

    invoke-static {p0, v0, v2}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    return-object p1
.end method

.method public S(Z)V
    .locals 2

    .line 482
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/bb;

    if-eqz v0, :cond_2

    .line 483
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/bb;

    .line 484
    invoke-virtual {v0}, Lcom/android/launcher3/bb;->ms()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    .line 486
    invoke-virtual {v0, v1}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 487
    invoke-virtual {v0}, Lcom/android/launcher3/bb;->mt()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v0, 0x64

    .line 489
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->N(I)Lcom/android/launcher3/graphics/PreloadIconDrawable;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    .line 491
    invoke-virtual {v0}, Lcom/android/launcher3/graphics/PreloadIconDrawable;->maybePerformFinishedAnimation()V

    :cond_2
    return-void
.end method

.method public a(Lcom/android/launcher3/aa;Z)V
    .locals 5

    .line 522
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Lcom/android/launcher3/n;

    if-eqz v0, :cond_6

    .line 523
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rE:Ldef/gs;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 524
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/BubbleTextView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/android/launcher3/popup/a;->p(Lcom/android/launcher3/aa;)Ldef/gs;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rE:Ldef/gs;

    .line 525
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rE:Ldef/gs;

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_2

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 527
    :goto_2
    iget-object v4, p0, Lcom/android/launcher3/BubbleTextView;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v4}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v4

    iget-object v4, v4, Lcom/android/launcher3/k;->rF:Ldef/gt;

    iput-object v4, p0, Lcom/android/launcher3/BubbleTextView;->rF:Ldef/gt;

    if-nez v0, :cond_3

    if-eqz p1, :cond_6

    .line 529
    :cond_3
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-static {v4}, Lcom/android/launcher3/graphics/IconPalette;->getBadgePalette(Landroid/content/res/Resources;)Lcom/android/launcher3/graphics/IconPalette;

    move-result-object v4

    iput-object v4, p0, Lcom/android/launcher3/BubbleTextView;->rG:Lcom/android/launcher3/graphics/IconPalette;

    .line 530
    iget-object v4, p0, Lcom/android/launcher3/BubbleTextView;->rG:Lcom/android/launcher3/graphics/IconPalette;

    if-nez v4, :cond_4

    .line 531
    iget-object v4, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    check-cast v4, Lcom/android/launcher3/n;

    invoke-virtual {v4}, Lcom/android/launcher3/n;->getIconPalette()Lcom/android/launcher3/graphics/IconPalette;

    move-result-object v4

    iput-object v4, p0, Lcom/android/launcher3/BubbleTextView;->rG:Lcom/android/launcher3/graphics/IconPalette;

    :cond_4
    if-eqz p2, :cond_5

    xor-int/2addr p1, v0

    if-eqz p1, :cond_5

    .line 534
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->isShown()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 535
    sget-object p1, Lcom/android/launcher3/BubbleTextView;->rL:Landroid/util/Property;

    new-array p2, v2, [F

    aput v3, p2, v1

    invoke-static {p0, p1, p2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    goto :goto_3

    .line 537
    :cond_5
    iput v3, p0, Lcom/android/launcher3/BubbleTextView;->rH:F

    .line 538
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->invalidate()V

    :cond_6
    :goto_3
    return-void
.end method

.method public a(Lcom/android/launcher3/ab;)V
    .locals 5

    .line 591
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_3

    const/4 v0, 0x0

    .line 592
    iput-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rQ:Lcom/android/launcher3/t$d;

    const/4 v0, 0x1

    .line 593
    iput-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rP:Z

    .line 596
    iget-object v0, p1, Lcom/android/launcher3/ab;->zi:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->prepareToDraw()V

    .line 598
    instance-of v0, p1, Lcom/android/launcher3/e;

    if-eqz v0, :cond_0

    .line 599
    check-cast p1, Lcom/android/launcher3/e;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->b(Lcom/android/launcher3/e;)V

    goto :goto_0

    .line 600
    :cond_0
    instance-of v0, p1, Lcom/android/launcher3/bb;

    if-eqz v0, :cond_1

    .line 601
    move-object v0, p1

    check-cast v0, Lcom/android/launcher3/bb;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/bb;)V

    .line 602
    new-instance v0, Lcom/android/launcher3/folder/c;

    iget-object v1, p0, Lcom/android/launcher3/BubbleTextView;->pD:Lcom/android/launcher3/Launcher;

    .line 603
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    iget-object v1, v1, Lcom/android/launcher3/k;->uT:Lcom/android/launcher3/y;

    invoke-direct {v0, v1}, Lcom/android/launcher3/folder/c;-><init>(Lcom/android/launcher3/y;)V

    .line 604
    iget v1, p1, Lcom/android/launcher3/ab;->zh:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/c;->bi(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-wide v0, p1, Lcom/android/launcher3/ab;->tH:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    .line 605
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->pD:Lcom/android/launcher3/Launcher;

    .line 606
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    iget-wide v1, p1, Lcom/android/launcher3/ab;->tH:J

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/Workspace;->x(J)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 608
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    goto :goto_0

    .line 611
    :cond_1
    instance-of v0, p1, Lcom/android/launcher3/model/l;

    if-eqz v0, :cond_2

    .line 612
    check-cast p1, Lcom/android/launcher3/model/l;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/model/l;)V

    :cond_2
    :goto_0
    const/4 p1, 0x0

    .line 615
    iput-boolean p1, p0, Lcom/android/launcher3/BubbleTextView;->rP:Z

    :cond_3
    return-void
.end method

.method public a(Lcom/android/launcher3/bb;)V
    .locals 1

    const/4 v0, 0x0

    .line 181
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/bb;Z)V

    return-void
.end method

.method public a(Lcom/android/launcher3/bb;Z)V
    .locals 1

    .line 185
    iget-object v0, p1, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/BubbleTextView;->a(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)V

    .line 186
    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->setTag(Ljava/lang/Object;)V

    if-nez p2, :cond_0

    .line 187
    invoke-virtual {p1}, Lcom/android/launcher3/bb;->ms()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 188
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/launcher3/BubbleTextView;->S(Z)V

    :cond_1
    const/4 p2, 0x0

    .line 191
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/aa;Z)V

    return-void
.end method

.method public a(Lcom/android/launcher3/model/l;)V
    .locals 1

    .line 211
    iget-object v0, p1, Lcom/android/launcher3/model/l;->zi:Landroid/graphics/Bitmap;

    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/BubbleTextView;->a(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)V

    .line 213
    invoke-super {p0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 216
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->hf()V

    return-void
.end method

.method public b(Landroid/graphics/Rect;)V
    .locals 4

    .line 410
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result v0

    .line 411
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 412
    iget v2, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    add-int/2addr v2, v1

    .line 413
    iget v3, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    add-int/2addr v3, v0

    .line 414
    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method protected b(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    .line 572
    iget-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rC:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 573
    invoke-virtual {p0, p1, v1, v1, v1}, Lcom/android/launcher3/BubbleTextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 575
    :cond_0
    invoke-virtual {p0, v1, p1, v1, v1}, Lcom/android/launcher3/BubbleTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method

.method public b(Lcom/android/launcher3/e;)V
    .locals 1

    .line 195
    iget-object v0, p1, Lcom/android/launcher3/e;->zi:Landroid/graphics/Bitmap;

    invoke-direct {p0, v0, p1}, Lcom/android/launcher3/BubbleTextView;->a(Landroid/graphics/Bitmap;Lcom/android/launcher3/aa;)V

    .line 198
    invoke-super {p0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 201
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->hf()V

    .line 203
    instance-of v0, p1, Lcom/android/launcher3/az;

    if-eqz v0, :cond_0

    .line 204
    move-object v0, p1

    check-cast v0, Lcom/android/launcher3/az;

    .line 205
    iget v0, v0, Lcom/android/launcher3/az;->level:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->N(I)Lcom/android/launcher3/graphics/PreloadIconDrawable;

    :cond_0
    const/4 v0, 0x0

    .line 207
    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/BubbleTextView;->a(Lcom/android/launcher3/aa;Z)V

    return-void
.end method

.method public cancelLongPress()V
    .locals 1

    .line 476
    invoke-super {p0}, Landroid/widget/TextView;->cancelLongPress()V

    .line 478
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    return-void
.end method

.method protected d(Landroid/graphics/Canvas;)V
    .locals 0

    .line 366
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected e(Landroid/graphics/Canvas;)V
    .locals 11

    .line 380
    iget-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rI:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/android/launcher3/BubbleTextView;->hd()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/BubbleTextView;->rH:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rK:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->b(Landroid/graphics/Rect;)V

    .line 382
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rJ:Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getPaddingTop()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Point;->set(II)V

    .line 383
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getScrollX()I

    move-result v0

    .line 384
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getScrollY()I

    move-result v1

    int-to-float v2, v0

    int-to-float v3, v1

    .line 385
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 386
    iget-object v4, p0, Lcom/android/launcher3/BubbleTextView;->rF:Ldef/gt;

    iget-object v6, p0, Lcom/android/launcher3/BubbleTextView;->rG:Lcom/android/launcher3/graphics/IconPalette;

    iget-object v7, p0, Lcom/android/launcher3/BubbleTextView;->rE:Ldef/gs;

    iget-object v8, p0, Lcom/android/launcher3/BubbleTextView;->rK:Landroid/graphics/Rect;

    iget v9, p0, Lcom/android/launcher3/BubbleTextView;->rH:F

    iget-object v10, p0, Lcom/android/launcher3/BubbleTextView;->rJ:Landroid/graphics/Point;

    move-object v5, p1

    invoke-virtual/range {v4 .. v10}, Ldef/gt;->a(Landroid/graphics/Canvas;Lcom/android/launcher3/graphics/IconPalette;Ldef/gs;Landroid/graphics/Rect;FLandroid/graphics/Point;)V

    neg-int v0, v0

    int-to-float v0, v0

    neg-int v1, v1

    int-to-float v1, v1

    .line 388
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_1
    return-void
.end method

.method public getBadgePalette()Lcom/android/launcher3/graphics/IconPalette;
    .locals 1

    .line 545
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rG:Lcom/android/launcher3/graphics/IconPalette;

    return-object v0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getIconSize()I
    .locals 1

    .line 646
    iget v0, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    return v0
.end method

.method hc()V
    .locals 1

    const/4 v0, 0x0

    .line 334
    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->setPressed(Z)V

    .line 335
    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->setStayPressed(Z)V

    return-void
.end method

.method public he()Z
    .locals 5

    .line 444
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/folder/FolderIcon;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 445
    :goto_0
    instance-of v1, v0, Lcom/android/launcher3/aa;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/android/launcher3/aa;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_3

    .line 446
    iget-wide v0, v0, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v2, -0x65

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v0, 0x1

    :goto_3
    return v0
.end method

.method public hf()V
    .locals 2

    .line 623
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rQ:Lcom/android/launcher3/t$d;

    if-eqz v0, :cond_0

    .line 624
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rQ:Lcom/android/launcher3/t$d;

    invoke-virtual {v0}, Lcom/android/launcher3/t$d;->cancel()V

    const/4 v0, 0x0

    .line 625
    iput-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rQ:Lcom/android/launcher3/t$d;

    .line 627
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/ab;

    if-eqz v0, :cond_1

    .line 628
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/ab;

    .line 629
    iget-boolean v1, v0, Lcom/android/launcher3/ab;->zj:Z

    if-eqz v1, :cond_1

    .line 630
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v1

    .line 631
    invoke-virtual {v1, p0, v0}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/t$e;Lcom/android/launcher3/ab;)Lcom/android/launcher3/t$d;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rQ:Lcom/android/launcher3/t$d;

    :cond_1
    return-void
.end method

.method public hg()V
    .locals 1

    .line 637
    new-instance v0, Lcom/android/launcher3/-$$Lambda$BubbleTextView$arss02oq1PjuL-PIHaw2-inZmpQ;

    invoke-direct {v0, p0}, Lcom/android/launcher3/-$$Lambda$BubbleTextView$arss02oq1PjuL-PIHaw2-inZmpQ;-><init>(Lcom/android/launcher3/BubbleTextView;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onCreateDrawableState(I)[I
    .locals 1

    add-int/lit8 p1, p1, 0x1

    .line 255
    invoke-super {p0, p1}, Landroid/widget/TextView;->onCreateDrawableState(I)[I

    move-result-object p1

    .line 256
    iget-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rN:Z

    if-eqz v0, :cond_0

    .line 257
    sget-object v0, Lcom/android/launcher3/BubbleTextView;->ru:[I

    invoke-static {p1, v0}, Lcom/android/launcher3/BubbleTextView;->mergeDrawableStates([I[I)[I

    :cond_0
    return-object p1
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 371
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 372
    invoke-virtual {p0, p1}, Lcom/android/launcher3/BubbleTextView;->e(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 340
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 342
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    if-nez p1, :cond_0

    .line 343
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rx:Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->createMediumDropShadow(Lcom/android/launcher3/BubbleTextView;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x1

    .line 355
    iput-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rO:Z

    .line 356
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    const/4 p2, 0x0

    .line 358
    iput-object p2, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    const/4 p2, 0x0

    .line 359
    iput-boolean p2, p0, Lcom/android/launcher3/BubbleTextView;->rO:Z

    .line 360
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->refreshDrawableState()V

    return p1
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 419
    iget-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rv:Z

    if-eqz v0, :cond_0

    .line 420
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 421
    iget v1, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getCompoundDrawablePadding()I

    move-result v2

    add-int/2addr v1, v2

    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v2, v0

    float-to-double v2, v2

    .line 422
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    add-int/2addr v1, v0

    .line 423
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 424
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getPaddingRight()I

    move-result v1

    .line 425
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getPaddingBottom()I

    move-result v3

    .line 424
    invoke-virtual {p0, v2, v0, v1, v3}, Lcom/android/launcher3/BubbleTextView;->setPadding(IIII)V

    .line 427
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 271
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 274
    iget-object v1, p0, Lcom/android/launcher3/BubbleTextView;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {v1, p1}, Lcom/android/launcher3/bd;->l(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 275
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0}, Lcom/android/launcher3/h;->cancelLongPress()V

    const/4 v0, 0x1

    .line 279
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 304
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/android/launcher3/BubbleTextView;->rz:F

    invoke-static {p0, v1, p1, v2}, Lcom/android/launcher3/bf;->pointInView(Landroid/view/View;FFF)Z

    move-result p1

    if-nez p1, :cond_3

    .line 305
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 297
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->isPressed()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 298
    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    .line 301
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->cancelLongPress()V

    goto :goto_0

    .line 284
    :pswitch_2
    iget-boolean p1, p0, Lcom/android/launcher3/BubbleTextView;->rB:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    if-nez p1, :cond_2

    .line 285
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rx:Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->createMediumDropShadow(Lcom/android/launcher3/BubbleTextView;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    .line 289
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->ry:Lcom/android/launcher3/bd;

    invoke-virtual {p1}, Lcom/android/launcher3/bd;->mv()Z

    move-result p1

    if-nez p1, :cond_3

    .line 290
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {p1}, Lcom/android/launcher3/h;->hO()V

    :cond_3
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public refreshDrawableState()V
    .locals 1

    .line 248
    iget-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rO:Z

    if-nez v0, :cond_0

    .line 249
    invoke-super {p0}, Landroid/widget/TextView;->refreshDrawableState()V

    :cond_0
    return-void
.end method

.method public requestLayout()V
    .locals 1

    .line 581
    iget-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rP:Z

    if-nez v0, :cond_0

    .line 582
    invoke-super {p0}, Landroid/widget/TextView;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setIconVisible(Z)V
    .locals 3

    .line 560
    iput-boolean p1, p0, Lcom/android/launcher3/BubbleTextView;->rD:Z

    const/4 v0, 0x1

    .line 561
    iput-boolean v0, p0, Lcom/android/launcher3/BubbleTextView;->rP:Z

    .line 562
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->mIcon:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 564
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 565
    iget p1, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    iget v2, p0, Lcom/android/launcher3/BubbleTextView;->mIconSize:I

    invoke-virtual {v0, v1, v1, p1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 567
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/launcher3/BubbleTextView;->b(Landroid/graphics/drawable/Drawable;)V

    .line 568
    iput-boolean v1, p0, Lcom/android/launcher3/BubbleTextView;->rP:Z

    return-void
.end method

.method public setLongPressTimeout(I)V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rw:Lcom/android/launcher3/h;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/h;->setLongPressTimeout(I)V

    return-void
.end method

.method public setStayPressed(Z)V
    .locals 1

    .line 313
    iput-boolean p1, p0, Lcom/android/launcher3/BubbleTextView;->rN:Z

    if-nez p1, :cond_0

    .line 315
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->recycleShadowBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    .line 316
    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 318
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    if-nez p1, :cond_1

    .line 319
    iget-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rx:Lcom/android/launcher3/graphics/HolographicOutlineHelper;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/graphics/HolographicOutlineHelper;->createMediumDropShadow(Lcom/android/launcher3/BubbleTextView;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    .line 324
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 325
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/BubbleTextView$a;

    if-eqz v0, :cond_2

    .line 326
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/BubbleTextView$a;

    iget-object v0, p0, Lcom/android/launcher3/BubbleTextView;->rA:Landroid/graphics/Bitmap;

    invoke-interface {p1, p0, v0}, Lcom/android/launcher3/BubbleTextView$a;->setPressedIcon(Lcom/android/launcher3/BubbleTextView;Landroid/graphics/Bitmap;)V

    .line 330
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/BubbleTextView;->refreshDrawableState()V

    return-void
.end method

.method public setTag(Ljava/lang/Object;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 241
    move-object v0, p1

    check-cast v0, Lcom/android/launcher3/aa;

    invoke-static {v0}, Lcom/android/launcher3/LauncherModel;->e(Lcom/android/launcher3/aa;)V

    .line 243
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public setTextColor(I)V
    .locals 0

    .line 432
    iput p1, p0, Lcom/android/launcher3/BubbleTextView;->mTextColor:I

    .line 433
    invoke-super {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public setTextColor(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 438
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/BubbleTextView;->mTextColor:I

    .line 439
    invoke-super {p0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public setTextVisibility(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 451
    iget p1, p0, Lcom/android/launcher3/BubbleTextView;->mTextColor:I

    invoke-super {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 453
    invoke-direct {p0, p1}, Lcom/android/launcher3/BubbleTextView;->setTextAlpha(I)V

    :goto_0
    return-void
.end method
