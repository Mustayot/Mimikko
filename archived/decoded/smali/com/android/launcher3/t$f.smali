.class Lcom/android/launcher3/t$f;
.super Ljava/lang/Object;
.source "IconCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "f"
.end annotation


# instance fields
.field private final xO:J

.field private final xP:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/PackageInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final xQ:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/android/launcher3/compat/f;",
            ">;"
        }
    .end annotation
.end field

.field private final xR:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/android/launcher3/compat/f;",
            ">;"
        }
    .end annotation
.end field

.field private final xS:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic xy:Lcom/android/launcher3/t;


# direct methods
.method constructor <init>(Lcom/android/launcher3/t;JLjava/util/HashMap;Ljava/util/Stack;Ljava/util/Stack;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/content/pm/PackageInfo;",
            ">;",
            "Ljava/util/Stack<",
            "Lcom/android/launcher3/compat/f;",
            ">;",
            "Ljava/util/Stack<",
            "Lcom/android/launcher3/compat/f;",
            ">;)V"
        }
    .end annotation

    .line 776
    iput-object p1, p0, Lcom/android/launcher3/t$f;->xy:Lcom/android/launcher3/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 772
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/t$f;->xS:Ljava/util/HashSet;

    .line 777
    iput-wide p2, p0, Lcom/android/launcher3/t$f;->xO:J

    .line 778
    iput-object p4, p0, Lcom/android/launcher3/t$f;->xP:Ljava/util/HashMap;

    .line 779
    iput-object p5, p0, Lcom/android/launcher3/t$f;->xQ:Ljava/util/Stack;

    .line 780
    iput-object p6, p0, Lcom/android/launcher3/t$f;->xR:Ljava/util/Stack;

    return-void
.end method


# virtual methods
.method public iD()V
    .locals 6

    .line 816
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xy:Lcom/android/launcher3/t;

    iget-object v0, v0, Lcom/android/launcher3/t;->xu:Landroid/os/Handler;

    sget-object v1, Lcom/android/launcher3/t;->xj:Ljava/lang/Object;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-virtual {v0, p0, v1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method public run()V
    .locals 7

    .line 785
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xR:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 786
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xR:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/launcher3/compat/f;

    .line 787
    invoke-virtual {v2}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 788
    iget-object v1, p0, Lcom/android/launcher3/t$f;->xP:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 789
    iget-object v1, p0, Lcom/android/launcher3/t$f;->xy:Lcom/android/launcher3/t;

    iget-wide v4, p0, Lcom/android/launcher3/t$f;->xO:J

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/compat/f;Landroid/content/pm/PackageInfo;JZ)V

    .line 790
    iget-object v1, p0, Lcom/android/launcher3/t$f;->xS:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 792
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xR:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/t$f;->xS:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 794
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xy:Lcom/android/launcher3/t;

    invoke-static {v0}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/t;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/t$f;->xS:Ljava/util/HashSet;

    iget-object v2, p0, Lcom/android/launcher3/t$f;->xy:Lcom/android/launcher3/t;

    iget-object v2, v2, Lcom/android/launcher3/t;->xn:Lcom/android/launcher3/compat/s;

    iget-wide v3, p0, Lcom/android/launcher3/t$f;->xO:J

    .line 795
    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/compat/s;->getUserForSerialNumber(J)Landroid/os/UserHandle;

    move-result-object v2

    .line 794
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Ljava/util/HashSet;Landroid/os/UserHandle;)V

    .line 799
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/t$f;->iD()V

    goto :goto_0

    .line 800
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xQ:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 801
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xQ:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/launcher3/compat/f;

    .line 802
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xP:Ljava/util/HashMap;

    invoke-virtual {v2}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/content/pm/PackageInfo;

    if-eqz v3, :cond_2

    .line 806
    iget-object v1, p0, Lcom/android/launcher3/t$f;->xy:Lcom/android/launcher3/t;

    iget-wide v4, p0, Lcom/android/launcher3/t$f;->xO:J

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/compat/f;Landroid/content/pm/PackageInfo;JZ)V

    .line 809
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/t$f;->xQ:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 810
    invoke-virtual {p0}, Lcom/android/launcher3/t$f;->iD()V

    :cond_3
    :goto_0
    return-void
.end method
