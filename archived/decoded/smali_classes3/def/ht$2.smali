.class Ldef/ht$2;
.super Ljava/lang/Object;
.source "LongStream.java"

# interfaces
.implements Ldef/jg;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ht;->uE()Ldef/hz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aqz:Ldef/ht;


# direct methods
.method constructor <init>(Ldef/ht;)V
    .locals 0

    .line 820
    iput-object p1, p0, Ldef/ht$2;->aqz:Ldef/ht;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public applyAsLong(JJ)J
    .locals 0

    .line 823
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    return-wide p1
.end method
