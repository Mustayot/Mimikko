.class public Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;
.super Landroid/support/v7/widget/AppCompatEditText;
.source "ResizingTextEditText.java"


# instance fields
.field private cUS:I

.field private cUT:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 21
    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatEditText;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private aun()V
    .locals 1

    .line 44
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUS:I

    if-gtz v0, :cond_0

    .line 45
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUS:I

    :cond_0
    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUS:I

    .line 37
    sget-object v0, Ldef/bfp$m;->ResizingText:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 38
    sget p2, Ldef/bfp$m;->ResizingText_resizing_text_min_size:I

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUS:I

    int-to-float v0, v0

    .line 39
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUT:I

    .line 40
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onSizeChanged(IIII)V
    .locals 0

    .line 58
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatEditText;->onSizeChanged(IIII)V

    .line 59
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->aun()V

    .line 60
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUS:I

    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUT:I

    invoke-static {p0, p1, p2}, Ldef/bhv;->a(Landroid/widget/TextView;II)V

    return-void
.end method

.method protected onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 51
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatEditText;->onTextChanged(Ljava/lang/CharSequence;III)V

    .line 52
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->aun()V

    .line 53
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUS:I

    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/ResizingTextEditText;->cUT:I

    invoke-static {p0, p1, p2}, Ldef/bhv;->a(Landroid/widget/TextView;II)V

    return-void
.end method
