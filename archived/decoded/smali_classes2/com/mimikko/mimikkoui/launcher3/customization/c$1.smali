.class Lcom/mimikko/mimikkoui/launcher3/customization/c$1;
.super Ljava/lang/Object;
.source "MimikkoLauncherPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/c;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$1;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public av(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$1;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;Ljava/util/List;)V

    return-void
.end method

.method public aw(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 92
    invoke-static {}, Ldef/ayr;->alr()Ldef/ayr;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ayr;->aE(Ljava/util/List;)V

    .line 93
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$1;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Ldef/azk;->D(Landroid/app/Activity;)Z

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 98
    invoke-static {}, Ldef/ayr;->alr()Ldef/ayr;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Ldef/ayr;->h(Ljava/util/List;Ljava/lang/String;)V

    .line 99
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x2

    if-lt p1, p2, :cond_0

    .line 100
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/c$1;->clb:Lcom/mimikko/mimikkoui/launcher3/customization/c;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/c;->a(Lcom/mimikko/mimikkoui/launcher3/customization/c;)Lcom/mimikko/mimikkoui/launcher3/customization/a;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-static {p1}, Ldef/azk;->i(Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;)Z

    :cond_0
    return-void
.end method
