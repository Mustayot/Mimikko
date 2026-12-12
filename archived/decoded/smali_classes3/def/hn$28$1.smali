.class Ldef/hn$28$1;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ij;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn$28;->accept(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ij<",
        "TU;>;"
    }
.end annotation


# instance fields
.field final synthetic apO:Ljava/lang/Object;

.field final synthetic apP:Ldef/hn$28;


# direct methods
.method constructor <init>(Ldef/hn$28;Ljava/lang/Object;)V
    .locals 0

    .line 632
    iput-object p1, p0, Ldef/hn$28$1;->apP:Ldef/hn$28;

    iput-object p2, p0, Ldef/hn$28$1;->apO:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TU;)V"
        }
    .end annotation

    .line 635
    iget-object v0, p0, Ldef/hn$28$1;->apP:Ldef/hn$28;

    iget-object v0, v0, Ldef/hn$28;->apN:Ldef/ic;

    iget-object v1, p0, Ldef/hn$28$1;->apO:Ljava/lang/Object;

    invoke-interface {v0, v1, p1}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
