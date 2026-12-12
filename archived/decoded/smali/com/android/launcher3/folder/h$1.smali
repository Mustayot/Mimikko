.class Lcom/android/launcher3/folder/h$1;
.super Ljava/lang/Object;
.source "PreviewItemManager.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/h;->bh(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic abF:Lcom/android/launcher3/folder/h;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/h;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/android/launcher3/folder/h$1;->abF:Lcom/android/launcher3/folder/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/android/launcher3/folder/h$1;->abF:Lcom/android/launcher3/folder/h;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/android/launcher3/folder/h;->a(Lcom/android/launcher3/folder/h;F)F

    .line 254
    iget-object p1, p0, Lcom/android/launcher3/folder/h$1;->abF:Lcom/android/launcher3/folder/h;

    invoke-virtual {p1}, Lcom/android/launcher3/folder/h;->qR()V

    return-void
.end method
