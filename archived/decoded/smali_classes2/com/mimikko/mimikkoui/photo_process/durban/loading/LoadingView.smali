.class public Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;
.super Landroid/support/v7/widget/AppCompatImageView;
.source "LoadingView.java"


# instance fields
.field private cIM:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

.field private cIN:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 38
    new-instance p2, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIN:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    .line 39
    new-instance p1, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIN:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    invoke-direct {p1, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIM:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    .line 40
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIM:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private adm()V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIM:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIM:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->start()V

    :cond_0
    return-void
.end method

.method private arG()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIM:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIM:Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->stop()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 0

    .line 52
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatImageView;->onAttachedToWindow()V

    .line 53
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->adm()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 58
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatImageView;->onDetachedFromWindow()V

    .line 59
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->arG()V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 64
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatImageView;->onVisibilityChanged(Landroid/view/View;I)V

    if-nez p2, :cond_0

    .line 66
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->adm()V

    goto :goto_0

    .line 68
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->arG()V

    :goto_0
    return-void
.end method

.method public setCircleColors(III)V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/LoadingView;->cIN:Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->setCircleColors(III)V

    return-void
.end method
