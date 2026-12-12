.class public Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;
.super Landroid/graphics/drawable/Drawable;
.source "LoadingDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Animatable;


# instance fields
.field private final cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

.field private final mCallback:Landroid/graphics/drawable/Drawable$Callback;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 33
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->mCallback:Landroid/graphics/drawable/Drawable$Callback;

    .line 51
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    .line 52
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->mCallback:Landroid/graphics/drawable/Drawable$Callback;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    iget v0, v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->cIK:F

    float-to-int v0, v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    iget v0, v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->cIJ:F

    float-to-int v0, v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->isRunning()Z

    move-result v0

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 1

    .line 57
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method

.method public start()V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->start()V

    return-void
.end method

.method public stop()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/c;->cIF:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->stop()V

    return-void
.end method
