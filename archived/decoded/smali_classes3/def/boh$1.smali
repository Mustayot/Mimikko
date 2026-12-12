.class Ldef/boh$1;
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


# direct methods
.method constructor <init>(Ldef/boh;)V
    .locals 0

    .line 126
    iput-object p1, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 129
    iget-object p1, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->a(Ldef/boh;)I

    move-result p1

    const/16 v0, 0x29a

    if-ne p1, v0, :cond_0

    .line 131
    iget-object p1, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 132
    iget-object p1, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    invoke-interface {p1}, Ldef/boh$b;->ZT()V

    goto :goto_0

    .line 134
    :cond_0
    iget-object p1, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->a(Ldef/boh;)I

    move-result p1

    const/16 v0, 0x378

    if-ne p1, v0, :cond_1

    .line 136
    iget-object p1, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 137
    iget-object p1, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-static {p1}, Ldef/boh;->b(Ldef/boh;)Ldef/boh$b;

    move-result-object p1

    iget-object v0, p0, Ldef/boh$1;->dCn:Ldef/boh;

    invoke-static {v0}, Ldef/boh;->c(Ldef/boh;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/boh$b;->fc(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
