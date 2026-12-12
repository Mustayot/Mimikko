.class public Ldef/ayf;
.super Ljava/lang/Object;
.source "MimikkoAllAppContainerPresenter.java"


# instance fields
.field private ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field private cmQ:Ldef/aye;

.field private cmR:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

.field private cmS:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

.field private cml:Ldef/ayd;


# direct methods
.method public constructor <init>(Ldef/ayd;Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ldef/ayf$1;

    invoke-direct {v0, p0}, Ldef/ayf$1;-><init>(Ldef/ayf;)V

    iput-object v0, p0, Ldef/ayf;->cmS:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

    .line 63
    iput-object p2, p0, Ldef/ayf;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 64
    iput-object p1, p0, Ldef/ayf;->cml:Ldef/ayd;

    .line 65
    invoke-interface {p1}, Ldef/ayd;->getSearchBar()Ldef/aye;

    move-result-object p2

    iput-object p2, p0, Ldef/ayf;->cmQ:Ldef/aye;

    .line 66
    iget-object p2, p0, Ldef/ayf;->cmQ:Ldef/aye;

    const/4 v0, 0x1

    invoke-interface {p2, v0}, Ldef/aye;->setSearchBarMode(I)V

    .line 67
    iget-object p2, p0, Ldef/ayf;->cmQ:Ldef/aye;

    iget-object v0, p0, Ldef/ayf;->cmS:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;

    invoke-interface {p2, v0}, Ldef/aye;->setRightIconClickCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;)V

    .line 68
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajt()I

    move-result p2

    invoke-interface {p1, p2}, Ldef/ayd;->setColumnsPerRow(I)V

    return-void
.end method

.method static synthetic a(Ldef/ayf;)Ldef/ayd;
    .locals 0

    .line 26
    iget-object p0, p0, Ldef/ayf;->cml:Ldef/ayd;

    return-object p0
.end method

.method static synthetic a(Ldef/ayf;Lio/reactivex/functions/Consumer;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Ldef/ayf;->a(Lio/reactivex/functions/Consumer;)V

    return-void
.end method

.method private a(Lio/reactivex/functions/Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/functions/Consumer<",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;>;)V"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Ldef/ayf;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->ac(Z)Z

    .line 73
    iget-object v0, p0, Ldef/ayf;->cmQ:Ldef/aye;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ldef/aye;->setSearchBarMode(I)V

    .line 74
    iget-object v0, p0, Ldef/ayf;->cml:Ldef/ayd;

    invoke-interface {v0, v1}, Ldef/ayd;->setAppListMode(I)V

    .line 75
    iget-object v0, p0, Ldef/ayf;->cml:Ldef/ayd;

    invoke-interface {v0}, Ldef/ayd;->getSelectedInfos()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 77
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v1, :cond_0

    goto :goto_1

    .line 82
    :cond_0
    :try_start_0
    invoke-interface {p1, v0}, Lio/reactivex/functions/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 84
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method static synthetic b(Ldef/ayf;)Lcom/mimikko/mimikkoui/launcher3/customization/a;
    .locals 0

    .line 26
    iget-object p0, p0, Ldef/ayf;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    return-object p0
.end method

.method static synthetic c(Ldef/ayf;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;
    .locals 0

    .line 26
    iget-object p0, p0, Ldef/ayf;->cmR:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

    return-object p0
.end method


# virtual methods
.method public ajF()V
    .locals 1

    .line 95
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public lo(I)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30011
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const/16 v0, 0x8

    const/4 v1, 0x4

    if-ne p1, v0, :cond_0

    .line 115
    iget-object p1, p0, Ldef/ayf;->cml:Ldef/ayd;

    invoke-interface {p1, v1}, Ldef/ayd;->setAppListMode(I)V

    .line 116
    iget-object p1, p0, Ldef/ayf;->cmQ:Ldef/aye;

    invoke-interface {p1, v0}, Ldef/aye;->setSearchBarMode(I)V

    goto :goto_0

    :cond_0
    if-ne p1, v1, :cond_1

    .line 120
    iget-object p1, p0, Ldef/ayf;->cml:Ldef/ayd;

    const/16 v0, 0xc

    invoke-interface {p1, v0}, Ldef/ayd;->setAppListMode(I)V

    .line 123
    iget-object p1, p0, Ldef/ayf;->cmQ:Ldef/aye;

    invoke-interface {p1, v1}, Ldef/aye;->setSearchBarMode(I)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x10

    if-ne p1, v0, :cond_2

    .line 126
    iget-object p1, p0, Ldef/ayf;->cml:Ldef/ayd;

    invoke-interface {p1, v1}, Ldef/ayd;->setAppListMode(I)V

    .line 127
    iget-object p1, p0, Ldef/ayf;->cmQ:Ldef/aye;

    invoke-interface {p1, v0}, Ldef/aye;->setSearchBarMode(I)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 130
    iget-object p1, p0, Ldef/ayf;->cml:Ldef/ayd;

    invoke-interface {p1, v0}, Ldef/ayd;->setAppListMode(I)V

    .line 131
    iget-object p1, p0, Ldef/ayf;->cmQ:Ldef/aye;

    invoke-interface {p1, v0}, Ldef/aye;->setSearchBarMode(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 102
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method public setAppListSelectedCallback(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;)V
    .locals 0

    .line 91
    iput-object p1, p0, Ldef/ayf;->cmR:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

    return-void
.end method
