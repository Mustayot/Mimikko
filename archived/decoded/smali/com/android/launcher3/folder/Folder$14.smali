.class Lcom/android/launcher3/folder/Folder$14;
.super Landroid/animation/AnimatorListenerAdapter;
.source "Folder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/Folder;->a(Landroid/animation/AnimatorSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Za:Lcom/android/launcher3/folder/Folder;

.field final synthetic Zd:Landroid/animation/AnimatorSet;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/Folder;Landroid/animation/AnimatorSet;)V
    .locals 0

    .line 527
    iput-object p1, p0, Lcom/android/launcher3/folder/Folder$14;->Za:Lcom/android/launcher3/folder/Folder;

    iput-object p2, p0, Lcom/android/launcher3/folder/Folder$14;->Zd:Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 536
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$14;->Za:Lcom/android/launcher3/folder/Folder;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/folder/Folder;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 530
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$14;->Za:Lcom/android/launcher3/folder/Folder;

    const/4 v0, 0x1

    iput v0, p1, Lcom/android/launcher3/folder/Folder;->mState:I

    .line 531
    iget-object p1, p0, Lcom/android/launcher3/folder/Folder$14;->Za:Lcom/android/launcher3/folder/Folder;

    iget-object v0, p0, Lcom/android/launcher3/folder/Folder$14;->Zd:Landroid/animation/AnimatorSet;

    invoke-static {p1, v0}, Lcom/android/launcher3/folder/Folder;->a(Lcom/android/launcher3/folder/Folder;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;

    return-void
.end method
