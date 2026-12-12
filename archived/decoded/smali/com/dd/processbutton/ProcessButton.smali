.class public abstract Lcom/dd/processbutton/ProcessButton;
.super Lcom/dd/processbutton/FlatButton;
.source "ProcessButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dd/processbutton/ProcessButton$SavedState;
    }
.end annotation


# instance fields
.field private aRg:I

.field private aRh:I

.field private aRi:Landroid/graphics/drawable/GradientDrawable;

.field private aRj:Landroid/graphics/drawable/GradientDrawable;

.field private aRk:Landroid/graphics/drawable/GradientDrawable;

.field private aRl:Ljava/lang/CharSequence;

.field private aRm:Ljava/lang/CharSequence;

.field private aRn:Ljava/lang/CharSequence;

.field private mProgress:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 36
    invoke-direct {p0, p1}, Lcom/dd/processbutton/FlatButton;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, p1, v0}, Lcom/dd/processbutton/ProcessButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/FlatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/ProcessButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/dd/processbutton/FlatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/ProcessButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 59
    sget-object v0, Lcom/dd/processbutton/b$f;->ProcessButton:[I

    invoke-virtual {p0, p1, p2, v0}, Lcom/dd/processbutton/ProcessButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 66
    :cond_0
    :try_start_0
    sget p2, Lcom/dd/processbutton/b$f;->ProcessButton_pb_textProgress:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/dd/processbutton/ProcessButton;->aRl:Ljava/lang/CharSequence;

    .line 67
    sget p2, Lcom/dd/processbutton/b$f;->ProcessButton_pb_textComplete:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/dd/processbutton/ProcessButton;->aRm:Ljava/lang/CharSequence;

    .line 68
    sget p2, Lcom/dd/processbutton/b$f;->ProcessButton_pb_textError:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/dd/processbutton/ProcessButton;->aRn:Ljava/lang/CharSequence;

    .line 70
    sget p2, Lcom/dd/processbutton/b$b;->purple_progress:I

    invoke-virtual {p0, p2}, Lcom/dd/processbutton/ProcessButton;->getColor(I)I

    move-result p2

    .line 71
    sget v0, Lcom/dd/processbutton/b$f;->ProcessButton_pb_colorProgress:I

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    .line 72
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRi:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 74
    sget p2, Lcom/dd/processbutton/b$b;->green_complete:I

    invoke-virtual {p0, p2}, Lcom/dd/processbutton/ProcessButton;->getColor(I)I

    move-result p2

    .line 75
    sget v0, Lcom/dd/processbutton/b$f;->ProcessButton_pb_colorComplete:I

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    .line 76
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRj:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 78
    sget p2, Lcom/dd/processbutton/b$b;->red_error:I

    invoke-virtual {p0, p2}, Lcom/dd/processbutton/ProcessButton;->getColor(I)I

    move-result p2

    .line 79
    sget v0, Lcom/dd/processbutton/b$f;->ProcessButton_pb_colorError:I

    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    .line 80
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRk:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lcom/dd/processbutton/ProcessButton;->aRh:I

    const/16 v0, 0x64

    .line 42
    iput v0, p0, Lcom/dd/processbutton/ProcessButton;->aRg:I

    .line 44
    sget v0, Lcom/dd/processbutton/b$d;->rect_progress:I

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iput-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRi:Landroid/graphics/drawable/GradientDrawable;

    .line 45
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRi:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getCornerRadius()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 47
    sget v0, Lcom/dd/processbutton/b$d;->rect_complete:I

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iput-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRj:Landroid/graphics/drawable/GradientDrawable;

    .line 48
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRj:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getCornerRadius()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 50
    sget v0, Lcom/dd/processbutton/b$d;->rect_error:I

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    iput-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRk:Landroid/graphics/drawable/GradientDrawable;

    .line 51
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRk:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getCornerRadius()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/dd/processbutton/ProcessButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected GC()V
    .locals 1

    .line 104
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getErrorText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getErrorText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setText(Ljava/lang/CharSequence;)V

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getErrorDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setBackgroundCompat(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected GD()V
    .locals 1

    .line 111
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getLoadingText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getLoadingText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setText(Ljava/lang/CharSequence;)V

    .line 114
    :cond_0
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getNormalDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setBackgroundCompat(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected GE()V
    .locals 1

    .line 118
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getCompleteText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getCompleteText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setText(Ljava/lang/CharSequence;)V

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getCompleteDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setBackgroundCompat(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected GF()V
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getNormalText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getNormalText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setText(Ljava/lang/CharSequence;)V

    .line 128
    :cond_0
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->getNormalDrawable()Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dd/processbutton/ProcessButton;->setBackgroundCompat(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public getCompleteDrawable()Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRj:Landroid/graphics/drawable/GradientDrawable;

    return-object v0
.end method

.method public getCompleteText()Ljava/lang/CharSequence;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRm:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getErrorDrawable()Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRk:Landroid/graphics/drawable/GradientDrawable;

    return-object v0
.end method

.method public getErrorText()Ljava/lang/CharSequence;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRn:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getLoadingText()Ljava/lang/CharSequence;
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRl:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getMaxProgress()I
    .locals 1

    .line 148
    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->aRg:I

    return v0
.end method

.method public getMinProgress()I
    .locals 1

    .line 152
    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->aRh:I

    return v0
.end method

.method public getProgress()I
    .locals 1

    .line 144
    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    return v0
.end method

.method public getProgressDrawable()Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/dd/processbutton/ProcessButton;->aRi:Landroid/graphics/drawable/GradientDrawable;

    return-object v0
.end method

.method public abstract l(Landroid/graphics/Canvas;)V
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 134
    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    iget v1, p0, Lcom/dd/processbutton/ProcessButton;->aRh:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    iget v1, p0, Lcom/dd/processbutton/ProcessButton;->aRg:I

    if-ge v0, v1, :cond_0

    .line 135
    invoke-virtual {p0, p1}, Lcom/dd/processbutton/ProcessButton;->l(Landroid/graphics/Canvas;)V

    .line 138
    :cond_0
    invoke-super {p0, p1}, Lcom/dd/processbutton/FlatButton;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 221
    instance-of v0, p1, Lcom/dd/processbutton/ProcessButton$SavedState;

    if-eqz v0, :cond_0

    .line 222
    check-cast p1, Lcom/dd/processbutton/ProcessButton$SavedState;

    .line 223
    invoke-static {p1}, Lcom/dd/processbutton/ProcessButton$SavedState;->a(Lcom/dd/processbutton/ProcessButton$SavedState;)I

    move-result v0

    iput v0, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    .line 224
    invoke-virtual {p1}, Lcom/dd/processbutton/ProcessButton$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/dd/processbutton/FlatButton;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 225
    iget p1, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    invoke-virtual {p0, p1}, Lcom/dd/processbutton/ProcessButton;->setProgress(I)V

    goto :goto_0

    .line 227
    :cond_0
    invoke-super {p0, p1}, Lcom/dd/processbutton/FlatButton;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    :goto_0
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 212
    invoke-super {p0}, Lcom/dd/processbutton/FlatButton;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 213
    new-instance v1, Lcom/dd/processbutton/ProcessButton$SavedState;

    invoke-direct {v1, v0}, Lcom/dd/processbutton/ProcessButton$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 214
    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    invoke-static {v1, v0}, Lcom/dd/processbutton/ProcessButton$SavedState;->a(Lcom/dd/processbutton/ProcessButton$SavedState;I)I

    return-object v1
.end method

.method public setCompleteDrawable(Landroid/graphics/drawable/GradientDrawable;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/dd/processbutton/ProcessButton;->aRj:Landroid/graphics/drawable/GradientDrawable;

    return-void
.end method

.method public setCompleteText(Ljava/lang/CharSequence;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/dd/processbutton/ProcessButton;->aRm:Ljava/lang/CharSequence;

    return-void
.end method

.method public setErrorDrawable(Landroid/graphics/drawable/GradientDrawable;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/dd/processbutton/ProcessButton;->aRk:Landroid/graphics/drawable/GradientDrawable;

    return-void
.end method

.method public setErrorText(Ljava/lang/CharSequence;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/dd/processbutton/ProcessButton;->aRn:Ljava/lang/CharSequence;

    return-void
.end method

.method public setLoadingText(Ljava/lang/CharSequence;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/dd/processbutton/ProcessButton;->aRl:Ljava/lang/CharSequence;

    return-void
.end method

.method public setNormalText(Ljava/lang/CharSequence;)V
    .locals 2

    .line 180
    invoke-super {p0, p1}, Lcom/dd/processbutton/FlatButton;->setNormalText(Ljava/lang/CharSequence;)V

    .line 181
    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    iget v1, p0, Lcom/dd/processbutton/ProcessButton;->aRh:I

    if-ne v0, v1, :cond_0

    .line 182
    invoke-virtual {p0, p1}, Lcom/dd/processbutton/ProcessButton;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setProgress(I)V
    .locals 1

    .line 88
    iput p1, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    .line 90
    iget p1, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->aRh:I

    if-ne p1, v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->GF()V

    goto :goto_0

    .line 92
    :cond_0
    iget p1, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->aRg:I

    if-ne p1, v0, :cond_1

    .line 93
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->GE()V

    goto :goto_0

    .line 94
    :cond_1
    iget p1, p0, Lcom/dd/processbutton/ProcessButton;->mProgress:I

    iget v0, p0, Lcom/dd/processbutton/ProcessButton;->aRh:I

    if-ge p1, v0, :cond_2

    .line 95
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->GC()V

    goto :goto_0

    .line 97
    :cond_2
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->GD()V

    .line 100
    :goto_0
    invoke-virtual {p0}, Lcom/dd/processbutton/ProcessButton;->invalidate()V

    return-void
.end method

.method public setProgressDrawable(Landroid/graphics/drawable/GradientDrawable;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/dd/processbutton/ProcessButton;->aRi:Landroid/graphics/drawable/GradientDrawable;

    return-void
.end method
