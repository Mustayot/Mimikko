.class final Ldef/amp$a;
.super Ljava/lang/Object;
.source "DownloadTask.java"

# interfaces
.implements Ldef/amm$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/amp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# instance fields
.field private final bvk:Ldef/amp;


# direct methods
.method private constructor <init>(Ldef/amp;)V
    .locals 1

    .line 669
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 670
    iput-object p1, p0, Ldef/amp$a;->bvk:Ldef/amp;

    .line 671
    iget-object p1, p0, Ldef/amp$a;->bvk:Ldef/amp;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldef/amp;->a(Ldef/amp;Z)Z

    return-void
.end method

.method synthetic constructor <init>(Ldef/amp;Ldef/amp$1;)V
    .locals 0

    .line 666
    invoke-direct {p0, p1}, Ldef/amp$a;-><init>(Ldef/amp;)V

    return-void
.end method


# virtual methods
.method public Sk()I
    .locals 5

    .line 676
    iget-object v0, p0, Ldef/amp$a;->bvk:Ldef/amp;

    invoke-virtual {v0}, Ldef/amp;->getId()I

    move-result v0

    .line 678
    sget-boolean v1, Ldef/apc;->bBo:Z

    if-eqz v1, :cond_0

    const-string v1, "add the task[%d] to the queue"

    const/4 v2, 0x1

    .line 679
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {p0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 682
    :cond_0
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v1

    iget-object v2, p0, Ldef/amp$a;->bvk:Ldef/amp;

    invoke-virtual {v1, v2}, Ldef/amw;->c(Ldef/amm$b;)V

    return v0
.end method
