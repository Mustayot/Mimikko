.class Lcom/android/launcher3/LauncherModel$5;
.super Lcom/android/launcher3/model/b;
.source "LauncherModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/LauncherModel;->b(Lcom/android/launcher3/compat/m$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CQ:Lcom/android/launcher3/LauncherModel;

.field final synthetic CZ:Lcom/android/launcher3/compat/m$a;


# direct methods
.method constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/compat/m$a;)V
    .locals 0

    .line 624
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel$5;->CQ:Lcom/android/launcher3/LauncherModel;

    iput-object p2, p0, Lcom/android/launcher3/LauncherModel$5;->CZ:Lcom/android/launcher3/compat/m$a;

    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 0

    .line 627
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/android/launcher3/LauncherModel$5;->CZ:Lcom/android/launcher3/compat/m$a;

    invoke-virtual {p3, p1, p2}, Lcom/android/launcher3/b;->a(Landroid/content/Context;Lcom/android/launcher3/compat/m$a;)V

    .line 628
    iget-object p1, p3, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 629
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p3, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 630
    iget-object p2, p3, Lcom/android/launcher3/b;->ph:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 631
    new-instance p2, Lcom/android/launcher3/LauncherModel$5$1;

    invoke-direct {p2, p0, p1}, Lcom/android/launcher3/LauncherModel$5$1;-><init>(Lcom/android/launcher3/LauncherModel$5;Ljava/util/ArrayList;)V

    invoke-virtual {p0, p2}, Lcom/android/launcher3/LauncherModel$5;->a(Lcom/android/launcher3/LauncherModel$a;)V

    :cond_0
    return-void
.end method
