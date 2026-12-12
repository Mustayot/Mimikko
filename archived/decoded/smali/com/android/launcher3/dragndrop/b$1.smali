.class Lcom/android/launcher3/dragndrop/b$1;
.super Ljava/lang/Object;
.source "DragController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/dragndrop/b;->a(Ljava/lang/Runnable;Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mu:Ljava/lang/Runnable;

.field final synthetic UZ:Landroid/view/View;

.field final synthetic Va:Lcom/android/launcher3/dragndrop/b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/dragndrop/b;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/b$1;->Va:Lcom/android/launcher3/dragndrop/b;

    iput-object p2, p0, Lcom/android/launcher3/dragndrop/b$1;->UZ:Landroid/view/View;

    iput-object p3, p0, Lcom/android/launcher3/dragndrop/b$1;->Mu:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 309
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b$1;->UZ:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b$1;->UZ:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b$1;->Mu:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 313
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b$1;->Mu:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
