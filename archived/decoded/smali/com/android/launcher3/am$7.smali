.class Lcom/android/launcher3/am$7;
.super Lcom/android/launcher3/am$a;
.source "LauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Fh:Lcom/android/launcher3/am;


# direct methods
.method constructor <init>(Lcom/android/launcher3/am;F)V
    .locals 0

    .line 431
    iput-object p1, p0, Lcom/android/launcher3/am$7;->Fh:Lcom/android/launcher3/am;

    invoke-direct {p0, p2}, Lcom/android/launcher3/am$a;-><init>(F)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;
    .locals 0

    .line 435
    new-instance p2, Lcom/android/launcher3/am$7$1;

    invoke-direct {p2, p0, p1}, Lcom/android/launcher3/am$7$1;-><init>(Lcom/android/launcher3/am$7;Landroid/view/View;)V

    return-object p2
.end method

.method public lv()V
    .locals 1

    .line 444
    iget-object v0, p0, Lcom/android/launcher3/am$7;->Fh:Lcom/android/launcher3/am;

    iget-object v0, v0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    invoke-virtual {v0}, Ldef/he;->rg()V

    return-void
.end method
