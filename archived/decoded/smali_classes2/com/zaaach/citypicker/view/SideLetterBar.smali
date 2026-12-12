.class public Lcom/zaaach/citypicker/view/SideLetterBar;
.super Landroid/view/View;
.source "SideLetterBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zaaach/citypicker/view/SideLetterBar$a;
    }
.end annotation


# static fields
.field private static final b:[Ljava/lang/String;


# instance fields
.field private dCA:Lcom/zaaach/citypicker/view/SideLetterBar$a;

.field private dCB:Landroid/widget/TextView;

.field private dCy:I

.field private dCz:Z

.field private paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 28

    const-string v0, "\u5b9a\u4f4d"

    const-string v1, "\u70ed\u95e8"

    const-string v2, "A"

    const-string v3, "B"

    const-string v4, "C"

    const-string v5, "D"

    const-string v6, "E"

    const-string v7, "F"

    const-string v8, "G"

    const-string v9, "H"

    const-string v10, "I"

    const-string v11, "J"

    const-string v12, "K"

    const-string v13, "L"

    const-string v14, "M"

    const-string v15, "N"

    const-string v16, "O"

    const-string v17, "P"

    const-string v18, "Q"

    const-string v19, "R"

    const-string v20, "S"

    const-string v21, "T"

    const-string v22, "U"

    const-string v23, "V"

    const-string v24, "W"

    const-string v25, "X"

    const-string v26, "Y"

    const-string v27, "Z"

    .line 15
    filled-new-array/range {v0 .. v27}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    .line 17
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCz:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    .line 17
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCz:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 16
    iput p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    .line 17
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCz:Z

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 71
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 72
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 73
    iget v1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    .line 74
    iget-object v2, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCA:Lcom/zaaach/citypicker/view/SideLetterBar$a;

    .line 75
    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr p1, v3

    sget-object v3, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    array-length v3, v3

    int-to-float v3, v3

    mul-float p1, p1, v3

    float-to-int p1, p1

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-eq v1, p1, :cond_0

    if-eqz v2, :cond_0

    if-ltz p1, :cond_0

    .line 95
    sget-object v0, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 96
    sget-object v0, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-interface {v2, v0}, Lcom/zaaach/citypicker/view/SideLetterBar$a;->onLetterChanged(Ljava/lang/String;)V

    .line 97
    iput p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    .line 98
    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->invalidate()V

    .line 99
    iget-object v0, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 100
    iget-object v0, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 101
    iget-object v0, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    sget-object v1, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 107
    :pswitch_1
    iput-boolean v4, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCz:Z

    const/4 p1, -0x1

    .line 108
    iput p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    .line 109
    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->invalidate()V

    .line 110
    iget-object p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 111
    iget-object p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 79
    :pswitch_2
    iput-boolean v3, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCz:Z

    if-eq v1, p1, :cond_0

    if-eqz v2, :cond_0

    if-ltz p1, :cond_0

    .line 81
    sget-object v0, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 82
    sget-object v0, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-interface {v2, v0}, Lcom/zaaach/citypicker/view/SideLetterBar$a;->onLetterChanged(Ljava/lang/String;)V

    .line 83
    iput p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    .line 84
    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->invalidate()V

    .line 85
    iget-object v0, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    sget-object v1, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    :goto_0
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 45
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 46
    iget-boolean v0, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCz:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 50
    :cond_0
    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->getHeight()I

    move-result v0

    .line 51
    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->getWidth()I

    move-result v2

    .line 52
    sget-object v3, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    array-length v3, v3

    div-int/2addr v0, v3

    .line 53
    :goto_0
    sget-object v3, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_2

    .line 54
    iget-object v3, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/zaaach/citypicker/b$e;->side_letter_bar_letter_size:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 55
    iget-object v3, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/zaaach/citypicker/b$d;->cp_gray:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    iget-object v3, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 57
    iget v3, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCy:I

    if-ne v1, v3, :cond_1

    .line 58
    iget-object v3, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/zaaach/citypicker/view/SideLetterBar;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/zaaach/citypicker/b$d;->cp_gray_deep:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 61
    :cond_1
    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    iget-object v4, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    sget-object v5, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-int v4, v0, v1

    add-int/2addr v4, v0

    int-to-float v4, v4

    .line 63
    sget-object v5, Lcom/zaaach/citypicker/view/SideLetterBar;->b:[Ljava/lang/String;

    aget-object v5, v5, v1

    iget-object v6, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 64
    iget-object v3, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->reset()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 120
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setOnLetterChangedListener(Lcom/zaaach/citypicker/view/SideLetterBar$a;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCA:Lcom/zaaach/citypicker/view/SideLetterBar$a;

    return-void
.end method

.method public setOverlay(Landroid/widget/TextView;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/zaaach/citypicker/view/SideLetterBar;->dCB:Landroid/widget/TextView;

    return-void
.end method
