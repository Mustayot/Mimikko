.class final Ldef/hn$26;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ldef/jr;Ldef/hm;)Ldef/hm;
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
.field final synthetic apM:Ldef/jr;

.field final synthetic apN:Ldef/ic;


# direct methods
.method constructor <init>(Ldef/jr;Ldef/ic;)V
    .locals 0

    .line 563
    iput-object p1, p0, Ldef/hn$26;->apM:Ldef/jr;

    iput-object p2, p0, Ldef/hn$26;->apN:Ldef/ic;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;TT;)V"
        }
    .end annotation

    .line 566
    iget-object v0, p0, Ldef/hn$26;->apM:Ldef/jr;

    invoke-interface {v0, p2}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 567
    iget-object v0, p0, Ldef/hn$26;->apN:Ldef/ic;

    invoke-interface {v0, p1, p2}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
