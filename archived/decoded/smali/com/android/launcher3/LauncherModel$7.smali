.class Lcom/android/launcher3/LauncherModel$7;
.super Lcom/android/launcher3/model/b;
.source "LauncherModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/LauncherModel;->b(Lcom/android/launcher3/util/w;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CQ:Lcom/android/launcher3/LauncherModel;

.field final synthetic Dd:Lcom/android/launcher3/util/w;


# direct methods
.method constructor <init>(Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/util/w;)V
    .locals 0

    .line 744
    iput-object p1, p0, Lcom/android/launcher3/LauncherModel$7;->CQ:Lcom/android/launcher3/LauncherModel;

    iput-object p2, p0, Lcom/android/launcher3/LauncherModel$7;->Dd:Lcom/android/launcher3/util/w;

    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 0

    .line 747
    iget-object p1, p0, Lcom/android/launcher3/LauncherModel$7;->Dd:Lcom/android/launcher3/util/w;

    invoke-virtual {p1}, Lcom/android/launcher3/util/w;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/bb;

    .line 748
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 749
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 750
    iget-object p1, p1, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {p0, p2, p1}, Lcom/android/launcher3/LauncherModel$7;->b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    return-void
.end method
