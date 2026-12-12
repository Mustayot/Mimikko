.class Ldef/ib$4;
.super Ljava/lang/Object;
.source "Stream.java"

# interfaces
.implements Ldef/is;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ib;->bT(I)Ldef/ib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/is<",
        "Ljava/util/List<",
        "TT;>;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aqW:Ldef/ib;


# direct methods
.method constructor <init>(Ldef/ib;)V
    .locals 0

    .line 1068
    iput-object p1, p0, Ldef/ib$4;->aqW:Ldef/ib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1068
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Ldef/ib$4;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public x(Ljava/util/List;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1071
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
