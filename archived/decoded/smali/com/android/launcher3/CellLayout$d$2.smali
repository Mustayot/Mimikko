.class Lcom/android/launcher3/CellLayout$d$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "CellLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/CellLayout$d;->hK()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic um:Lcom/android/launcher3/CellLayout$d;


# direct methods
.method constructor <init>(Lcom/android/launcher3/CellLayout$d;)V
    .locals 0

    .line 2224
    iput-object p1, p0, Lcom/android/launcher3/CellLayout$d$2;->um:Lcom/android/launcher3/CellLayout$d;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    .line 2227
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d$2;->um:Lcom/android/launcher3/CellLayout$d;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/CellLayout$d;->V(Z)V

    .line 2228
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d$2;->um:Lcom/android/launcher3/CellLayout$d;

    iput-boolean v0, p1, Lcom/android/launcher3/CellLayout$d;->uf:Z

    return-void
.end method
