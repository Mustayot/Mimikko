.class Lcom/android/launcher3/folder/g;
.super Ljava/lang/Object;
.source "PreviewItemDrawingParams.java"


# instance fields
.field abl:F

.field abm:F

.field abn:F

.field abo:Lcom/android/launcher3/folder/d;

.field public abp:Z

.field abq:Landroid/graphics/drawable/Drawable;

.field scale:F


# direct methods
.method constructor <init>(FFFF)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/android/launcher3/folder/g;->abl:F

    .line 34
    iput p2, p0, Lcom/android/launcher3/folder/g;->abm:F

    .line 35
    iput p3, p0, Lcom/android/launcher3/folder/g;->scale:F

    .line 36
    iput p4, p0, Lcom/android/launcher3/folder/g;->abn:F

    return-void
.end method


# virtual methods
.method public d(FFF)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    if-eqz v0, :cond_2

    .line 43
    iget-object v0, p0, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    iget v0, v0, Lcom/android/launcher3/folder/d;->aag:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    iget v0, v0, Lcom/android/launcher3/folder/d;->aah:F

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    iget v0, v0, Lcom/android/launcher3/folder/d;->ud:F

    cmpl-float v0, v0, p3

    if-nez v0, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/d;->cancel()V

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    .line 50
    :cond_2
    :goto_1
    iput p1, p0, Lcom/android/launcher3/folder/g;->abl:F

    .line 51
    iput p2, p0, Lcom/android/launcher3/folder/g;->abm:F

    .line 52
    iput p3, p0, Lcom/android/launcher3/folder/g;->scale:F

    return-void
.end method
