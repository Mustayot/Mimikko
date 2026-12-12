.class Ldef/ayf$1;
.super Ljava/lang/Object;
.source "MimikkoAllAppContainerPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoSearchBar$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ayf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cmT:Ldef/ayf;


# direct methods
.method constructor <init>(Ldef/ayf;)V
    .locals 0

    .line 35
    iput-object p1, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic ax(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    invoke-static {v0}, Ldef/ayf;->c(Ldef/ayf;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;->aw(Ljava/util/List;)V

    return-void
.end method

.method private synthetic ay(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    invoke-static {v0}, Ldef/ayf;->c(Ldef/ayf;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;->av(Ljava/util/List;)V

    return-void
.end method

.method private synthetic c(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    invoke-static {v0}, Ldef/ayf;->c(Ldef/ayf;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;->b(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$PiERq-jnd7UPQCGpE3wTxXXHXkY(Ldef/ayf$1;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/ayf$1;->ay(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$feptwrfpqfRznQ4-WzF9A030UkI(Ldef/ayf$1;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/ayf$1;->c(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$yv3omdE8AtIl1xR5okxGSEBzBdA(Ldef/ayf$1;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/ayf$1;->ax(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public ajA()V
    .locals 2

    .line 55
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/apphider/password"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    .line 56
    invoke-static {v1}, Ldef/ayf;->b(Ldef/ayf;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object v1

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public ajx()V
    .locals 2

    .line 38
    iget-object v0, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    new-instance v1, Ldef/-$$Lambda$ayf$1$PiERq-jnd7UPQCGpE3wTxXXHXkY;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$ayf$1$PiERq-jnd7UPQCGpE3wTxXXHXkY;-><init>(Ldef/ayf$1;)V

    invoke-static {v0, v1}, Ldef/ayf;->a(Ldef/ayf;Lio/reactivex/functions/Consumer;)V

    return-void
.end method

.method public ajy()V
    .locals 2

    .line 43
    iget-object v0, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    new-instance v1, Ldef/-$$Lambda$ayf$1$yv3omdE8AtIl1xR5okxGSEBzBdA;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$ayf$1$yv3omdE8AtIl1xR5okxGSEBzBdA;-><init>(Ldef/ayf$1;)V

    invoke-static {v0, v1}, Ldef/ayf;->a(Ldef/ayf;Lio/reactivex/functions/Consumer;)V

    return-void
.end method

.method public ajz()V
    .locals 3

    .line 48
    iget-object v0, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    invoke-static {v0}, Ldef/ayf;->a(Ldef/ayf;)Ldef/ayd;

    move-result-object v0

    invoke-interface {v0}, Ldef/ayd;->getNewFolderTitle()Ljava/lang/String;

    move-result-object v0

    .line 49
    iget-object v1, p0, Ldef/ayf$1;->cmT:Ldef/ayf;

    new-instance v2, Ldef/-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI;

    invoke-direct {v2, p0, v0}, Ldef/-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI;-><init>(Ldef/ayf$1;Ljava/lang/String;)V

    invoke-static {v1, v2}, Ldef/ayf;->a(Ldef/ayf;Lio/reactivex/functions/Consumer;)V

    return-void
.end method
