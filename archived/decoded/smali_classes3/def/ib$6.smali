.class Ldef/ib$6;
.super Ljava/lang/Object;
.source "Stream.java"

# interfaces
.implements Ldef/ie;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ib;->vg()Ldef/hv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ie<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aqW:Ldef/ib;


# direct methods
.method constructor <init>(Ldef/ib;)V
    .locals 0

    .line 1926
    iput-object p1, p0, Ldef/ib$6;->aqW:Ldef/ib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)TT;"
        }
    .end annotation

    return-object p2
.end method
