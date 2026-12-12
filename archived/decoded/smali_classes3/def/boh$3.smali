.class Ldef/boh$3;
.super Ljava/lang/Object;
.source "CityListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/boh;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dCn:Ldef/boh;

.field final synthetic dCp:Ljava/lang/String;


# direct methods
.method constructor <init>(Ldef/boh;Ljava/lang/String;)V
    .locals 0

    .line 178
    iput-object p1, p0, Ldef/boh$3;->dCn:Ldef/boh;

    iput-object p2, p0, Ldef/boh$3;->dCp:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 181
    iget-object p1, p0, Ldef/boh$3;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 182
    iget-object p1, p0, Ldef/boh$3;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    iget-object v0, p0, Ldef/boh$3;->dCp:Ljava/lang/String;

    invoke-interface {p1, v0}, Ldef/boh$b;->fc(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
