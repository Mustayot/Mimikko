.class Lcom/mimikko/mimikkoui/photo_process/durban/loading/d$1;
.super Ljava/lang/Object;
.source "LoadingRenderer.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cIL:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d$1;->cIL:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d$1;->cIL:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->bm(F)V

    .line 38
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d$1;->cIL:Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;->a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;)V

    return-void
.end method
