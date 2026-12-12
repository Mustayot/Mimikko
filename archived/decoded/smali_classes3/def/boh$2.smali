.class Ldef/boh$2;
.super Ljava/lang/Object;
.source "CityListAdapter.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

.field final synthetic dCo:Ldef/boi;


# direct methods
.method constructor <init>(Ldef/boh;Ldef/boi;)V
    .locals 0

    .line 148
    iput-object p1, p0, Ldef/boh$2;->dCn:Ldef/boh;

    iput-object p2, p0, Ldef/boh$2;->dCo:Ldef/boi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 151
    iget-object p1, p0, Ldef/boh$2;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 152
    iget-object p1, p0, Ldef/boh$2;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    iget-object p2, p0, Ldef/boh$2;->dCo:Ldef/boi;

    invoke-virtual {p2, p3}, Ldef/boi;->qE(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/boh$b;->fc(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
