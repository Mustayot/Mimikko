.class Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;
.super Ljava/lang/Object;
.source "DurbanActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 257
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 258
    sget v0, Ldef/bbg$h;->layout_controller_rotation_left:I

    if-ne p1, v0, :cond_0

    .line 259
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    const/high16 v0, -0x3d4c0000    # -90.0f

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->bp(F)V

    .line 260
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImageToWrapCropBounds()V

    goto/16 :goto_0

    .line 261
    :cond_0
    sget v0, Ldef/bbg$h;->layout_controller_rotation_right:I

    if-ne p1, v0, :cond_1

    .line 262
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    const/high16 v0, 0x42b40000    # 90.0f

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->bp(F)V

    .line 263
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImageToWrapCropBounds()V

    goto :goto_0

    .line 264
    :cond_1
    sget v0, Ldef/bbg$h;->layout_controller_scale_big:I

    const/high16 v1, 0x41200000    # 10.0f

    if-ne p1, v0, :cond_2

    .line 265
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getCurrentScale()F

    move-result v0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    .line 266
    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getMaxScale()F

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {v3}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getMinScale()F

    move-result v3

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 265
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->bn(F)V

    .line 267
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImageToWrapCropBounds()V

    goto :goto_0

    .line 268
    :cond_2
    sget v0, Ldef/bbg$h;->layout_controller_scale_small:I

    if-ne p1, v0, :cond_3

    .line 269
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getCurrentScale()F

    move-result v0

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    .line 270
    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getMaxScale()F

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {v3}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getMinScale()F

    move-result v3

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    sub-float/2addr v0, v2

    .line 269
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->bo(F)V

    .line 271
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$2;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->c(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->setImageToWrapCropBounds()V

    :cond_3
    :goto_0
    return-void
.end method
