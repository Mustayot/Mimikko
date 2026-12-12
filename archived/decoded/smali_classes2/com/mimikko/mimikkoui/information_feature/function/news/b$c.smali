.class final Lcom/mimikko/mimikkoui/information_feature/function/news/b$c;
.super Ljava/lang/Object;
.source "BaseNewsFragment.kt"

# interfaces
.implements Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/b;->ahD()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    aMD = {
        "<anonymous>",
        "",
        "onRefreshed"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic ciO:Lcom/mimikko/mimikkoui/information_feature/function/news/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b$c;->ciO:Lcom/mimikko/mimikkoui/information_feature/function/news/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onRefreshed()V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b$c;->ciO:Lcom/mimikko/mimikkoui/information_feature/function/news/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;)Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->showLoading()V

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/b$c;->ciO:Lcom/mimikko/mimikkoui/information_feature/function/news/b;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/b;Z)V

    return-void
.end method
