.class Ldef/ato$1;
.super Ljava/lang/Object;
.source "ARouterAction.java"

# interfaces
.implements Ldef/fi;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ato;->a(Ldef/ats;)Ldef/fi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bKi:Ldef/ats;

.field final synthetic bKj:Ldef/ato;


# direct methods
.method constructor <init>(Ldef/ato;Ldef/ats;)V
    .locals 0

    .line 61
    iput-object p1, p0, Ldef/ato$1;->bKj:Ldef/ato;

    iput-object p2, p0, Ldef/ato$1;->bKi:Ldef/ats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Ldef/fb;)V
    .locals 2

    .line 64
    iget-object v0, p0, Ldef/ato$1;->bKi:Ldef/ats;

    iget-object v1, p0, Ldef/ato$1;->bKj:Ldef/ato;

    invoke-static {v1, p1}, Ldef/ato;->a(Ldef/ato;Ldef/fb;)Ldef/att;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/ats;->a(Ldef/att;)V

    return-void
.end method

.method public d(Ldef/fb;)V
    .locals 2

    .line 69
    iget-object v0, p0, Ldef/ato$1;->bKi:Ldef/ats;

    iget-object v1, p0, Ldef/ato$1;->bKj:Ldef/ato;

    invoke-static {v1, p1}, Ldef/ato;->a(Ldef/ato;Ldef/fb;)Ldef/att;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/ats;->b(Ldef/att;)V

    return-void
.end method

.method public e(Ldef/fb;)V
    .locals 2

    .line 74
    iget-object v0, p0, Ldef/ato$1;->bKi:Ldef/ats;

    iget-object v1, p0, Ldef/ato$1;->bKj:Ldef/ato;

    invoke-static {v1, p1}, Ldef/ato;->a(Ldef/ato;Ldef/fb;)Ldef/att;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/ats;->c(Ldef/att;)V

    return-void
.end method

.method public f(Ldef/fb;)V
    .locals 2

    .line 79
    iget-object v0, p0, Ldef/ato$1;->bKi:Ldef/ats;

    iget-object v1, p0, Ldef/ato$1;->bKj:Ldef/ato;

    invoke-static {v1, p1}, Ldef/ato;->a(Ldef/ato;Ldef/fb;)Ldef/att;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/ats;->d(Ldef/att;)V

    return-void
.end method
