.class final Ldef/hn$4;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/kj;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->b(Ldef/is;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/kj<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic apG:Ldef/is;


# direct methods
.method constructor <init>(Ldef/is;)V
    .locals 0

    .line 268
    iput-object p1, p0, Ldef/hn$4;->apG:Ldef/is;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public applyAsDouble(Ljava/lang/Object;)D
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)D"
        }
    .end annotation

    .line 272
    iget-object v0, p0, Ldef/hn$4;->apG:Ldef/is;

    invoke-interface {v0, p1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method
