.class Ldef/buf$a;
.super Ldef/buh;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/buf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:I

.field c:[F

.field dMv:[F

.field final synthetic dMw:Ldef/buf;


# direct methods
.method public constructor <init>(Ldef/buf;Ldef/buf;)V
    .locals 0

    iput-object p1, p0, Ldef/buf$a;->dMw:Ldef/buf;

    invoke-direct {p0, p2}, Ldef/buh;-><init>(Ldef/buc;)V

    const/4 p1, -0x2

    iput p1, p0, Ldef/buf$a;->a:I

    const/4 p1, 0x0

    iput-object p1, p0, Ldef/buf$a;->dMv:[F

    iput-object p1, p0, Ldef/buf$a;->c:[F

    return-void
.end method
