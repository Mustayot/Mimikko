.class public Lcom/dd/processbutton/iml/ActionProcessButton;
.super Lcom/dd/processbutton/ProcessButton;
.source "ActionProcessButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dd/processbutton/iml/ActionProcessButton$a;,
        Lcom/dd/processbutton/iml/ActionProcessButton$Mode;
    }
.end annotation


# instance fields
.field private aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

.field private aRp:Lcom/dd/processbutton/iml/ActionProcessButton$Mode;

.field private aRq:I

.field private aRr:I

.field private mColor1:I

.field private mColor2:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lcom/dd/processbutton/ProcessButton;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-direct {p0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/ProcessButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 65
    invoke-direct {p0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3}, Lcom/dd/processbutton/ProcessButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 70
    invoke-direct {p0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->init(Landroid/content/Context;)V

    return-void
.end method

.method private GG()V
    .locals 5

    .line 143
    sget v0, Lcom/dd/processbutton/b$c;->layer_padding:I

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getDimension(I)F

    move-result v0

    float-to-double v0, v0

    .line 144
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMeasuredHeight()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v0

    double-to-int v0, v2

    .line 145
    iget-object v1, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMeasuredHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v0, v2, v3}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->setBounds(IIII)V

    return-void
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    .line 74
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 76
    sget-object v0, Lcom/dd/processbutton/iml/ActionProcessButton$Mode;->ENDLESS:Lcom/dd/processbutton/iml/ActionProcessButton$Mode;

    iput-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRp:Lcom/dd/processbutton/iml/ActionProcessButton$Mode;

    .line 78
    sget v0, Lcom/dd/processbutton/b$b;->holo_blue_bright:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->mColor1:I

    .line 79
    sget v0, Lcom/dd/processbutton/b$b;->holo_green_light:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->mColor2:I

    .line 80
    sget v0, Lcom/dd/processbutton/b$b;->holo_orange_light:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRq:I

    .line 81
    sget v0, Lcom/dd/processbutton/b$b;->holo_red_light:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRr:I

    return-void
.end method

.method private m(Landroid/graphics/Canvas;)V
    .locals 8

    .line 120
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getProgress()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMaxProgress()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 121
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    .line 124
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMeasuredHeight()I

    move-result v0

    int-to-double v2, v0

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMeasuredHeight()I

    move-result v0

    int-to-double v4, v0

    const-wide v6, 0x3fa999999999999aL    # 0.05

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v4

    double-to-int v0, v2

    .line 125
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getProgressDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getMeasuredHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 126
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getProgressDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private n(Landroid/graphics/Canvas;)V
    .locals 5

    .line 130
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

    if-nez v0, :cond_0

    .line 131
    new-instance v0, Lcom/dd/processbutton/iml/ActionProcessButton$a;

    invoke-direct {v0, p0}, Lcom/dd/processbutton/iml/ActionProcessButton$a;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

    .line 132
    invoke-direct {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->GG()V

    .line 133
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

    iget v1, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->mColor1:I

    iget v2, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->mColor2:I

    iget v3, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRq:I

    iget v4, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRr:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->setColorScheme(IIII)V

    .line 134
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

    invoke-virtual {v0}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->start()V

    .line 137
    :cond_0
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getProgress()I

    move-result v0

    if-lez v0, :cond_1

    .line 138
    iget-object v0, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

    invoke-virtual {v0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton$a;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public l(Landroid/graphics/Canvas;)V
    .locals 2

    .line 97
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getNormalDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->getNormalDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/iml/ActionProcessButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 101
    :cond_0
    sget-object v0, Lcom/dd/processbutton/iml/ActionProcessButton$1;->aRs:[I

    iget-object v1, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRp:Lcom/dd/processbutton/iml/ActionProcessButton$Mode;

    invoke-virtual {v1}, Lcom/dd/processbutton/iml/ActionProcessButton$Mode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 106
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->m(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 103
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/dd/processbutton/iml/ActionProcessButton;->n(Landroid/graphics/Canvas;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 113
    invoke-super {p0, p1, p2, p3, p4}, Lcom/dd/processbutton/ProcessButton;->onSizeChanged(IIII)V

    .line 114
    iget-object p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRo:Lcom/dd/processbutton/iml/ActionProcessButton$a;

    if-eqz p1, :cond_0

    .line 115
    invoke-direct {p0}, Lcom/dd/processbutton/iml/ActionProcessButton;->GG()V

    :cond_0
    return-void
.end method

.method public setColorScheme(IIII)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->mColor1:I

    .line 90
    iput p2, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->mColor2:I

    .line 91
    iput p3, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRq:I

    .line 92
    iput p4, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRr:I

    return-void
.end method

.method public setMode(Lcom/dd/processbutton/iml/ActionProcessButton$Mode;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/dd/processbutton/iml/ActionProcessButton;->aRp:Lcom/dd/processbutton/iml/ActionProcessButton$Mode;

    return-void
.end method
