.class Ldef/bjz$1;
.super Ljava/lang/Object;
.source "BottleOutWeatherTimePlugin.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bjz;->bG(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cZR:Ldef/bjz;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Ldef/bjz;Landroid/view/View;)V
    .locals 0

    .line 58
    iput-object p1, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    iput-object p2, p0, Ldef/bjz$1;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 6

    .line 61
    iget-object v0, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    invoke-static {v0}, Ldef/bjz;->a(Ldef/bjz;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    .line 63
    iget-object v1, p0, Ldef/bjz$1;->val$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 65
    :cond_0
    iget-object v1, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    invoke-static {v1}, Ldef/bjz;->a(Ldef/bjz;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 66
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lt v0, v2, :cond_1

    return-void

    :cond_1
    int-to-float v2, v0

    .line 69
    iget v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    const-string v3, "BottleOutWeatherTimePlugin"

    .line 70
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "with is not enough, scale it, real width="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", target="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", scale="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v0, v0

    mul-float v0, v0, v2

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 73
    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v0, v0

    mul-float v0, v0, v2

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 75
    iget-object v0, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    iget-object v1, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    invoke-static {v1}, Ldef/bjz;->b(Ldef/bjz;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v0, v1, v2}, Ldef/bjz;->a(Ldef/bjz;Landroid/view/View;F)V

    .line 76
    iget-object v0, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    iget-object v1, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    invoke-static {v1}, Ldef/bjz;->c(Ldef/bjz;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v0, v1, v2}, Ldef/bjz;->a(Ldef/bjz;Landroid/view/View;F)V

    .line 77
    iget-object v0, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    iget-object v1, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    invoke-static {v1}, Ldef/bjz;->d(Ldef/bjz;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v0, v1, v2}, Ldef/bjz;->a(Ldef/bjz;Landroid/view/View;F)V

    .line 78
    iget-object v0, p0, Ldef/bjz$1;->cZR:Ldef/bjz;

    invoke-static {v0}, Ldef/bjz;->a(Ldef/bjz;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    return-void
.end method
