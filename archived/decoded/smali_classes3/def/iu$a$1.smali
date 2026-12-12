.class final Ldef/iu$a$1;
.super Ljava/lang/Object;
.source "IndexedBiFunction.java"

# interfaces
.implements Ldef/iu;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/iu$a;->d(Ldef/id;)Ldef/iu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/iu<",
        "TT;TU;TR;>;"
    }
.end annotation


# instance fields
.field final synthetic arb:Ldef/id;


# direct methods
.method constructor <init>(Ldef/id;)V
    .locals 0

    .line 43
    iput-object p1, p0, Ldef/iu$a$1;->arb:Ldef/id;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;TU;)TR;"
        }
    .end annotation

    .line 47
    iget-object p1, p0, Ldef/iu$a$1;->arb:Ldef/id;

    invoke-interface {p1, p2, p3}, Ldef/id;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
