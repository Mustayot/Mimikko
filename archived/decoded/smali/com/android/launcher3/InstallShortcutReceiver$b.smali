.class Lcom/android/launcher3/InstallShortcutReceiver$b;
.super Lcom/android/launcher3/util/w;
.source "InstallShortcutReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/InstallShortcutReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/launcher3/util/w<",
        "Ljava/util/List<",
        "Landroid/util/Pair<",
        "Lcom/android/launcher3/aa;",
        "Ljava/lang/Object;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final ym:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/InstallShortcutReceiver$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/InstallShortcutReceiver$c;",
            ">;)V"
        }
    .end annotation

    .line 616
    invoke-direct {p0}, Lcom/android/launcher3/util/w;-><init>()V

    .line 617
    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$b;->mContext:Landroid/content/Context;

    .line 618
    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$b;->ym:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 611
    invoke-virtual {p0}, Lcom/android/launcher3/InstallShortcutReceiver$b;->iH()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public iH()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Lcom/android/launcher3/aa;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 627
    invoke-static {}, Lcom/android/launcher3/util/v;->tb()V

    .line 628
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 629
    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$b;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v1

    .line 630
    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$b;->ym:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/InstallShortcutReceiver$c;

    .line 632
    iget-object v4, v3, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-static {v4}, Lcom/android/launcher3/InstallShortcutReceiver;->d(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v4

    .line 633
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    iget-object v5, v3, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    invoke-virtual {v1, v4, v5}, Lcom/android/launcher3/compat/i;->g(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 641
    :cond_0
    invoke-virtual {v3}, Lcom/android/launcher3/InstallShortcutReceiver$c;->iJ()Landroid/util/Pair;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method
