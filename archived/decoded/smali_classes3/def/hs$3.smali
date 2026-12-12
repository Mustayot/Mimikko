.class Ldef/hs$3;
.super Ljava/lang/Object;
.source "IntStream.java"

# interfaces
.implements Ldef/iy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hs;->uv()Ldef/hy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aqv:Ldef/hs;


# direct methods
.method constructor <init>(Ldef/hs;)V
    .locals 0

    .line 876
    iput-object p1, p0, Ldef/hs$3;->aqv:Ldef/hs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public applyAsInt(II)I
    .locals 0

    if-le p1, p2, :cond_0

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    return p1
.end method
