.class public Lcom/dd/processbutton/FlatButton;
.super Landroid/widget/Button;
.source "FlatButton.java"


# instance fields
.field private aRe:Landroid/graphics/drawable/StateListDrawable;

.field private aRf:Ljava/lang/CharSequence;

.field private cornerRadius:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 31
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, v0}, Lcom/dd/processbutton/FlatButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/FlatButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/FlatButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private a(Landroid/content/res/TypedArray;)Landroid/graphics/drawable/LayerDrawable;
    .locals 4

    .line 69
    sget v0, Lcom/dd/processbutton/b$d;->rect_normal:I

    .line 70
    invoke-virtual {p0, v0}, Lcom/dd/processbutton/FlatButton;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x0

    .line 73
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    .line 74
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getCornerRadius()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 76
    sget v2, Lcom/dd/processbutton/b$b;->blue_pressed:I

    invoke-virtual {p0, v2}, Lcom/dd/processbutton/FlatButton;->getColor(I)I

    move-result v2

    .line 77
    sget v3, Lcom/dd/processbutton/b$f;->FlatButton_pb_colorPressed:I

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 78
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v1, 0x1

    .line 81
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    .line 82
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getCornerRadius()F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 84
    sget v2, Lcom/dd/processbutton/b$b;->blue_normal:I

    invoke-virtual {p0, v2}, Lcom/dd/processbutton/FlatButton;->getColor(I)I

    move-result v2

    .line 85
    sget v3, Lcom/dd/processbutton/b$f;->FlatButton_pb_colorNormal:I

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 86
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method private a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 45
    sget-object v0, Lcom/dd/processbutton/b$f;->FlatButton:[I

    invoke-virtual {p0, p1, p2, v0}, Lcom/dd/processbutton/FlatButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 52
    :cond_0
    :try_start_0
    sget p2, Lcom/dd/processbutton/b$c;->corner_radius:I

    invoke-virtual {p0, p2}, Lcom/dd/processbutton/FlatButton;->getDimension(I)F

    move-result p2

    .line 53
    sget v0, Lcom/dd/processbutton/b$f;->FlatButton_pb_cornerRadius:I

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/dd/processbutton/FlatButton;->cornerRadius:F

    .line 55
    iget-object p2, p0, Lcom/dd/processbutton/FlatButton;->aRe:Landroid/graphics/drawable/StateListDrawable;

    const/4 v0, 0x1

    new-array v1, v0, [I

    const v2, 0x10100a7

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 56
    invoke-direct {p0, p1}, Lcom/dd/processbutton/FlatButton;->b(Landroid/content/res/TypedArray;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 55
    invoke-virtual {p2, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 57
    iget-object p2, p0, Lcom/dd/processbutton/FlatButton;->aRe:Landroid/graphics/drawable/StateListDrawable;

    new-array v1, v0, [I

    const v2, 0x101009c

    aput v2, v1, v3

    .line 58
    invoke-direct {p0, p1}, Lcom/dd/processbutton/FlatButton;->b(Landroid/content/res/TypedArray;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 57
    invoke-virtual {p2, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 59
    iget-object p2, p0, Lcom/dd/processbutton/FlatButton;->aRe:Landroid/graphics/drawable/StateListDrawable;

    new-array v0, v0, [I

    const v1, 0x10100a1

    aput v1, v0, v3

    .line 60
    invoke-direct {p0, p1}, Lcom/dd/processbutton/FlatButton;->b(Landroid/content/res/TypedArray;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 59
    invoke-virtual {p2, v0, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 61
    iget-object p2, p0, Lcom/dd/processbutton/FlatButton;->aRe:Landroid/graphics/drawable/StateListDrawable;

    new-array v0, v3, [I

    invoke-direct {p0, p1}, Lcom/dd/processbutton/FlatButton;->a(Landroid/content/res/TypedArray;)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method private b(Landroid/content/res/TypedArray;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 91
    sget v0, Lcom/dd/processbutton/b$d;->rect_pressed:I

    .line 92
    invoke-virtual {p0, v0}, Lcom/dd/processbutton/FlatButton;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    .line 93
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getCornerRadius()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 95
    sget v1, Lcom/dd/processbutton/b$b;->blue_pressed:I

    invoke-virtual {p0, v1}, Lcom/dd/processbutton/FlatButton;->getColor(I)I

    move-result v1

    .line 96
    sget v2, Lcom/dd/processbutton/b$f;->FlatButton_pb_colorPressed:I

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 97
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 36
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    iput-object v0, p0, Lcom/dd/processbutton/FlatButton;->aRe:Landroid/graphics/drawable/StateListDrawable;

    if-eqz p2, :cond_0

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/FlatButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 40
    :cond_0
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/dd/processbutton/FlatButton;->aRf:Ljava/lang/CharSequence;

    .line 41
    iget-object p1, p0, Lcom/dd/processbutton/FlatButton;->aRe:Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {p0, p1}, Lcom/dd/processbutton/FlatButton;->setBackgroundCompat(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/content/Context;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    .locals 1

    const/4 v0, 0x0

    .line 115
    invoke-virtual {p1, p2, p3, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    return-object p1
.end method

.method protected getColor(I)I
    .locals 1

    .line 111
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1
.end method

.method public getCornerRadius()F
    .locals 1

    .line 119
    iget v0, p0, Lcom/dd/processbutton/FlatButton;->cornerRadius:F

    return v0
.end method

.method protected getDimension(I)F
    .locals 1

    .line 107
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getDrawable(I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 103
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public getNormalDrawable()Landroid/graphics/drawable/StateListDrawable;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/dd/processbutton/FlatButton;->aRe:Landroid/graphics/drawable/StateListDrawable;

    return-object v0
.end method

.method public getNormalText()Ljava/lang/CharSequence;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/dd/processbutton/FlatButton;->aRf:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public setBackgroundCompat(Landroid/graphics/drawable/Drawable;)V
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .line 142
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getPaddingLeft()I

    move-result v0

    .line 143
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getPaddingTop()I

    move-result v1

    .line 144
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getPaddingRight()I

    move-result v2

    .line 145
    invoke-virtual {p0}, Lcom/dd/processbutton/FlatButton;->getPaddingBottom()I

    move-result v3

    .line 147
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x10

    if-lt v4, v5, :cond_0

    .line 148
    invoke-virtual {p0, p1}, Lcom/dd/processbutton/FlatButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 150
    :cond_0
    invoke-virtual {p0, p1}, Lcom/dd/processbutton/FlatButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 152
    :goto_0
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dd/processbutton/FlatButton;->setPadding(IIII)V

    return-void
.end method

.method public setNormalText(Ljava/lang/CharSequence;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/dd/processbutton/FlatButton;->aRf:Ljava/lang/CharSequence;

    return-void
.end method
