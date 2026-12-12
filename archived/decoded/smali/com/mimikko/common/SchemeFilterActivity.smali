.class public Lcom/mimikko/common/SchemeFilterActivity;
.super Landroid/app/Activity;
.source "SchemeFilterActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SchameFilterActivity"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public Xr()V
    .locals 0

    .line 55
    invoke-static {p0}, Lcom/mimikko/common/utils/b;->cq(Landroid/content/Context;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 18
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    invoke-virtual {p0}, Lcom/mimikko/common/SchemeFilterActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 23
    :try_start_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/atr;->s(Landroid/net/Uri;)Ldef/att;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/SchemeFilterActivity$1;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/common/SchemeFilterActivity$1;-><init>(Lcom/mimikko/common/SchemeFilterActivity;Landroid/net/Uri;)V

    invoke-virtual {v0, p0, v1}, Ldef/att;->a(Landroid/content/Context;Ldef/ats;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 46
    :catch_0
    invoke-virtual {p0}, Lcom/mimikko/common/SchemeFilterActivity;->Xr()V

    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/common/SchemeFilterActivity;->Xr()V

    .line 51
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/common/SchemeFilterActivity;->finish()V

    return-void
.end method
