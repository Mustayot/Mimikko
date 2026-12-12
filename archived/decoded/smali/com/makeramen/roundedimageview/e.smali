.class public final Lcom/makeramen/roundedimageview/e;
.super Ljava/lang/Object;
.source "RoundedTransformationBuilder.java"


# instance fields
.field private aSJ:Landroid/widget/ImageView$ScaleType;

.field private bHc:Z

.field private bHd:F

.field private bHe:Landroid/content/res/ColorStateList;

.field private bHk:[F

.field private final bHr:Landroid/util/DisplayMetrics;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 33
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHk:[F

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/makeramen/roundedimageview/e;->bHc:Z

    const/4 v0, 0x0

    .line 36
    iput v0, p0, Lcom/makeramen/roundedimageview/e;->bHd:F

    const/high16 v0, -0x1000000

    .line 38
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHe:Landroid/content/res/ColorStateList;

    .line 39
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    iput-object v0, p0, Lcom/makeramen/roundedimageview/e;->aSJ:Landroid/widget/ImageView$ScaleType;

    .line 42
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iput-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHr:Landroid/util/DisplayMetrics;

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static synthetic a(Lcom/makeramen/roundedimageview/e;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/makeramen/roundedimageview/e;->bHc:Z

    return p0
.end method

.method static synthetic b(Lcom/makeramen/roundedimageview/e;)Landroid/content/res/ColorStateList;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/makeramen/roundedimageview/e;->bHe:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method static synthetic c(Lcom/makeramen/roundedimageview/e;)F
    .locals 0

    .line 28
    iget p0, p0, Lcom/makeramen/roundedimageview/e;->bHd:F

    return p0
.end method

.method static synthetic d(Lcom/makeramen/roundedimageview/e;)[F
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/makeramen/roundedimageview/e;->bHk:[F

    return-object p0
.end method

.method static synthetic e(Lcom/makeramen/roundedimageview/e;)Landroid/widget/ImageView$ScaleType;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/makeramen/roundedimageview/e;->aSJ:Landroid/widget/ImageView$ScaleType;

    return-object p0
.end method


# virtual methods
.method public WX()Lcom/squareup/picasso/Transformation;
    .locals 1

    .line 160
    new-instance v0, Lcom/makeramen/roundedimageview/e$1;

    invoke-direct {v0, p0}, Lcom/makeramen/roundedimageview/e$1;-><init>(Lcom/makeramen/roundedimageview/e;)V

    return-object v0
.end method

.method public aA(F)Lcom/makeramen/roundedimageview/e;
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHr:Landroid/util/DisplayMetrics;

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    iput p1, p0, Lcom/makeramen/roundedimageview/e;->bHd:F

    return-object p0
.end method

.method public ax(F)Lcom/makeramen/roundedimageview/e;
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHk:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 58
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHk:[F

    const/4 v1, 0x1

    aput p1, v0, v1

    .line 59
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHk:[F

    const/4 v1, 0x2

    aput p1, v0, v1

    .line 60
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHk:[F

    const/4 v1, 0x3

    aput p1, v0, v1

    return-object p0
.end method

.method public ay(F)Lcom/makeramen/roundedimageview/e;
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHr:Landroid/util/DisplayMetrics;

    const/4 v1, 0x1

    .line 84
    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    .line 83
    invoke-virtual {p0, p1}, Lcom/makeramen/roundedimageview/e;->ax(F)Lcom/makeramen/roundedimageview/e;

    move-result-object p1

    return-object p1
.end method

.method public az(F)Lcom/makeramen/roundedimageview/e;
    .locals 0

    .line 106
    iput p1, p0, Lcom/makeramen/roundedimageview/e;->bHd:F

    return-object p0
.end method

.method public b(Landroid/content/res/ColorStateList;)Lcom/makeramen/roundedimageview/e;
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/makeramen/roundedimageview/e;->bHe:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method public c(Landroid/widget/ImageView$ScaleType;)Lcom/makeramen/roundedimageview/e;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/makeramen/roundedimageview/e;->aSJ:Landroid/widget/ImageView$ScaleType;

    return-object p0
.end method

.method public cz(Z)Lcom/makeramen/roundedimageview/e;
    .locals 0

    .line 150
    iput-boolean p1, p0, Lcom/makeramen/roundedimageview/e;->bHc:Z

    return-object p0
.end method

.method public j(IF)Lcom/makeramen/roundedimageview/e;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHk:[F

    aput p2, v0, p1

    return-object p0
.end method

.method public jf(I)Lcom/makeramen/roundedimageview/e;
    .locals 0

    .line 128
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/makeramen/roundedimageview/e;->bHe:Landroid/content/res/ColorStateList;

    return-object p0
.end method

.method public k(IF)Lcom/makeramen/roundedimageview/e;
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/makeramen/roundedimageview/e;->bHr:Landroid/util/DisplayMetrics;

    const/4 v1, 0x1

    .line 96
    invoke-static {v1, p2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    .line 95
    invoke-virtual {p0, p1, p2}, Lcom/makeramen/roundedimageview/e;->j(IF)Lcom/makeramen/roundedimageview/e;

    move-result-object p1

    return-object p1
.end method
