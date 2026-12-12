.class public Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;
.super Ljava/lang/Object;
.source "ShadowLayerManager.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static crQ:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;


# instance fields
.field private crR:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->TAG:Ljava/lang/String;

    .line 19
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crQ:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crR:Ljava/util/List;

    return-void
.end method

.method public static alT()Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;
    .locals 1

    .line 27
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crQ:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;)V
    .locals 1

    if-nez p1, :cond_0

    .line 32
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->TAG:Ljava/lang/String;

    const-string v0, "in register shadowLayerPresenter is null."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crR:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 36
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crR:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;)V
    .locals 1

    if-nez p1, :cond_0

    .line 41
    sget-object p1, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->TAG:Ljava/lang/String;

    const-string v0, "in unregister shadowLayerPresenter is null."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crR:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public bc(F)V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crR:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;

    .line 49
    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/c;->setAlpha(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->crR:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method
