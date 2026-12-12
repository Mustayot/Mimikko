.class final Ldef/hp$5;
.super Ljava/lang/Object;
.source "DoubleStream.java"

# interfaces
.implements Ldef/kj;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/kj<",
        "Ljava/lang/Double;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1082
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Double;)D
    .locals 2

    .line 1085
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public synthetic applyAsDouble(Ljava/lang/Object;)D
    .locals 2

    .line 1082
    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p0, p1}, Ldef/hp$5;->a(Ljava/lang/Double;)D

    move-result-wide v0

    return-wide v0
.end method
