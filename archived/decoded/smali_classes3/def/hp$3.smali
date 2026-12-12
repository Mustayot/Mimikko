.class Ldef/hp$3;
.super Ljava/lang/Object;
.source "DoubleStream.java"

# interfaces
.implements Ldef/ik;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hp;->uh()Ldef/hx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aqq:Ldef/hp;


# direct methods
.method constructor <init>(Ldef/hp;)V
    .locals 0

    .line 803
    iput-object p1, p0, Ldef/hp$3;->aqq:Ldef/hp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public applyAsDouble(DD)D
    .locals 0

    .line 806
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->max(DD)D

    move-result-wide p1

    return-wide p1
.end method
