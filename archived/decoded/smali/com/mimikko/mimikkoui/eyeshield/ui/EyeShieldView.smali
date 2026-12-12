.class public Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;
.super Landroid/view/View;
.source "EyeShieldView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "EyeShieldView"

.field private static final bVK:F = 102.0f

.field private static final bVL:F = 204.0f


# instance fields
.field private bVM:I

.field private bVN:I

.field private bVO:I

.field private bVP:Landroid/view/WindowManager$LayoutParams;

.field private bVQ:I

.field private bVR:I

.field private bVS:Z

.field private bVT:I

.field private bVU:Z

.field private bVu:Landroid/view/WindowManager;

.field private mColor:I

.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 58
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p2, -0x1000000

    .line 33
    iput p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVM:I

    .line 59
    new-instance p2, Landroid/graphics/Paint;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    .line 60
    iget-object p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 61
    invoke-static {p1}, Ldef/bgp;->fW(Landroid/content/Context;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVS:Z

    .line 62
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dG(Landroid/content/Context;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVU:Z

    .line 63
    invoke-static {}, Lcom/mimikko/mimikkoui/eyeshield/c;->abP()Lcom/mimikko/mimikkoui/eyeshield/c;

    move-result-object p2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/mimikko/mimikkoui/eyeshield/c;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVu:Landroid/view/WindowManager;

    .line 64
    invoke-static {p1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVT:I

    .line 65
    invoke-static {p1}, Ldef/bhk;->gk(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object p1

    .line 66
    iget p2, p1, Landroid/graphics/Point;->x:I

    iput p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVQ:I

    .line 67
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVU:Z

    if-eqz p2, :cond_0

    iget p1, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    iget p1, p1, Landroid/graphics/Point;->y:I

    iget p2, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVT:I

    add-int/2addr p1, p2

    :goto_0
    iput p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVR:I

    return-void
.end method


# virtual methods
.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    .line 85
    invoke-static {p1}, Ldef/bgp;->a(Landroid/content/res/Configuration;)Z

    move-result p1

    .line 86
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVS:Z

    if-eq v0, p1, :cond_4

    .line 87
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVS:Z

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVS:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVQ:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVR:I

    :goto_0
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 89
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVS:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVR:I

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVQ:I

    :goto_1
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 90
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVS:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVU:Z

    if-nez v0, :cond_2

    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVT:I

    neg-int v0, v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 91
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVS:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVU:Z

    if-nez v0, :cond_3

    iget v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVT:I

    neg-int v1, v0

    :cond_3
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 92
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVu:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVP:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p0, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    return-void

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVO:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVM:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVN:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    return-void
.end method

.method public setColor(I)V
    .locals 0

    .line 98
    iput p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->mColor:I

    .line 99
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->invalidate()V

    return-void
.end method

.method public setColorAlpha(F)V
    .locals 1

    const/high16 v0, 0x42cc0000    # 102.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 103
    iput p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVO:I

    .line 104
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->invalidate()V

    return-void
.end method

.method public setMaskAlpha(F)V
    .locals 1

    const/high16 v0, 0x434c0000    # 204.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 108
    iput p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVN:I

    .line 109
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->invalidate()V

    return-void
.end method

.method public setWindowLayoutParams(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->bVP:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method
