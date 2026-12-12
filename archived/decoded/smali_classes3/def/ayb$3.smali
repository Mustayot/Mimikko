.class Ldef/ayb$3;
.super Lcom/android/launcher3/am$a;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->dy(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cky:Ldef/ayb;


# direct methods
.method constructor <init>(Ldef/ayb;F)V
    .locals 0

    .line 140
    iput-object p1, p0, Ldef/ayb$3;->cky:Ldef/ayb;

    invoke-direct {p0, p2}, Lcom/android/launcher3/am$a;-><init>(F)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;
    .locals 0

    .line 144
    new-instance p2, Ldef/ayb$3$1;

    invoke-direct {p2, p0, p1}, Ldef/ayb$3$1;-><init>(Ldef/ayb$3;Landroid/view/View;)V

    return-object p2
.end method

.method public lv()V
    .locals 1

    .line 155
    iget-object v0, p0, Ldef/ayb$3;->cky:Ldef/ayb;

    invoke-static {v0}, Ldef/ayb;->a(Ldef/ayb;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v0

    invoke-virtual {v0}, Ldef/he;->rg()V

    return-void
.end method
