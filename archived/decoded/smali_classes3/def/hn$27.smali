.class final Ldef/hn$27;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ldef/is;Ldef/hm;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "TA;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic apG:Ldef/is;

.field final synthetic apN:Ldef/ic;


# direct methods
.method constructor <init>(Ldef/ic;Ldef/is;)V
    .locals 0

    .line 595
    iput-object p1, p0, Ldef/hn$27;->apN:Ldef/ic;

    iput-object p2, p0, Ldef/hn$27;->apG:Ldef/is;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;TT;)V"
        }
    .end annotation

    .line 598
    iget-object v0, p0, Ldef/hn$27;->apN:Ldef/ic;

    iget-object v1, p0, Ldef/hn$27;->apG:Ldef/is;

    invoke-interface {v1, p2}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
