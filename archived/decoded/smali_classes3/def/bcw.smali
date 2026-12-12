.class public Ldef/bcw;
.super Ljava/lang/Object;
.source "DisplayUtils.java"


# static fields
.field private static cEL:Z = false

.field public static cGQ:I

.field public static cGR:I

.field private static cGS:F

.field private static cGT:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static X(Landroid/app/Activity;)V
    .locals 3

    .line 37
    sget-boolean v0, Ldef/bcw;->cEL:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 38
    sput-boolean v0, Ldef/bcw;->cEL:Z

    .line 40
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 41
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 43
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_1

    .line 44
    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    goto :goto_0

    .line 46
    :cond_1
    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 49
    :goto_0
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput p0, Ldef/bcw;->cGQ:I

    .line 50
    iget p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput p0, Ldef/bcw;->cGR:I

    .line 51
    iget p0, v0, Landroid/util/DisplayMetrics;->density:F

    sput p0, Ldef/bcw;->cGS:F

    .line 52
    iget p0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    sput p0, Ldef/bcw;->cGT:F

    return-void
.end method

.method public static bh(F)I
    .locals 1

    .line 56
    sget v0, Ldef/bcw;->cGS:F

    div-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public static bi(F)I
    .locals 1

    .line 64
    sget v0, Ldef/bcw;->cGT:F

    div-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public static bj(F)I
    .locals 1

    .line 68
    sget v0, Ldef/bcw;->cGT:F

    mul-float p0, p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public static dip2px(F)I
    .locals 1

    .line 60
    sget v0, Ldef/bcw;->cGS:F

    mul-float p0, p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method
