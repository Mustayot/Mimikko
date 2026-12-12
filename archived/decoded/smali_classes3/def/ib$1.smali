.class Ldef/ib$1;
.super Ljava/lang/Object;
.source "Stream.java"

# interfaces
.implements Ldef/jr;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ib;->p(Ljava/lang/Class;)Ldef/ib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/jr<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aqV:Ljava/lang/Class;

.field final synthetic aqW:Ldef/ib;


# direct methods
.method constructor <init>(Ldef/ib;Ljava/lang/Class;)V
    .locals 0

    .line 641
    iput-object p1, p0, Ldef/ib$1;->aqW:Ldef/ib;

    iput-object p2, p0, Ldef/ib$1;->aqV:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 644
    iget-object v0, p0, Ldef/ib$1;->aqV:Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
