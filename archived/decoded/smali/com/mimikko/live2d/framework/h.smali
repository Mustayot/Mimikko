.class public Lcom/mimikko/live2d/framework/h;
.super Ljp/live2d/motion/d;
.source "L2DMotionManager.java"


# instance fields
.field private bNp:I

.field private bNq:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljp/live2d/motion/d;-><init>()V

    return-void
.end method


# virtual methods
.method public Yg()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/mimikko/live2d/framework/h;->bNp:I

    return v0
.end method

.method public Yh()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/mimikko/live2d/framework/h;->bNq:I

    return v0
.end method

.method public a(Ljp/live2d/motion/a;I)I
    .locals 2

    .line 59
    iget v0, p0, Lcom/mimikko/live2d/framework/h;->bNq:I

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    .line 60
    iput v1, p0, Lcom/mimikko/live2d/framework/h;->bNq:I

    .line 62
    :cond_0
    iput p2, p0, Lcom/mimikko/live2d/framework/h;->bNp:I

    .line 63
    invoke-super {p0, p1, v1}, Ljp/live2d/motion/d;->a(Ljp/live2d/motion/a;Z)I

    move-result p1

    return p1
.end method

.method public b(Ljp/live2d/ALive2DModel;)Z
    .locals 1

    .line 50
    invoke-super {p0, p1}, Ljp/live2d/motion/d;->b(Ljp/live2d/ALive2DModel;)Z

    move-result p1

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/h;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/mimikko/live2d/framework/h;->bNp:I

    :cond_0
    return p1
.end method

.method public jt(I)Z
    .locals 2

    .line 32
    iget v0, p0, Lcom/mimikko/live2d/framework/h;->bNq:I

    const/4 v1, 0x0

    if-lt v0, p1, :cond_0

    return v1

    .line 35
    :cond_0
    iget v0, p0, Lcom/mimikko/live2d/framework/h;->bNp:I

    if-lt v0, p1, :cond_1

    return v1

    .line 38
    :cond_1
    iput p1, p0, Lcom/mimikko/live2d/framework/h;->bNq:I

    const/4 p1, 0x1

    return p1
.end method

.method public ju(I)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/mimikko/live2d/framework/h;->bNq:I

    return-void
.end method
