.class Ldef/bki$1;
.super Ljava/lang/Object;
.source "StationBoardWeatherTimePluginPresenter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bki;->iO(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dbj:Ldef/bki;


# direct methods
.method constructor <init>(Ldef/bki;)V
    .locals 0

    .line 362
    iput-object p1, p0, Ldef/bki$1;->dbj:Ldef/bki;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 365
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/servant/my"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Ldef/bki$1;->dbj:Ldef/bki;

    invoke-static {p2}, Ldef/bki;->a(Ldef/bki;)Lcom/mimikko/mimikkoui/weather_widget_feature/plugins/base/a$b;

    move-result-object p2

    check-cast p2, Ldef/bkf$a;

    invoke-interface {p2}, Ldef/bkf$a;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method
