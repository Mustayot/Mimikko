.class public Lcom/android/launcher3/model/d;
.super Lcom/android/launcher3/model/b;
.source "CacheDataUpdatedTask.java"


# static fields
.field public static final adc:I = 0x1

.field public static final ade:I = 0x2


# instance fields
.field private final adf:I

.field private final adg:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final xA:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(ILandroid/os/UserHandle;Ljava/util/HashSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/UserHandle;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    .line 47
    iput p1, p0, Lcom/android/launcher3/model/d;->adf:I

    .line 48
    iput-object p2, p0, Lcom/android/launcher3/model/d;->xA:Landroid/os/UserHandle;

    .line 49
    iput-object p3, p0, Lcom/android/launcher3/model/d;->adg:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 6

    .line 54
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p1

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 58
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 59
    monitor-enter p2

    .line 60
    :try_start_0
    iget-object v2, p2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v2}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/aa;

    .line 61
    instance-of v4, v3, Lcom/android/launcher3/bb;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/android/launcher3/model/d;->xA:Landroid/os/UserHandle;

    iget-object v5, v3, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v4, v5}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 62
    check-cast v3, Lcom/android/launcher3/bb;

    .line 63
    invoke-virtual {v3}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v4

    .line 64
    iget v5, v3, Lcom/android/launcher3/bb;->ze:I

    if-nez v5, :cond_0

    .line 65
    invoke-virtual {p0, v3}, Lcom/android/launcher3/model/d;->i(Lcom/android/launcher3/bb;)Z

    move-result v5

    if-eqz v5, :cond_0

    if-eqz v4, :cond_0

    iget-object v5, p0, Lcom/android/launcher3/model/d;->adg:Ljava/util/HashSet;

    .line 66
    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 67
    iget-boolean v4, v3, Lcom/android/launcher3/bb;->zj:Z

    invoke-virtual {p1, v3, v4}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    .line 68
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 72
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/model/d;->adg:Ljava/util/HashSet;

    iget-object v2, p0, Lcom/android/launcher3/model/d;->xA:Landroid/os/UserHandle;

    invoke-virtual {p3, p1, v2, v0}, Lcom/android/launcher3/b;->a(Ljava/util/HashSet;Landroid/os/UserHandle;Ljava/util/ArrayList;)V

    .line 73
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    iget-object p1, p0, Lcom/android/launcher3/model/d;->xA:Landroid/os/UserHandle;

    invoke-virtual {p0, v1, p1}, Lcom/android/launcher3/model/d;->b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    .line 76
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 77
    new-instance p1, Lcom/android/launcher3/model/d$1;

    invoke-direct {p1, p0, v0}, Lcom/android/launcher3/model/d$1;-><init>(Lcom/android/launcher3/model/d;Ljava/util/ArrayList;)V

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/d;->a(Lcom/android/launcher3/LauncherModel$a;)V

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    .line 73
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public i(Lcom/android/launcher3/bb;)Z
    .locals 1

    .line 87
    iget v0, p0, Lcom/android/launcher3/model/d;->adf:I

    packed-switch v0, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 91
    :pswitch_0
    invoke-virtual {p1}, Lcom/android/launcher3/bb;->ms()Z

    move-result p1

    return p1

    :pswitch_1
    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
