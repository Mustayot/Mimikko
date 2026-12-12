.class final Ldef/hn$31;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/js;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->b(Ldef/jr;Ldef/hm;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/js<",
        "Ldef/hn$c<",
        "TA;>;>;"
    }
.end annotation


# instance fields
.field final synthetic apS:Ldef/hm;


# direct methods
.method constructor <init>(Ldef/hm;)V
    .locals 0

    .line 798
    iput-object p1, p0, Ldef/hn$31;->apS:Ldef/hm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 798
    invoke-virtual {p0}, Ldef/hn$31;->tR()Ldef/hn$c;

    move-result-object v0

    return-object v0
.end method

.method public tR()Ldef/hn$c;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/hn$c<",
            "TA;>;"
        }
    .end annotation

    .line 801
    new-instance v0, Ldef/hn$c;

    iget-object v1, p0, Ldef/hn$31;->apS:Ldef/hm;

    .line 802
    invoke-interface {v1}, Ldef/hm;->tE()Ldef/js;

    move-result-object v1

    invoke-interface {v1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Ldef/hn$31;->apS:Ldef/hm;

    .line 803
    invoke-interface {v2}, Ldef/hm;->tE()Ldef/js;

    move-result-object v2

    invoke-interface {v2}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldef/hn$c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method
