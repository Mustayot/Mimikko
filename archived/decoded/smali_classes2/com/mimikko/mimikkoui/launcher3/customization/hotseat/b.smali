.class public Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;
.super Ljava/lang/Object;
.source "MimikkoHotseatPresenter.java"


# instance fields
.field private context:Landroid/content/Context;

.field private cqF:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

.field private cqG:Ldef/ays;

.field private cqH:Ldef/ays$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqH:Ldef/ays$a;

    .line 22
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->context:Landroid/content/Context;

    .line 23
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqF:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqF:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    return-object p0
.end method

.method private synthetic alp()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqF:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 41
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqF:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;->getLayout()Lcom/android/launcher3/CellLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/CellLayout;->setY(F)V

    :cond_0
    return-void
.end method

.method private synthetic alq()V
    .locals 3

    .line 28
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->refresh()V

    .line 30
    new-instance v0, Ldef/ays;

    invoke-direct {v0}, Ldef/ays;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqG:Ldef/ays;

    .line 31
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqF:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;->getWorkspace()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 32
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqG:Ldef/ays;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqF:Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/a;->getWorkspace()Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqH:Ldef/ays$a;

    invoke-virtual {v0, v1, v2}, Ldef/ays;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;Ldef/ays$a;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$Iu7SkYbbCxaoHW-bhW5qcpzPtgY(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->alp()V

    return-void
.end method

.method public static synthetic lambda$bLBdI8774RbVt-kSFrZxqekV7t4(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->alq()V

    return-void
.end method


# virtual methods
.method public aln()V
    .locals 1

    .line 27
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/-$$Lambda$b$bLBdI8774RbVt-kSFrZxqekV7t4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/-$$Lambda$b$bLBdI8774RbVt-kSFrZxqekV7t4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method public alo()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqG:Ldef/ays;

    if-eqz v0, :cond_0

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;->cqG:Ldef/ays;

    invoke-virtual {v0}, Ldef/ays;->alC()V

    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 1

    .line 39
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/-$$Lambda$b$Iu7SkYbbCxaoHW-bhW5qcpzPtgY;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/-$$Lambda$b$Iu7SkYbbCxaoHW-bhW5qcpzPtgY;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/b;)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method
