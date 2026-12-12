.class Lcom/android/launcher3/InstallShortcutReceiver$c$1;
.super Lcom/android/launcher3/util/w;
.source "InstallShortcutReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/InstallShortcutReceiver$c;->iJ()Landroid/util/Pair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/launcher3/util/w<",
        "Lcom/android/launcher3/bb;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic ys:Lcom/android/launcher3/ad;

.field final synthetic yt:Lcom/android/launcher3/bb;

.field final synthetic yu:Lcom/android/launcher3/InstallShortcutReceiver$c;


# direct methods
.method constructor <init>(Lcom/android/launcher3/InstallShortcutReceiver$c;Lcom/android/launcher3/ad;Lcom/android/launcher3/bb;)V
    .locals 0

    .line 472
    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->yu:Lcom/android/launcher3/InstallShortcutReceiver$c;

    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->ys:Lcom/android/launcher3/ad;

    iput-object p3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->yt:Lcom/android/launcher3/bb;

    invoke-direct {p0}, Lcom/android/launcher3/util/w;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 472
    invoke-virtual {p0}, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->iL()Lcom/android/launcher3/bb;

    move-result-object v0

    return-object v0
.end method

.method public iL()Lcom/android/launcher3/bb;
    .locals 4

    .line 475
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->ys:Lcom/android/launcher3/ad;

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->yt:Lcom/android/launcher3/bb;

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->yu:Lcom/android/launcher3/InstallShortcutReceiver$c;

    iget-object v2, v2, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V

    .line 477
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c$1;->yt:Lcom/android/launcher3/bb;

    return-object v0
.end method
