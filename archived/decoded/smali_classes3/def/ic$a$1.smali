.class final Ldef/ic$a$1;
.super Ljava/lang/Object;
.source "BiConsumer.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ic$a;->a(Ldef/ic;Ldef/ic;)Ldef/ic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "TT;TU;>;"
    }
.end annotation


# instance fields
.field final synthetic aqX:Ldef/ic;

.field final synthetic aqY:Ldef/ic;


# direct methods
.method constructor <init>(Ldef/ic;Ldef/ic;)V
    .locals 0

    .line 40
    iput-object p1, p0, Ldef/ic$a$1;->aqX:Ldef/ic;

    iput-object p2, p0, Ldef/ic$a$1;->aqY:Ldef/ic;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TU;)V"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Ldef/ic$a$1;->aqX:Ldef/ic;

    invoke-interface {v0, p1, p2}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    iget-object v0, p0, Ldef/ic$a$1;->aqY:Ldef/ic;

    invoke-interface {v0, p1, p2}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
