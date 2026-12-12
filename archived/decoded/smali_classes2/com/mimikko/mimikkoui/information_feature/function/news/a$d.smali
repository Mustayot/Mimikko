.class final Lcom/mimikko/mimikkoui/information_feature/function/news/a$d;
.super Ljava/lang/Object;
.source "AllNewsTypesFragment.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/a;->setUserVisibleHint(Z)V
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
.field final synthetic ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/a;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$d;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$d;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/a;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/a$d;->ciI:Lcom/mimikko/mimikkoui/information_feature/function/news/a;

    check-cast v1, Landroid/support/v4/app/Fragment;

    invoke-static {v0, v1}, Ldef/aya;->b(Landroid/app/Activity;Landroid/support/v4/app/Fragment;)V

    return-void

    :cond_0
    new-instance v0, Lkotlin/an;

    const-string v1, "null cannot be cast to non-null type android.app.Activity"

    invoke-direct {v0, v1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw v0
.end method
