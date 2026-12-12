.class Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "GestureCropImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$1;)V
    .locals 0

    .line 132
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 3

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->a(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)F

    move-result v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$c;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->b(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)F

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->n(FFF)V

    const/4 p1, 0x1

    return p1
.end method
