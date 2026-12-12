.class public Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;
.super Landroid/widget/LinearLayout;
.source "ShadowLayerView.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/a;


# instance fields
.field private crV:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;

.field private crW:Landroid/graphics/drawable/ColorDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 27
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 36
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 37
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->init()V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 0

    return-void
.end method

.method public aca()V
    .locals 3

    .line 54
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->crV:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;

    .line 55
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$f;->mimikko_launcher_shadow_layer_bg:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->crW:Landroid/graphics/drawable/ColorDrawable;

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->crW:Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 58
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->alS()V

    return-void
.end method

.method public acf()V
    .locals 0

    return-void
.end method

.method public alS()V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->crW:Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    return-void
.end method

.method public fB(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public getAnimationDrawable()Landroid/graphics/drawable/ColorDrawable;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->crW:Landroid/graphics/drawable/ColorDrawable;

    return-object v0
.end method

.method public getAnimationView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public init()V
    .locals 0

    .line 42
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->abY()V

    .line 43
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->aca()V

    .line 44
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->acf()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 63
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 64
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->alT()Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->crV:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->a(Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 69
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 70
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->alT()Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;->crV:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->b(Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;)V

    return-void
.end method

.method public onFinish()V
    .locals 0

    return-void
.end method
