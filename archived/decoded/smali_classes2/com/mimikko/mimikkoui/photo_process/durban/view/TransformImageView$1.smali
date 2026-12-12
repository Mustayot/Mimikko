.class Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;
.super Ljava/lang/Object;
.source "TransformImageView.java"

# interfaces
.implements Ldef/bdm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->setImagePath(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cKR:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;->cKR:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Bitmap;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)V
    .locals 1
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/photo_process/durban/model/b;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;->cKR:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;

    invoke-static {v0, p2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->a(Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;Lcom/mimikko/mimikkoui/photo_process/durban/model/b;)Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    .line 169
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;->cKR:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;

    const/4 v0, 0x1

    iput-boolean v0, p2, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKO:Z

    .line 170
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;->cKR:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public arD()V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;->cKR:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$1;->cKR:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView;->cKL:Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;->amZ()V

    :cond_0
    return-void
.end method
