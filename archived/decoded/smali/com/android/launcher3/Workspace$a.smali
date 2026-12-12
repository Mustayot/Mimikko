.class Lcom/android/launcher3/Workspace$a;
.super Ljava/lang/Object;
.source "Workspace.java"

# interfaces
.implements Lcom/android/launcher3/ae$a;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/Workspace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private final MA:Lcom/android/launcher3/ae;

.field private MB:Z

.field final synthetic Mc:Lcom/android/launcher3/Workspace;

.field private final Mz:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/af;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Workspace;Ljava/util/ArrayList;Lcom/android/launcher3/ae;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/af;",
            ">;",
            "Lcom/android/launcher3/ae;",
            ")V"
        }
    .end annotation

    .line 4400
    iput-object p1, p0, Lcom/android/launcher3/Workspace$a;->Mc:Lcom/android/launcher3/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4401
    iput-object p2, p0, Lcom/android/launcher3/Workspace$a;->Mz:Ljava/util/ArrayList;

    .line 4402
    iput-object p3, p0, Lcom/android/launcher3/Workspace$a;->MA:Lcom/android/launcher3/ae;

    .line 4403
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/Workspace$a;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x1

    .line 4404
    iput-boolean p1, p0, Lcom/android/launcher3/Workspace$a;->MB:Z

    .line 4406
    iget-object p1, p0, Lcom/android/launcher3/Workspace$a;->MA:Lcom/android/launcher3/ae;

    invoke-virtual {p1, p0}, Lcom/android/launcher3/ae;->a(Lcom/android/launcher3/ae$a;)V

    .line 4409
    iget-object p1, p0, Lcom/android/launcher3/Workspace$a;->mHandler:Landroid/os/Handler;

    const-wide/16 p2, 0x2710

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/Workspace$a;)Ljava/util/ArrayList;
    .locals 0

    .line 4392
    iget-object p0, p0, Lcom/android/launcher3/Workspace$a;->Mz:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public kf()V
    .locals 0

    .line 4438
    invoke-virtual {p0}, Lcom/android/launcher3/Workspace$a;->run()V

    return-void
.end method

.method public run()V
    .locals 3

    .line 4414
    iget-object v0, p0, Lcom/android/launcher3/Workspace$a;->MA:Lcom/android/launcher3/ae;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/ae;->b(Lcom/android/launcher3/ae$a;)V

    .line 4415
    iget-object v0, p0, Lcom/android/launcher3/Workspace$a;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4417
    iget-boolean v0, p0, Lcom/android/launcher3/Workspace$a;->MB:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 4421
    iput-boolean v0, p0, Lcom/android/launcher3/Workspace$a;->MB:Z

    .line 4423
    iget-object v1, p0, Lcom/android/launcher3/Workspace$a;->Mc:Lcom/android/launcher3/Workspace;

    new-instance v2, Lcom/android/launcher3/Workspace$a$1;

    invoke-direct {v2, p0}, Lcom/android/launcher3/Workspace$a$1;-><init>(Lcom/android/launcher3/Workspace$a;)V

    invoke-virtual {v1, v0, v2}, Lcom/android/launcher3/Workspace;->a(ZLcom/android/launcher3/Workspace$c;)V

    return-void
.end method
