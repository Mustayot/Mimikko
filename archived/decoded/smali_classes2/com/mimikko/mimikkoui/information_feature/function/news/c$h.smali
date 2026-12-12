.class final Lcom/mimikko/mimikkoui/information_feature/function/news/c$h;
.super Ljava/lang/Object;
.source "SelectedNewsFragment.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ahG()V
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
        "run"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$h;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    const-string v0, "SelectedNewsFargment"

    const-string v1, "postDelayed..."

    .line 112
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$h;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 114
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$h;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_0
    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$h;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    check-cast v1, Landroid/support/v4/app/Fragment;

    invoke-static {v0, v1}, Ldef/aya;->a(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    :cond_1
    return-void
.end method
