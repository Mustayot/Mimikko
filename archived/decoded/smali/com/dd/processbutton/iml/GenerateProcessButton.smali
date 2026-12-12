.class public Lcom/dd/processbutton/iml/GenerateProcessButton;
.super Lcom/dd/processbutton/ProcessButton;
.source "GenerateProcessButton.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/dd/processbutton/ProcessButton;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/ProcessButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Lcom/dd/processbutton/ProcessButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public l(Landroid/graphics/Canvas;)V
    .locals 4

    .line 49
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/GenerateProcessButton;->getProgress()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/GenerateProcessButton;->getMaxProgress()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 50
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/GenerateProcessButton;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    .line 52
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/GenerateProcessButton;->getProgressDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dd/processbutton/iml/GenerateProcessButton;->getMeasuredWidth()I

    move-result v2

    float-to-int v1, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 53
    invoke-virtual {p0}, Lcom/dd/processbutton/iml/GenerateProcessButton;->getProgressDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method
