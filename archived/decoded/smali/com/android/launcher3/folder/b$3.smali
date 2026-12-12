.class Lcom/android/launcher3/folder/b$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FolderAnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/b;->ql()Landroid/animation/AnimatorSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Zp:Lcom/android/launcher3/folder/b;


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/b;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/android/launcher3/folder/b$3;->Zp:Lcom/android/launcher3/folder/b;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 238
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 239
    iget-object p1, p0, Lcom/android/launcher3/folder/b$3;->Zp:Lcom/android/launcher3/folder/b;

    invoke-static {p1}, Lcom/android/launcher3/folder/b;->a(Lcom/android/launcher3/folder/b;)Lcom/android/launcher3/folder/Folder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/Folder;->setTranslationX(F)V

    .line 240
    iget-object p1, p0, Lcom/android/launcher3/folder/b$3;->Zp:Lcom/android/launcher3/folder/b;

    invoke-static {p1}, Lcom/android/launcher3/folder/b;->a(Lcom/android/launcher3/folder/b;)Lcom/android/launcher3/folder/Folder;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/Folder;->setTranslationY(F)V

    .line 241
    sget-boolean p1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz p1, :cond_0

    .line 242
    iget-object p1, p0, Lcom/android/launcher3/folder/b$3;->Zp:Lcom/android/launcher3/folder/b;

    invoke-static {p1}, Lcom/android/launcher3/folder/b;->a(Lcom/android/launcher3/folder/b;)Lcom/android/launcher3/folder/Folder;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/Folder;->setTranslationZ(F)V

    .line 244
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/b$3;->Zp:Lcom/android/launcher3/folder/b;

    invoke-static {p1}, Lcom/android/launcher3/folder/b;->a(Lcom/android/launcher3/folder/b;)Lcom/android/launcher3/folder/Folder;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/Folder;->setScaleX(F)V

    .line 245
    iget-object p1, p0, Lcom/android/launcher3/folder/b$3;->Zp:Lcom/android/launcher3/folder/b;

    invoke-static {p1}, Lcom/android/launcher3/folder/b;->a(Lcom/android/launcher3/folder/b;)Lcom/android/launcher3/folder/Folder;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/folder/Folder;->setScaleY(F)V

    return-void
.end method
