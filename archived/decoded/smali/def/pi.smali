.class public Ldef/pi;
.super Landroid/graphics/drawable/Drawable;
.source "GifDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Animatable;
.implements Ldef/pm$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/pi$a;
    }
.end annotation


# static fields
.field private static final GRAVITY:I = 0x77

.field public static final aGd:I = -0x1

.field public static final aGe:I


# instance fields
.field private aAx:Z

.field private final aGf:Ldef/pi$a;

.field private aGg:Z

.field private aGh:Z

.field private aGi:Z

.field private aGj:I

.field private aGk:Z

.field private aGl:Landroid/graphics/Rect;

.field private awE:I

.field private paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ldef/li;Lcom/bumptech/glide/load/j;IILandroid/graphics/Bitmap;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/li;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;II",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    .line 138
    new-instance v0, Ldef/pi$a;

    new-instance v8, Ldef/pm;

    .line 142
    invoke-static {p1}, Lcom/bumptech/glide/d;->aZ(Landroid/content/Context;)Lcom/bumptech/glide/d;

    move-result-object v2

    move-object v1, v8

    move-object v3, p2

    move v4, p4

    move v5, p5

    move-object v6, p3

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Ldef/pm;-><init>(Lcom/bumptech/glide/d;Ldef/li;IILcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V

    invoke-direct {v0, v8}, Ldef/pi$a;-><init>(Ldef/pm;)V

    .line 138
    invoke-direct {p0, v0}, Ldef/pi;-><init>(Ldef/pi$a;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ldef/li;Ldef/ml;Lcom/bumptech/glide/load/j;IILandroid/graphics/Bitmap;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ldef/li;",
            "Ldef/ml;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;II",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p4

    move v4, p5

    move v5, p6

    move-object v6, p7

    .line 110
    invoke-direct/range {v0 .. v6}, Ldef/pi;-><init>(Landroid/content/Context;Ldef/li;Lcom/bumptech/glide/load/j;IILandroid/graphics/Bitmap;)V

    return-void
.end method

.method constructor <init>(Ldef/pi$a;)V
    .locals 1

    .line 150
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x1

    .line 65
    iput-boolean v0, p0, Ldef/pi;->aGi:Z

    const/4 v0, -0x1

    .line 73
    iput v0, p0, Ldef/pi;->aGj:I

    .line 151
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/pi$a;

    iput-object p1, p0, Ldef/pi;->aGf:Ldef/pi$a;

    return-void
.end method

.method constructor <init>(Ldef/pm;Landroid/graphics/Paint;)V
    .locals 1
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 156
    new-instance v0, Ldef/pi$a;

    invoke-direct {v0, p1}, Ldef/pi$a;-><init>(Ldef/pm;)V

    invoke-direct {p0, v0}, Ldef/pi;-><init>(Ldef/pi$a;)V

    .line 157
    iput-object p2, p0, Ldef/pi;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method private getPaint()Landroid/graphics/Paint;
    .locals 2

    .line 318
    iget-object v0, p0, Ldef/pi;->paint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 319
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/pi;->paint:Landroid/graphics/Paint;

    .line 321
    :cond_0
    iget-object v0, p0, Ldef/pi;->paint:Landroid/graphics/Paint;

    return-object v0
.end method

.method private zA()V
    .locals 1

    const/4 v0, 0x0

    .line 198
    iput v0, p0, Ldef/pi;->awE:I

    return-void
.end method

.method private zC()V
    .locals 3

    .line 228
    iget-boolean v0, p0, Ldef/pi;->aAx:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "You cannot start a recycled Drawable. Ensure thatyou clear any references to the Drawable when clearing the corresponding request."

    invoke-static {v0, v2}, Ldef/rx;->b(ZLjava/lang/String;)V

    .line 231
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->getFrameCount()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 232
    invoke-virtual {p0}, Ldef/pi;->invalidateSelf()V

    goto :goto_0

    .line 233
    :cond_0
    iget-boolean v0, p0, Ldef/pi;->aGg:Z

    if-nez v0, :cond_1

    .line 234
    iput-boolean v1, p0, Ldef/pi;->aGg:Z

    .line 235
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0, p0}, Ldef/pm;->a(Ldef/pm$b;)V

    .line 236
    invoke-virtual {p0}, Ldef/pi;->invalidateSelf()V

    :cond_1
    :goto_0
    return-void
.end method

.method private zD()V
    .locals 1

    const/4 v0, 0x0

    .line 241
    iput-boolean v0, p0, Ldef/pi;->aGg:Z

    .line 242
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0, p0}, Ldef/pm;->b(Ldef/pm$b;)V

    return-void
