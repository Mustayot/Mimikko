.class public Ldef/ayq;
.super Ljava/lang/Object;
.source "AssistantShadowManager.java"


# instance fields
.field private cqH:Ldef/ays$a;

.field private cqJ:Ldef/ays;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ldef/ayq$1;

    invoke-direct {v0, p0}, Ldef/ayq$1;-><init>(Ldef/ayq;)V

    iput-object v0, p0, Ldef/ayq;->cqH:Ldef/ays$a;

    return-void
.end method

.method static synthetic a(Ldef/ayq;Lcom/android/launcher3/CellLayout;)Z
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Ldef/ayq;->i(Lcom/android/launcher3/CellLayout;)Z

    move-result p0

    return p0
.end method

.method private i(Lcom/android/launcher3/CellLayout;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "com.mimikko.mimikkoui.servicepage_service.ServicePageService"

    .line 39
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getBindFullScreenWidgetAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;)V
    .locals 2

    .line 24
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->alT()Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->bc(F)V

    .line 25
    new-instance v0, Ldef/ays;

    invoke-direct {v0}, Ldef/ays;-><init>()V

    iput-object v0, p0, Ldef/ayq;->cqJ:Ldef/ays;

    .line 26
    iget-object v0, p0, Ldef/ayq;->cqJ:Ldef/ays;

    iget-object v1, p0, Ldef/ayq;->cqH:Ldef/ays$a;

    invoke-virtual {v0, p1, v1}, Ldef/ays;->a(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/a;Ldef/ays$a;)V

    return-void
.end method

.method public destroy()V
    .locals 1

    .line 30
    iget-object v0, p0, Ldef/ayq;->cqJ:Ldef/ays;

    if-eqz v0, :cond_0

    .line 31
    iget-object v0, p0, Ldef/ayq;->cqJ:Ldef/ays;

    invoke-virtual {v0}, Ldef/ays;->alC()V

    :cond_0
    return-void
.end method
