.class public Ldef/axf;
.super Ldef/bis;
.source "DrawerSettingFragment.java"


# instance fields
.field private cda:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cdb:Ldef/bit;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 19
    invoke-direct {p0}, Ldef/bis;-><init>()V

    const-string v0, "3"

    const-string v1, "4"

    const-string v2, "5"

    .line 21
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ldef/axf;->cda:Ljava/util/List;

    return-void
.end method

.method private synthetic a(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 61
    iget-object v0, p0, Ldef/axf;->cda:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 64
    :cond_0
    iget-object p1, p0, Ldef/axf;->cdb:Ldef/bit;

    iget-object v0, p0, Ldef/axf;->cda:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ldef/bit;->setSummary(Ljava/lang/String;)V

    .line 65
    iget-object p1, p0, Ldef/axf;->cdb:Ldef/bit;

    invoke-virtual {p0, p1}, Ldef/axf;->c(Ldef/bit;)V

    .line 67
    :try_start_0
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agf()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    move-result-object p1

    iget-object v0, p0, Ldef/axf;->cda:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->kI(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 71
    :goto_0
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private fG(Ljava/lang/String;)V
    .locals 4

    .line 57
    iget-object v0, p0, Ldef/axf;->cda:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, p1, v0}, Ldef/axf;->x(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Ldef/axf;->cda:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v0, v1

    .line 58
    new-instance v1, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axf;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 59
    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_dialog_grid:I

    invoke-virtual {v1, v2}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v1

    iget-object v2, p0, Ldef/axf;->cda:Ljava/util/List;

    new-instance v3, Ldef/-$$Lambda$axf$nRdNxJ5ep93rBdFeEC8hMJAYlHM;

    invoke-direct {v3, p0, p1}, Ldef/-$$Lambda$axf$nRdNxJ5ep93rBdFeEC8hMJAYlHM;-><init>(Ldef/axf;Ljava/lang/String;)V

    .line 60
    invoke-virtual {v1, v2, v0, v3}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v1, 0x0

    .line 73
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 74
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 75
    invoke-virtual {p1}, Ldef/bfz;->show()V

    return-void
.end method

.method public static synthetic lambda$nRdNxJ5ep93rBdFeEC8hMJAYlHM(Ldef/axf;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/axf;->a(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method private x(Ljava/lang/String;I)I
    .locals 0

    .line 49
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return p2
.end method


# virtual methods
.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 40
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->drawer_list_change_row_per_page:I

    invoke-virtual {p0, v1}, Ldef/axf;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    iget-object p1, p2, Ldef/bit;->summary:Ljava/lang/String;

    invoke-direct {p0, p1}, Ldef/axf;->fG(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    .line 44
    :cond_0
    invoke-super {p0, p1, p2, p3}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    return p1
.end method

.method protected abU()V
    .locals 3

    .line 32
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->drawer_list_change_row_per_page:I

    .line 33
    invoke-virtual {p0, v0}, Ldef/axf;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agf()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agg()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 32
    invoke-static {v2, v0, v1}, Ldef/bit;->c(ILjava/lang/String;Ljava/lang/String;)Ldef/bit;

    move-result-object v0

    iput-object v0, p0, Ldef/axf;->cdb:Ldef/bit;

    .line 34
    iget-object v0, p0, Ldef/axf;->cdb:Ldef/bit;

    invoke-virtual {p0, v0}, Ldef/axf;->b(Ldef/bit;)V

    return-void
.end method

.method protected afc()V
    .locals 0

    return-void
.end method
