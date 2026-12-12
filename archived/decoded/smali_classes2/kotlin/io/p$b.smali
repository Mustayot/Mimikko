.class final Lkotlin/io/p$b;
.super Ldef/bzt;
.source "Utils.kt"

# interfaces
.implements Ldef/bya;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/io/p;->a(Ljava/io/File;Ljava/io/File;ZLdef/bya;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bya<",
        "Ljava/io/File;",
        "Ljava/io/IOException;",
        "Lkotlin/aq;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    aMD = {
        "<anonymous>",
        "",
        "f",
        "Ljava/io/File;",
        "e",
        "Ljava/io/IOException;",
        "invoke"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $onError:Ldef/bya;


# direct methods
.method constructor <init>(Ldef/bya;)V
    .locals 0

    iput-object p1, p0, Lkotlin/io/p$b;->$onError:Ldef/bya;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/IOException;

    invoke-virtual {p0, p1, p2}, Lkotlin/io/p$b;->invoke(Ljava/io/File;Ljava/io/IOException;)V

    sget-object p1, Lkotlin/aq;->dNh:Lkotlin/aq;

    return-object p1
.end method

.method public final invoke(Ljava/io/File;Ljava/io/IOException;)V
    .locals 1
    .param p1    # Ljava/io/File;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ljava/io/IOException;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "f"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "e"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lkotlin/io/p$b;->$onError:Ldef/bya;

    invoke-interface {v0, p1, p2}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lkotlin/io/OnErrorAction;

    sget-object v0, Lkotlin/io/OnErrorAction;->TERMINATE:Lkotlin/io/OnErrorAction;

    if-eq p2, v0, :cond_0

    return-void

    :cond_0
    new-instance p2, Lkotlin/io/t;

    invoke-direct {p2, p1}, Lkotlin/io/t;-><init>(Ljava/io/File;)V

    check-cast p2, Ljava/lang/Throwable;

    throw p2
.end method
