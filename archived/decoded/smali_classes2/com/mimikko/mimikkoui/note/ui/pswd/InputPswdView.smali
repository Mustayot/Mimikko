.class public Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;
.super Landroid/view/View;
.source "InputPswdView.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;,
        Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "InputPswdView"

.field private static final cBj:Ljava/lang/String; = "*"


# instance fields
.field private cBA:Z

.field private cBB:Z

.field private cBC:Landroid/view/inputmethod/InputMethodManager;

.field private cBD:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;

.field private cBk:I

.field private cBl:I

.field private cBm:I

.field private cBn:I

.field private cBo:I

.field private cBp:I

.field private cBq:I

.field private cBr:Ljava/lang/String;

.field private cBs:I

.field private cBt:I

.field private cBu:I

.field private cBv:I

.field private cBw:I

.field private cBx:[Ljava/lang/String;

.field private cBy:I

.field private cBz:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mPosition:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 67
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 68
    sget-object v0, Ldef/bbe$q;->InputPswdView:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 71
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_pswd_width:I

    const/16 p3, 0x1b

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    .line 72
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_space:I

    const/16 p3, 0x1e

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBo:I

    .line 73
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_pswd_length:I

    const/4 p3, 0x4

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    .line 74
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_pswd_height:I

    const/16 p3, 0x2f

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBl:I

    .line 75
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_board_width:I

    const/4 p3, 0x3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBp:I

    .line 76
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_board_color:I

    const/high16 p3, -0x1000000

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBq:I

    .line 77
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_pswd_color:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBn:I

    .line 79
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_hint_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBr:Ljava/lang/String;

    .line 80
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_hint_color:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBs:I

    .line 81
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_hint_bottom_margin:I

    const/16 p3, 0x14

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBu:I

    .line 82
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_hint_size:I

    const/16 p3, 0xd

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBt:I

    .line 84
    sget p2, Ldef/bbe$q;->InputPswdView_ipv_cipher_enable:I

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBz:Z

    .line 85
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 87
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->init()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mn(I)V

    return-void
.end method

.method private apx()V
    .locals 2

    .line 284
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBA:Z

    return-void
.end method

.method private c(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3

    .line 241
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBs:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 242
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBt:I

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 243
    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 244
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 245
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->getMeasuredWidth()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBw:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 246
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBv:I

    .line 247
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBr:Ljava/lang/String;

    int-to-float v0, v0

    int-to-float v1, v1

    invoke-virtual {p1, v2, v0, v1, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private d(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 8

    .line 251
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBq:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 252
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBp:I

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 253
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v0, 0x1

    .line 254
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v0, 0x0

    .line 255
    :goto_0
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    if-ge v0, v1, :cond_1

    .line 256
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    iget v2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBo:I

    add-int/2addr v1, v2

    mul-int v1, v1, v0

    int-to-float v3, v1

    .line 257
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    iget v2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBo:I

    add-int/2addr v1, v2

    mul-int v1, v1, v0

    iget v2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    add-int/2addr v1, v2

    int-to-float v5, v1

    .line 258
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBB:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBl:I

    iget v2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBv:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBu:I

    add-int/2addr v1, v2

    :goto_1
    int-to-float v1, v1

    move v6, v1

    goto :goto_2

    :cond_0
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBl:I

    goto :goto_1

    :goto_2
    move-object v2, p1

    move v4, v6

    move-object v7, p2

    .line 260
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private delete()V
    .locals 3

    .line 233
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    if-lez v0, :cond_0

    .line 234
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    .line 235
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    const/4 v2, 0x0

    aput-object v2, v0, v1

    .line 236
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->apx()V

    :cond_0
    return-void
.end method

.method private e(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 7

    .line 265
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBn:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBm:I

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 267
    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 268
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 270
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBv:I

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBu:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 271
    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBm:I

    int-to-float v1, v1

    invoke-static {v1}, Ldef/bhv;->D(F)I

    move-result v1

    int-to-float v1, v1

    add-float v2, v0, v1

    .line 272
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v0

    sub-float/2addr v3, v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v3, v0

    add-float/2addr v2, v3

    const/4 v1, 0x0

    .line 274
    :goto_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    array-length v3, v3

    if-ge v1, v3, :cond_2

    .line 275
    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 276
    iget-boolean v3, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBz:Z

    if-eqz v3, :cond_0

    const-string v3, "*"

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    aget-object v3, v3, v1

    .line 277
    :goto_1
    iget v4, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    div-int/lit8 v4, v4, 0x2

    iget v5, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    iget v6, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBo:I

    add-int/2addr v5, v6

    mul-int v5, v5, v1

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    div-float/2addr v5, v0

    sub-float/2addr v4, v5

    .line 278
    invoke-virtual {p1, v3, v4, v2, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private ha(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 223
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    if-ge v0, v1, :cond_0

    .line 225
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    aput-object p1, v0, v1

    .line 226
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    .line 227
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->apx()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private hb(Ljava/lang/String;)V
    .locals 1

    .line 300
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBr:Ljava/lang/String;

    .line 301
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBr:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBB:Z

    .line 302
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBB:Z

    if-eqz p1, :cond_0

    .line 303
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBt:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 304
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBr:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBw:I

    .line 305
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBt:I

    int-to-float p1, p1

    invoke-static {p1}, Ldef/bhv;->D(F)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBv:I

    :cond_0
    return-void
.end method

.method private init()V
    .locals 2

    const/4 v0, 0x1

    .line 91
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setFocusable(Z)V

    .line 92
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setFocusableInTouchMode(Z)V

    .line 93
    invoke-virtual {p0, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 94
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPaint:Landroid/graphics/Paint;

    .line 95
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBC:Landroid/view/inputmethod/InputMethodManager;

    .line 96
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 97
    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBr:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->hb(Ljava/lang/String;)V

    return-void
.end method

.method private mn(I)V
    .locals 1

    .line 208
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBA:Z

    if-eqz v0, :cond_0

    return-void

    .line 211
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->ha(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->postInvalidate()V

    return-void
.end method


# virtual methods
.method public getPassword()Ljava/lang/String;
    .locals 5

    .line 310
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBA:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 314
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 316
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 318
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public mm(I)Z
    .locals 4

    const-string v0, "InputPswdView"

    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onKeyDown keyCode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, 0x43

    if-ne p1, v2, :cond_1

    .line 189
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    aget-object p1, p1, v0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    .line 192
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->delete()V

    .line 193
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->postInvalidate()V

    return v1

    :cond_1
    const/4 v2, 0x7

    if-lt p1, v2, :cond_2

    const/16 v3, 0x10

    if-gt p1, v3, :cond_2

    sub-int/2addr p1, v2

    .line 196
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mn(I)V

    return v1

    :cond_2
    const/16 v2, 0x42

    if-ne p1, v2, :cond_4

    .line 199
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBD:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;

    if-eqz p1, :cond_3

    .line 200
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBD:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;->onClickConfirm()V

    :cond_3
    return v1

    :cond_4
    return v0
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1

    const/16 v0, 0x12

    .line 177
    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/4 v0, 0x6

    .line 179
    iput v0, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 180
    new-instance p1, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;

    invoke-direct {p1, p0, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$b;-><init>(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;Landroid/view/View;)V

    return-object p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 139
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 140
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBB:Z

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPaint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->c(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPaint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->d(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPaint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->e(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected onMeasure(II)V
    .locals 6

    .line 103
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 104
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, -0x80000000

    const/4 v4, 0x0

    if-eq v0, v3, :cond_1

    if-eqz v0, :cond_1

    if-eq v0, v2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 115
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 116
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBo:I

    iget v5, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    add-int/lit8 v5, v5, -0x1

    mul-int v0, v0, v5

    sub-int v0, p1, v0

    iget v5, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    div-int/2addr v0, v5

    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    goto :goto_0

    .line 111
    :cond_1
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBk:I

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    mul-int p1, p1, v0

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBo:I

    iget v5, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    add-int/lit8 v5, v5, -0x1

    mul-int v0, v0, v5

    add-int/2addr p1, v0

    .line 112
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBw:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_0
    if-eq v1, v3, :cond_4

    if-eqz v1, :cond_4

    if-eq v1, v2, :cond_2

    goto :goto_3

    .line 126
    :cond_2
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    .line 127
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBB:Z

    if-eqz p2, :cond_3

    iget p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBv:I

    sub-int p2, v4, p2

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBu:I

    sub-int/2addr p2, v0

    goto :goto_1

    :cond_3
    move p2, v4

    :goto_1
    iput p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBl:I

    goto :goto_3

    .line 123
    :cond_4
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBB:Z

    if-eqz p2, :cond_5

    iget p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBv:I

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBu:I

    add-int/2addr p2, v0

    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBl:I

    add-int/2addr p2, v0

    :goto_2
    move v4, p2

    goto :goto_3

    :cond_5
    iget p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBl:I

    goto :goto_2

    .line 131
    :goto_3
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBB:Z

    if-eqz p2, :cond_6

    iget p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBw:I

    if-lt p1, p2, :cond_7

    :cond_6
    iget p2, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBv:I

    if-lt v4, p2, :cond_7

    .line 134
    invoke-virtual {p0, p1, v4}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->setMeasuredDimension(II)V

    return-void

    .line 132
    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, " onMeasure totalWidth < mHintWidth || totalHeight < mHintHeight"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 149
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 151
    iget p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBl:I

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBm:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 156
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 160
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->requestFocus()Z

    .line 161
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBC:Landroid/view/inputmethod/InputMethodManager;

    const/4 v0, 0x2

    invoke-virtual {p1, p0, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    const/4 p1, 0x1

    return p1

    .line 164
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .line 169
    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    if-nez p1, :cond_0

    .line 171
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBC:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 288
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBA:Z

    .line 289
    iput v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->mPosition:I

    .line 290
    iget v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBy:I

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBx:[Ljava/lang/String;

    .line 291
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->postInvalidate()V

    return-void
.end method

.method public setHintText(Ljava/lang/String;)V
    .locals 0

    .line 295
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->hb(Ljava/lang/String;)V

    .line 296
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->postInvalidate()V

    return-void
.end method

.method public setOnKeyBoardListener(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;)V
    .locals 0

    .line 322
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView;->cBD:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdView$a;

    return-void
.end method
