.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;
.super Landroid/support/v7/widget/AppCompatImageView;
.source "DiyImageView.java"


# instance fields
.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 38
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->mPaint:Landroid/graphics/Paint;

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bic$f;->skin_bg_shader_color:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 45
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 46
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->getLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->getRight()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->getTop()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 48
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->getRight()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->getBottom()I

    move-result v1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 50
    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 52
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public setBackgroundAlpha(I)V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 59
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/DiyImageView;->invalidate()V

    return-void
.end method
