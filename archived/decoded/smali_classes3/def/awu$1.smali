.class Ldef/awu$1;
.super Ljava/util/TimerTask;
.source "MediaHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/awu;->adH()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bZt:Ljava/util/Timer;

.field final synthetic bZu:Ldef/awu;


# direct methods
.method constructor <init>(Ldef/awu;Ljava/util/Timer;)V
    .locals 0

    .line 93
    iput-object p1, p0, Ldef/awu$1;->bZu:Ldef/awu;

    iput-object p2, p0, Ldef/awu$1;->bZt:Ljava/util/Timer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 96
    iget-object v0, p0, Ldef/awu$1;->bZu:Ldef/awu;

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v0, v1}, Ldef/awu;->a(Ldef/awu;F)V

    .line 97
    iget-object v0, p0, Ldef/awu$1;->bZu:Ldef/awu;

    invoke-static {v0}, Ldef/awu;->a(Ldef/awu;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 98
    iget-object v0, p0, Ldef/awu$1;->bZt:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 99
    iget-object v0, p0, Ldef/awu$1;->bZt:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    :cond_0
    return-void
.end method
