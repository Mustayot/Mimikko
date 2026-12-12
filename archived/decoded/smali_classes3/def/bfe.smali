.class public Ldef/bfe;
.super Ljava/lang/Object;
.source "ThemeApplyAction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bfe$a;,
        Ldef/bfe$b;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "bfe"


# instance fields
.field private bRY:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private cQU:Ldef/bff;

.field private cQV:Ldef/bfe$b;

.field private cQW:J

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ldef/bff;)V
    .locals 1
    .param p1    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bff;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ldef/bfe;->mContext:Landroid/content/Context;

    .line 33
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ldef/bfe;->bRY:Ljava/lang/ref/WeakReference;

    .line 34
    iput-object p2, p0, Ldef/bfe;->cQU:Ldef/bff;

    .line 35
    new-instance p1, Ldef/bfe$b;

    invoke-direct {p1, p0}, Ldef/bfe$b;-><init>(Ldef/bfe;)V

    iput-object p1, p0, Ldef/bfe;->cQV:Ldef/bfe$b;

    return-void
.end method

.method static synthetic a(Ldef/bfe;)Ldef/bff;
    .locals 0

    .line 20
    iget-object p0, p0, Ldef/bfe;->cQU:Ldef/bff;

    return-object p0
.end method

.method private att()V
    .locals 1

    .line 68
    iget-object v0, p0, Ldef/bfe;->cQU:Ldef/bff;

    iget-boolean v0, v0, Ldef/bff;->cRc:Z

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Ldef/bfe;->bRY:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method static synthetic b(Ldef/bfe;)Landroid/content/Context;
    .locals 0

    .line 20
    iget-object p0, p0, Ldef/bfe;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic c(Ldef/bfe;)Ldef/bfe$b;
    .locals 0

    .line 20
    iget-object p0, p0, Ldef/bfe;->cQV:Ldef/bfe$b;

    return-object p0
.end method


# virtual methods
.method public afu()V
    .locals 2

    .line 49
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldef/bfc;->eE(Z)V

    .line 50
    iget-object v0, p0, Ldef/bfe;->cQU:Ldef/bff;

    iget-object v0, v0, Ldef/bff;->cRd:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bfe;->cQU:Ldef/bff;

    iget-object v0, v0, Ldef/bff;->cRd:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bfg;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 52
    invoke-interface {v0}, Ldef/bfg;->afu()V

    :cond_1
    return-void
.end method

.method public afv()V
    .locals 6

    .line 57
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bfc;->eE(Z)V

    .line 58
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfc;->atq()V

    .line 59
    invoke-direct {p0}, Ldef/bfe;->att()V

    .line 60
    iget-object v0, p0, Ldef/bfe;->cQU:Ldef/bff;

    iget-object v0, v0, Ldef/bff;->cRd:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bfe;->cQU:Ldef/bff;

    iget-object v0, v0, Ldef/bff;->cRd:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bfg;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 62
    invoke-interface {v0}, Ldef/bfg;->afv()V

    .line 64
    :cond_1
    sget-object v0, Ldef/bfe;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applyTheme time spent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Ldef/bfe;->cQW:J

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bfn;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public ats()V
    .locals 2

    .line 40
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfc;->atr()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 43
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/bfe;->cQW:J

    .line 44
    invoke-virtual {p0}, Ldef/bfe;->afu()V

    .line 45
    new-instance v0, Ldef/bfe$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/bfe$a;-><init>(Ldef/bfe;Ldef/bfe$1;)V

    invoke-static {v0}, Ldef/bfd;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public atu()V
    .locals 1

    .line 77
    iget-object v0, p0, Ldef/bfe;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Ldef/bfe;->bRY:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, Ldef/bfe;->bRY:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method
