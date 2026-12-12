.class public Ldef/clx;
.super Ljava/lang/Object;
.source "SkinCompatThemeUtils.java"


# static fields
.field static final ACTIVATED_STATE_SET:[I

.field static final CHECKED_STATE_SET:[I

.field static final DISABLED_STATE_SET:[I

.field static final EMPTY_STATE_SET:[I

.field static final ENABLED_STATE_SET:[I

.field static final FOCUSED_STATE_SET:[I

.field static final HOVERED_STATE_SET:[I

.field static final NOT_PRESSED_OR_FOCUSED_STATE_SET:[I

.field static final PRESSED_STATE_SET:[I

.field static final SELECTED_STATE_SET:[I

.field private static final TEMP_ARRAY:[I

.field private static final TL_TYPED_VALUE:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/util/TypedValue;",
            ">;"
        }
    .end annotation
.end field

.field static final WINDOW_FOCUSED_STATE_SET:[I

.field static final egZ:[I

.field static final eha:[I

.field static final ehb:[I

.field private static final ehc:[I

.field private static final ehd:[I

.field private static final ehe:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 20
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Ldef/clx;->TL_TYPED_VALUE:Ljava/lang/ThreadLocal;

    const/4 v0, 0x1

    .line 22
    new-array v1, v0, [I

    const/4 v2, 0x0

    const v3, -0x101009e

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->DISABLED_STATE_SET:[I

    .line 23
    new-array v1, v0, [I

    const v3, 0x101009e

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->ENABLED_STATE_SET:[I

    .line 24
    new-array v1, v0, [I

    const v3, 0x101009d

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->WINDOW_FOCUSED_STATE_SET:[I

    .line 25
    new-array v1, v0, [I

    const v3, 0x101009c

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->FOCUSED_STATE_SET:[I

    .line 26
    new-array v1, v0, [I

    const v3, 0x10102fe

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->ACTIVATED_STATE_SET:[I

    .line 27
    new-array v1, v0, [I

    const v3, 0x101031b

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->egZ:[I

    .line 28
    new-array v1, v0, [I

    const v3, 0x1010367

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->HOVERED_STATE_SET:[I

    .line 29
    new-array v1, v0, [I

    const v3, 0x1010368

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->eha:[I

    .line 30
    new-array v1, v0, [I

    const v3, 0x1010369

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->ehb:[I

    .line 31
    new-array v1, v0, [I

    const v3, 0x10100a7

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->PRESSED_STATE_SET:[I

    .line 32
    new-array v1, v0, [I

    const v3, 0x10100a0

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->CHECKED_STATE_SET:[I

    .line 33
    new-array v1, v0, [I

    const v3, 0x10100a1

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->SELECTED_STATE_SET:[I

    const/4 v1, 0x2

    .line 34
    new-array v1, v1, [I

    fill-array-data v1, :array_0

    sput-object v1, Ldef/clx;->NOT_PRESSED_OR_FOCUSED_STATE_SET:[I

    .line 36
    new-array v1, v2, [I

    sput-object v1, Ldef/clx;->EMPTY_STATE_SET:[I

    .line 38
    new-array v1, v0, [I

    sput-object v1, Ldef/clx;->TEMP_ARRAY:[I

    .line 40
    new-array v1, v0, [I

    sget v3, Landroid/support/v7/appcompat/R$attr;->colorPrimary:I

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->ehc:[I

    .line 43
    new-array v1, v0, [I

    sget v3, Landroid/support/v7/appcompat/R$attr;->colorPrimaryDark:I

    aput v3, v1, v2

    sput-object v1, Ldef/clx;->ehd:[I

    .line 46
    new-array v0, v0, [I

    sget v1, Landroid/support/v7/appcompat/R$attr;->colorAccent:I

    aput v1, v0, v2

    sput-object v0, Ldef/clx;->ehe:[I

    return-void

    :array_0
    .array-data 4
        -0x10100a7
        -0x101009c
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static b(Landroid/content/Context;[I)I
    .locals 0

    .line 76
    invoke-virtual {p0, p1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 p1, 0x0

    .line 77
    invoke-virtual {p0, p1, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    .line 78
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return p1
.end method

.method public static getDisabledThemeAttrColor(Landroid/content/Context;I)I
    .locals 4

    .line 111
    invoke-static {p0, p1}, Ldef/clx;->getThemeAttrColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 114
    sget-object p0, Ldef/clx;->DISABLED_STATE_SET:[I

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    invoke-virtual {v0, p0, p1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p0

    return p0

    .line 118
    :cond_0
    invoke-static {}, Ldef/clx;->getTypedValue()Landroid/util/TypedValue;

    move-result-object v0

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x1010033

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 121
    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    move-result v0

    .line 123
    invoke-static {p0, p1, v0}, Ldef/clx;->getThemeAttrColor(Landroid/content/Context;IF)I

    move-result p0

    return p0
.end method

.method public static getThemeAttrColor(Landroid/content/Context;I)I
    .locals 2

    .line 83
    sget-object v0, Ldef/clx;->TEMP_ARRAY:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 84
    sget-object p1, Ldef/clx;->TEMP_ARRAY:[I

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 86
    :try_start_0
    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    invoke-static {p0, v0}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return v1

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p0
.end method

.method static getThemeAttrColor(Landroid/content/Context;IF)I
    .locals 0

    .line 137
    invoke-static {p0, p1}, Ldef/clx;->getThemeAttrColor(Landroid/content/Context;I)I

    move-result p0

    .line 138
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    int-to-float p1, p1

    mul-float p1, p1, p2

    .line 139
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p0, p1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p0

    return p0
.end method

.method public static getThemeAttrColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 2

    .line 97
    sget-object v0, Ldef/clx;->TEMP_ARRAY:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 98
    sget-object p1, Ldef/clx;->TEMP_ARRAY:[I

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 100
    :try_start_0
    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    if-eqz v1, :cond_0

    .line 102
    invoke-static {p0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0

    :catchall_0
    move-exception p0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p0
.end method

.method private static getTypedValue()Landroid/util/TypedValue;
    .locals 2

    .line 128
    sget-object v0, Ldef/clx;->TL_TYPED_VALUE:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/TypedValue;

    if-nez v0, :cond_0

    .line 130
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 131
    sget-object v1, Ldef/clx;->TL_TYPED_VALUE:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    return-object v0
.end method

.method public static hU(Landroid/content/Context;)I
    .locals 1

    .line 51
    sget-object v0, Ldef/clx;->ehc:[I

    invoke-static {p0, v0}, Ldef/clx;->b(Landroid/content/Context;[I)I

    move-result p0

    return p0
.end method

.method public static hV(Landroid/content/Context;)I
    .locals 1

    .line 55
    sget-object v0, Ldef/clx;->ehd:[I

    invoke-static {p0, v0}, Ldef/clx;->b(Landroid/content/Context;[I)I

    move-result p0

    return p0
.end method

.method public static hW(Landroid/content/Context;)I
    .locals 1

    .line 59
    sget-object v0, Ldef/clx;->ehe:[I

    invoke-static {p0, v0}, Ldef/clx;->b(Landroid/content/Context;[I)I

    move-result p0

    return p0
.end method

.method public static hX(Landroid/content/Context;)I
    .locals 3

    const/4 v0, 0x1

    .line 63
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x1010036

    aput v2, v0, v1

    invoke-static {p0, v0}, Ldef/clx;->b(Landroid/content/Context;[I)I

    move-result p0

    return p0
.end method

.method public static hY(Landroid/content/Context;)I
    .locals 3
    .annotation build Landroid/support/annotation/RequiresApi;
        api = 0x15
    .end annotation

    const/4 v0, 0x1

    .line 68
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x1010451

    aput v2, v0, v1

    invoke-static {p0, v0}, Ldef/clx;->b(Landroid/content/Context;[I)I

    move-result p0

    return p0
.end method

.method public static hZ(Landroid/content/Context;)I
    .locals 3

    const/4 v0, 0x1

    .line 72
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x1010054

    aput v2, v0, v1

    invoke-static {p0, v0}, Ldef/clx;->b(Landroid/content/Context;[I)I

    move-result p0

    return p0
.end method
