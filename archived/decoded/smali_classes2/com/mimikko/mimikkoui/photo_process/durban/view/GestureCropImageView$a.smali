.class Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "GestureCropImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$1;)V
    .locals 0

    .line 141
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;)V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->getDoubleTapTargetScale()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    const-wide/16 v4, 0xc8

    invoke-virtual/range {v0 .. v5}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->a(FFFJ)V

    .line 146
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 151
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView$a;->cKa:Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;

    neg-float p2, p3

    neg-float p3, p4

    invoke-virtual {p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/durban/view/GestureCropImageView;->L(FF)V

    const/4 p1, 0x1

    return p1
.end method
