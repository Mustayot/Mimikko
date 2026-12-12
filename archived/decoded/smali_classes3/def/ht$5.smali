.class final Ldef/ht$5;
.super Ljava/lang/Object;
.source "LongStream.java"

# interfaces
.implements Ldef/kl;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ht;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/kl<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1098
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Long;)J
    .locals 2

    .line 1101
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public synthetic applyAsLong(Ljava/lang/Object;)J
    .locals 2

    .line 1098
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Ldef/ht$5;->a(Ljava/lang/Long;)J

    move-result-wide v0

    return-wide v0
.end method
