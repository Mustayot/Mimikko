.class Lcom/android/launcher3/am$1;
.super Lcom/android/launcher3/am$a;
.source "LauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/am;->al(Z)V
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

    .line 132
    iput-object p1, p0, Lcom/android/launcher3/am$1;->Fh:Lcom/android/launcher3/am;

    invoke-direct {p0, p2}, Lcom/android/launcher3/am$a;-><init>(F)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;
    .locals 0

    .line 141
    new-instance p1, Lcom/android/launcher3/am$1$1;

    invoke-direct {p1, p0, p2}, Lcom/android/launcher3/am$1$1;-><init>(Lcom/android/launcher3/am$1;Landroid/view/View;)V

    return-object p1
.end method

.method public lu()F
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/android/launcher3/am$1;->Fh:Lcom/android/launcher3/am;

    iget-object v0, v0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/k;->vZ:I

    .line 136
    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    return v0
.end method

.method public lv()V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/android/launcher3/am$1;->Fh:Lcom/android/launcher3/am;

    iget-object v0, v0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    invoke-virtual {v0}, Ldef/he;->rg()V

    return-void
.end method
