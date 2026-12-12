.class public final synthetic Ldef/-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# instance fields
.field private final synthetic f$0:Ldef/bjb;

.field private final synthetic f$1:Ldef/bjh;


# direct methods
.method public synthetic constructor <init>(Ldef/bjb;Ldef/bjh;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI;->f$0:Ldef/bjb;

    iput-object p2, p0, Ldef/-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI;->f$1:Ldef/bjh;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI;->f$0:Ldef/bjb;

    iget-object v1, p0, Ldef/-$$Lambda$bjb$hNbac2swIqmGyOBIiBwmlGgJMVI;->f$1:Ldef/bjh;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-static {v0, v1, p1}, Ldef/bjb;->lambda$hNbac2swIqmGyOBIiBwmlGgJMVI(Ldef/bjb;Ldef/bjh;Landroid/graphics/Bitmap;)V

    return-void
.end method
