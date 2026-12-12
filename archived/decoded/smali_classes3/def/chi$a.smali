.class Ldef/chi$a;
.super Ldef/chi$b;
.source "JoinPointImpl.java"

# interfaces
.implements Ldef/cfr$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/chi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(ILjava/lang/String;Ldef/cfu;Lorg/aspectj/lang/reflect/ab;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/chi$b;-><init>(ILjava/lang/String;Ldef/cfu;Lorg/aspectj/lang/reflect/ab;)V

    return-void
.end method
