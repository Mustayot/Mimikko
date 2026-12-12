.class Lcom/android/launcher3/folder/h$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PreviewItemManager.java"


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

    .line 257
    iput-object p1, p0, Lcom/android/launcher3/folder/h$2;->abF:Lcom/android/launcher3/folder/h;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 260
    iget-object p1, p0, Lcom/android/launcher3/folder/h$2;->abF:Lcom/android/launcher3/folder/h;

    invoke-static {p1}, Lcom/android/launcher3/folder/h;->a(Lcom/android/launcher3/folder/h;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method
