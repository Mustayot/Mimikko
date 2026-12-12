.class public Ldef/atl;
.super Ljava/lang/Object;
.source "LoginIntercetor.java"

# interfaces
.implements Ldef/fr;


# annotations
.annotation build Ldef/fd;
    eU = 0x9
    name = "\u767b\u9646\u62e6\u622a\u5668"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "LoginIntercetor"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Ldef/fb;Ldef/fg;)V
    .locals 5

    .line 24
    invoke-virtual {p1}, Ldef/fb;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 25
    invoke-virtual {p1}, Ldef/fb;->fa()I

    move-result v1

    const-string v2, "LoginIntercetor"

    .line 26
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "path = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " extra = "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne v1, v0, :cond_0

    .line 29
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 30
    invoke-interface {p2, p1}, Ldef/fg;->j(Ljava/lang/Throwable;)V

    .line 31
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/user/saveLoginInfo"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1}, Ldef/att;->XN()V

    return-void

    .line 34
    :cond_0
    invoke-interface {p2, p1}, Ldef/fg;->a(Ldef/fb;)V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    return-void
.end method
