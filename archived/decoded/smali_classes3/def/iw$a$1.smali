.class final Ldef/iw$a$1;
.super Ljava/lang/Object;
.source "IndexedFunction.java"

# interfaces
.implements Ldef/iw;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/iw$a;->s(Ldef/is;)Ldef/iw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/iw<",
        "TT;TR;>;"
    }
.end annotation


# instance fields
.field final synthetic arA:Ldef/is;


# direct methods
.method constructor <init>(Ldef/is;)V
    .locals 0

    .line 40
    iput-object p1, p0, Ldef/iw$a$1;->arA:Ldef/is;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)TR;"
        }
    .end annotation

    .line 44
    iget-object p1, p0, Ldef/iw$a$1;->arA:Ldef/is;

    invoke-interface {p1, p2}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
