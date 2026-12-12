.class final Ldef/hn$22;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/js;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ljava/lang/Object;Ldef/is;Ldef/ie;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/js<",
        "Ldef/hn$b<",
        "TR;>;>;"
    }
.end annotation


# instance fields
.field final synthetic apK:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 521
    iput-object p1, p0, Ldef/hn$22;->apK:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 521
    invoke-virtual {p0}, Ldef/hn$22;->tQ()Ldef/hn$b;

    move-result-object v0

    return-object v0
.end method

.method public tQ()Ldef/hn$b;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/hn$b<",
            "TR;>;"
        }
    .end annotation

    .line 524
    new-instance v0, Ldef/hn$b;

    iget-object v1, p0, Ldef/hn$22;->apK:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ldef/hn$b;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
