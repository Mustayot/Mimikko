.class final Ldef/id$a$2;
.super Ljava/lang/Object;
.source "BiFunction.java"

# interfaces
.implements Ldef/id;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/id$a;->c(Ldef/id;)Ldef/id;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/id<",
        "TU;TT;TR;>;"
    }
.end annotation


# instance fields
.field final synthetic arb:Ldef/id;


# direct methods
.method constructor <init>(Ldef/id;)V
    .locals 0

    .line 72
    iput-object p1, p0, Ldef/id$a$2;->arb:Ldef/id;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TU;TT;)TR;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Ldef/id$a$2;->arb:Ldef/id;

    invoke-interface {v0, p2, p1}, Ldef/id;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
