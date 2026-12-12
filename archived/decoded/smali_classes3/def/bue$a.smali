.class public Ldef/bue$a;
.super Ldef/buh;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field a:I

.field dMs:Ldef/bud;

.field dMt:Ldef/bud;

.field final synthetic dMu:Ldef/bue;


# direct methods
.method constructor <init>(Ldef/bue;Ldef/bue;)V
    .locals 0

    iput-object p1, p0, Ldef/bue$a;->dMu:Ldef/bue;

    invoke-direct {p0, p2}, Ldef/buh;-><init>(Ldef/buc;)V

    const/4 p1, -0x2

    iput p1, p0, Ldef/bue$a;->a:I

    const/4 p1, 0x0

    iput-object p1, p0, Ldef/bue$a;->dMs:Ldef/bud;

    iput-object p1, p0, Ldef/bue$a;->dMt:Ldef/bud;

    return-void
.end method
