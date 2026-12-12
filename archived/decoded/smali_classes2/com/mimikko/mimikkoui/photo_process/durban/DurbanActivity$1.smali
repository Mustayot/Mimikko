.class Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$1;
.super Ljava/lang/Object;
.source "DurbanActivity.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/photo_process/durban/view/TransformImageView$a;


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

    .line 199
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$1;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public amZ()V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$1;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->b(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)V

    return-void
.end method

.method public arB()V
    .locals 3

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity$1;->cIg:Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;->a(Lcom/mimikko/mimikkoui/photo_process/durban/DurbanActivity;)Lcom/mimikko/mimikkoui/photo_process/durban/view/CropView;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/view/ViewCompat;->animate(Landroid/view/View;)Landroid/support/v4/view/ViewPropertyAnimatorCompat;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 211
    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPropertyAnimatorCompat;->alpha(F)Landroid/support/v4/view/ViewPropertyAnimatorCompat;

    move-result-object v0

    const-wide/16 v1, 0x12c

    .line 212
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroid/support/v4/view/ViewPropertyAnimatorCompat;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 213
    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPropertyAnimatorCompat;->setInterpolator(Landroid/view/animation/Interpolator;)Landroid/support/v4/view/ViewPropertyAnimatorCompat;

    return-void
.end method

.method public bk(F)V
    .locals 0

    return-void
.end method

.method public bl(F)V
    .locals 0

    return-void
.end method
