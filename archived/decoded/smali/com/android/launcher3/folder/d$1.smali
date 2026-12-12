.class Lcom/android/launcher3/folder/d$1;
.super Ljava/lang/Object;
.source "FolderPreviewItemAnim.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/d;-><init>(Lcom/android/launcher3/folder/h;Lcom/android/launcher3/folder/g;IIIIILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aai:Lcom/android/launcher3/folder/g;

.field final synthetic aaj:F

.field final synthetic aak:F

.field final synthetic aal:F

.field final synthetic aam:Lcom/android/launcher3/folder/h;

.field final synthetic aan:Lcom/android/launcher3/folder/d;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/d;Lcom/android/launcher3/folder/g;FFFLcom/android/launcher3/folder/h;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/android/launcher3/folder/d$1;->aan:Lcom/android/launcher3/folder/d;

    iput-object p2, p0, Lcom/android/launcher3/folder/d$1;->aai:Lcom/android/launcher3/folder/g;

    iput p3, p0, Lcom/android/launcher3/folder/d$1;->aaj:F

    iput p4, p0, Lcom/android/launcher3/folder/d$1;->aak:F

    iput p5, p0, Lcom/android/launcher3/folder/d$1;->aal:F

    iput-object p6, p0, Lcom/android/launcher3/folder/d$1;->aam:Lcom/android/launcher3/folder/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 64
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 66
    iget-object v0, p0, Lcom/android/launcher3/folder/d$1;->aai:Lcom/android/launcher3/folder/g;

    iget v1, p0, Lcom/android/launcher3/folder/d$1;->aaj:F

    iget-object v2, p0, Lcom/android/launcher3/folder/d$1;->aan:Lcom/android/launcher3/folder/d;

    iget v2, v2, Lcom/android/launcher3/folder/d;->aag:F

    iget v3, p0, Lcom/android/launcher3/folder/d$1;->aaj:F

    sub-float/2addr v2, v3

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lcom/android/launcher3/folder/g;->abl:F

    .line 67
    iget-object v0, p0, Lcom/android/launcher3/folder/d$1;->aai:Lcom/android/launcher3/folder/g;

    iget v1, p0, Lcom/android/launcher3/folder/d$1;->aak:F

    iget-object v2, p0, Lcom/android/launcher3/folder/d$1;->aan:Lcom/android/launcher3/folder/d;

    iget v2, v2, Lcom/android/launcher3/folder/d;->aah:F

    iget v3, p0, Lcom/android/launcher3/folder/d$1;->aak:F

    sub-float/2addr v2, v3

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lcom/android/launcher3/folder/g;->abm:F

    .line 68
    iget-object v0, p0, Lcom/android/launcher3/folder/d$1;->aai:Lcom/android/launcher3/folder/g;

    iget v1, p0, Lcom/android/launcher3/folder/d$1;->aal:F

    iget-object v2, p0, Lcom/android/launcher3/folder/d$1;->aan:Lcom/android/launcher3/folder/d;

    iget v2, v2, Lcom/android/launcher3/folder/d;->ud:F

    iget v3, p0, Lcom/android/launcher3/folder/d$1;->aal:F

    sub-float/2addr v2, v3

    mul-float p1, p1, v2

    add-float/2addr v1, p1

    iput v1, v0, Lcom/android/launcher3/folder/g;->scale:F

    .line 69
    iget-object p1, p0, Lcom/android/launcher3/folder/d$1;->aam:Lcom/android/launcher3/folder/h;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/h;->qR()V

    return-void
.end method