.end method

.method private zE()Landroid/graphics/Rect;
    .locals 1

    .line 311
    iget-object v0, p0, Ldef/pi;->aGl:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 312
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldef/pi;->aGl:Landroid/graphics/Rect;

    .line 314
    :cond_0
    iget-object v0, p0, Ldef/pi;->aGl:Landroid/graphics/Rect;

    return-object v0
.end method

.method private zF()Landroid/graphics/drawable/Drawable$Callback;
    .locals 2

    .line 332
    invoke-virtual {p0}, Ldef/pi;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    .line 333
    :goto_0
    instance-of v1, v0, Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_0

    .line 334
    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    .line 172
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0, p1, p2}, Ldef/pm;->a(Lcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method bi(Z)V
    .locals 0

    .line 276
    iput-boolean p1, p0, Ldef/pi;->aGg:Z

    return-void
.end method

.method public cM(I)V
    .locals 1

    const/4 v0, -0x1

    if-gtz p1, :cond_1

    if-eq p1, v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 380
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Loop count must be greater than 0, or equal to GlideDrawable.LOOP_FOREVER, or equal to GlideDrawable.LOOP_INTRINSIC"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-nez p1, :cond_3

    .line 385
    iget-object p1, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object p1, p1, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {p1}, Ldef/pm;->wA()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, -0x1

    .line 387
    :cond_2
    iput p1, p0, Ldef/pi;->aGj:I

    goto :goto_1

    .line 389
    :cond_3
    iput p1, p0, Ldef/pi;->aGj:I

    :goto_1
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 5
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 287
    iget-boolean v0, p0, Ldef/pi;->aAx:Z

    if-eqz v0, :cond_0

    return-void

    .line 291
    :cond_0
    iget-boolean v0, p0, Ldef/pi;->aGk:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x77

    .line 292
    invoke-virtual {p0}, Ldef/pi;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {p0}, Ldef/pi;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p0}, Ldef/pi;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-direct {p0}, Ldef/pi;->zE()Landroid/graphics/Rect;

    move-result-object v4

    invoke-static {v0, v1, v2, v3, v4}, Landroid/view/Gravity;->apply(IIILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    const/4 v0, 0x0

    .line 293
    iput-boolean v0, p0, Ldef/pi;->aGk:Z

    .line 296
    :cond_1
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->zI()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    .line 297
    invoke-direct {p0}, Ldef/pi;->zE()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {p0}, Ldef/pi;->getPaint()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 180
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .locals 1

    .line 360
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    return-object v0
.end method

.method public getFrameCount()I
    .locals 1

    .line 184
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->getFrameCount()I

    move-result v0

    return v0
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 266
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->getHeight()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 261
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->getWidth()I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x2

    return v0
.end method

.method public getSize()I
    .locals 1

    .line 161
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->getSize()I

    move-result v0

    return v0
.end method

.method isRecycled()Z
    .locals 1

    .line 373
    iget-boolean v0, p0, Ldef/pi;->aAx:Z

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 271
    iget-boolean v0, p0, Ldef/pi;->aGg:Z

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 0

    .line 281
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    const/4 p1, 0x1

    .line 282
    iput-boolean p1, p0, Ldef/pi;->aGk:Z

    return-void
.end method

.method public recycle()V
    .locals 1

    const/4 v0, 0x1

    .line 367
    iput-boolean v0, p0, Ldef/pi;->aAx:Z

    .line 368
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->clear()V

    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    .line 302
    invoke-direct {p0}, Ldef/pi;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 307
    invoke-direct {p0}, Ldef/pi;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setVisible(ZZ)Z
    .locals 2

    .line 247
    iget-boolean v0, p0, Ldef/pi;->aAx:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Cannot change the visibility of a recycled resource. Ensure that you unset the Drawable from your View before changing the View\'s visibility."

    invoke-static {v0, v1}, Ldef/rx;->b(ZLjava/lang/String;)V

    .line 250
    iput-boolean p1, p0, Ldef/pi;->aGi:Z

    if-nez p1, :cond_0

    .line 252
    invoke-direct {p0}, Ldef/pi;->zD()V

    goto :goto_0

    .line 253
    :cond_0
    iget-boolean v0, p0, Ldef/pi;->aGh:Z

    if-eqz v0, :cond_1

    .line 254
    invoke-direct {p0}, Ldef/pi;->zC()V

    .line 256
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    return p1
.end method

.method public start()V
    .locals 1

    const/4 v0, 0x1

    .line 214
    iput-boolean v0, p0, Ldef/pi;->aGh:Z

    .line 215
    invoke-direct {p0}, Ldef/pi;->zA()V

    .line 216
    iget-boolean v0, p0, Ldef/pi;->aGi:Z

    if-eqz v0, :cond_0

    .line 217
    invoke-direct {p0}, Ldef/pi;->zC()V

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x0

    .line 223
    iput-boolean v0, p0, Ldef/pi;->aGh:Z

    .line 224
    invoke-direct {p0}, Ldef/pi;->zD()V

    return-void
.end method

.method public zB()V
    .locals 2

    .line 207
    iget-boolean v0, p0, Ldef/pi;->aGg:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "You cannot restart a currently running animation."

    invoke-static {v0, v1}, Ldef/rx;->b(ZLjava/lang/String;)V

    .line 208
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->zL()V

    .line 209
    invoke-virtual {p0}, Ldef/pi;->start()V

    return-void
.end method

.method public zG()V
    .locals 2

    .line 341
    invoke-direct {p0}, Ldef/pi;->zF()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    if-nez v0, :cond_0

    .line 342
    invoke-virtual {p0}, Ldef/pi;->stop()V

    .line 343
    invoke-virtual {p0}, Ldef/pi;->invalidateSelf()V

    return-void

    .line 347
    :cond_0
    invoke-virtual {p0}, Ldef/pi;->invalidateSelf()V

    .line 349
    invoke-virtual {p0}, Ldef/pi;->zz()I

    move-result v0

    invoke-virtual {p0}, Ldef/pi;->getFrameCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1

    .line 350
    iget v0, p0, Ldef/pi;->awE:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/pi;->awE:I

    .line 353
    :cond_1
    iget v0, p0, Ldef/pi;->aGj:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget v0, p0, Ldef/pi;->awE:I

    iget v1, p0, Ldef/pi;->aGj:I

    if-lt v0, v1, :cond_2

    .line 354
    invoke-virtual {p0}, Ldef/pi;->stop()V

    :cond_2
    return-void
.end method

.method public zx()Landroid/graphics/Bitmap;
    .locals 1

    .line 165
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->zx()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public zy()Lcom/bumptech/glide/load/j;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->zy()Lcom/bumptech/glide/load/j;

    move-result-object v0

    return-object v0
.end method

.method public zz()I
    .locals 1

    .line 194
    iget-object v0, p0, Ldef/pi;->aGf:Ldef/pi$a;

    iget-object v0, v0, Ldef/pi$a;->aGm:Ldef/pm;

    invoke-virtual {v0}, Ldef/pm;->getCurrentIndex()I

    move-result v0

    return v0
.end method
