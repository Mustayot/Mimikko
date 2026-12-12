.class Lcom/android/launcher3/folder/d$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FolderPreviewItemAnim.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/d;-><init>(Lcom/android/launcher3/folder/h;Lcom/android/launcher3/folder/g;IIIIILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AZ:Ljava/lang/Runnable;

.field final synthetic aai:Lcom/android/launcher3/folder/g;

.field final synthetic aan:Lcom/android/launcher3/folder/d;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/d;Ljava/lang/Runnable;Lcom/android/launcher3/folder/g;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/android/launcher3/folder/d$2;->aan:Lcom/android/launcher3/folder/d;

    iput-object p2, p0, Lcom/android/launcher3/folder/d$2;->AZ:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/android/launcher3/folder/d$2;->aai:Lcom/android/launcher3/folder/g;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 75
    iget-object p1, p0, Lcom/android/launcher3/folder/d$2;->AZ:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 76
    iget-object p1, p0, Lcom/android/launcher3/folder/d$2;->AZ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 78
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/d$2;->aai:Lcom/android/launcher3/folder/g;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/launcher3/folder/g;->abo:Lcom/android/launcher3/folder/d;

    return-void
.end method
