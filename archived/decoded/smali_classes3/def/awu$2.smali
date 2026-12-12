.class Ldef/awu$2;
.super Ljava/util/TimerTask;
.source "MediaHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/awu;->a(Ldef/awu$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bZt:Ljava/util/Timer;

.field final synthetic bZu:Ldef/awu;

.field final synthetic bZv:Ldef/awu$a;


# direct methods
.method constructor <init>(Ldef/awu;Ldef/awu$a;Ljava/util/Timer;)V
    .locals 0

    .line 119
    iput-object p1, p0, Ldef/awu$2;->bZu:Ldef/awu;

    iput-object p2, p0, Ldef/awu$2;->bZv:Ldef/awu$a;

    iput-object p3, p0, Ldef/awu$2;->bZt:Ljava/util/Timer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 122
    iget-object v0, p0, Ldef/awu$2;->bZu:Ldef/awu;

    const v1, -0x42333333    # -0.1f

    invoke-static {v0, v1}, Ldef/awu;->a(Ldef/awu;F)V

    .line 123
    iget-object v0, p0, Ldef/awu$2;->bZu:Ldef/awu;

    invoke-static {v0}, Ldef/awu;->a(Ldef/awu;)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 124
    iget-object v0, p0, Ldef/awu$2;->bZu:Ldef/awu;

    invoke-virtual {v0}, Ldef/awu;->pause()V

    .line 125
    iget-object v0, p0, Ldef/awu$2;->bZv:Ldef/awu$a;

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Ldef/awu$2;->bZv:Ldef/awu$a;

    invoke-interface {v0}, Ldef/awu$a;->adD()V

    .line 128
    :cond_0
    iget-object v0, p0, Ldef/awu$2;->bZt:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 129
    iget-object v0, p0, Ldef/awu$2;->bZt:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    :cond_1
    return-void
.end method
