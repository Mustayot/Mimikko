.class public Lcom/yanzhenjie/loading/LoadingView;
.super Landroid/widget/ImageView;
.source "LoadingView.java"


# instance fields
.field private dBZ:Lcom/yanzhenjie/loading/d;

.field private dCa:Lcom/yanzhenjie/loading/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    new-instance p2, Lcom/yanzhenjie/loading/c;

    invoke-direct {p2, p1}, Lcom/yanzhenjie/loading/c;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/yanzhenjie/loading/LoadingView;->dCa:Lcom/yanzhenjie/loading/c;

    .line 40
    new-instance p1, Lcom/yanzhenjie/loading/d;

    iget-object p2, p0, Lcom/yanzhenjie/loading/LoadingView;->dCa:Lcom/yanzhenjie/loading/c;

    invoke-direct {p1, p2}, Lcom/yanzhenjie/loading/d;-><init>(Lcom/yanzhenjie/loading/e;)V

    iput-object p1, p0, Lcom/yanzhenjie/loading/LoadingView;->dBZ:Lcom/yanzhenjie/loading/d;

    .line 41
    iget-object p1, p0, Lcom/yanzhenjie/loading/LoadingView;->dBZ:Lcom/yanzhenjie/loading/d;

    invoke-virtual {p0, p1}, Lcom/yanzhenjie/loading/LoadingView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private adm()V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/yanzhenjie/loading/LoadingView;->dBZ:Lcom/yanzhenjie/loading/d;

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/yanzhenjie/loading/LoadingView;->dBZ:Lcom/yanzhenjie/loading/d;

    invoke-virtual {v0}, Lcom/yanzhenjie/loading/d;->start()V

    :cond_0
    return-void
.end method

.method private arG()V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/yanzhenjie/loading/LoadingView;->dBZ:Lcom/yanzhenjie/loading/d;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/yanzhenjie/loading/LoadingView;->dBZ:Lcom/yanzhenjie/loading/d;

    invoke-virtual {v0}, Lcom/yanzhenjie/loading/d;->stop()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 0

    .line 53
    invoke-super {p0}, Landroid/widget/ImageView;->onAttachedToWindow()V

    .line 54
    invoke-direct {p0}, Lcom/yanzhenjie/loading/LoadingView;->adm()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 59
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 60
    invoke-direct {p0}, Lcom/yanzhenjie/loading/LoadingView;->arG()V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 65
    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onVisibilityChanged(Landroid/view/View;I)V

    if-nez p2, :cond_0

    .line 67
    invoke-direct {p0}, Lcom/yanzhenjie/loading/LoadingView;->adm()V

    goto :goto_0

    .line 69
    :cond_0
    invoke-direct {p0}, Lcom/yanzhenjie/loading/LoadingView;->arG()V

    :goto_0
    return-void
.end method

.method public setCircleColors(III)V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/yanzhenjie/loading/LoadingView;->dCa:Lcom/yanzhenjie/loading/c;

    invoke-virtual {v0, p1, p2, p3}, Lcom/yanzhenjie/loading/c;->setCircleColors(III)V

    return-void
.end method
