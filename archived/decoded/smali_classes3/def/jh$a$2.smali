.class final Ldef/jh$a$2;
.super Ljava/lang/Object;
.source "LongConsumer.java"

# interfaces
.implements Ldef/jh;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jh$a;->a(Ldef/kd;Ldef/jh;)Ldef/jh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arM:Ldef/kd;

.field final synthetic arN:Ldef/jh;


# direct methods
.method constructor <init>(Ldef/kd;Ldef/jh;)V
    .locals 0

    .line 69
    iput-object p1, p0, Ldef/jh$a$2;->arM:Ldef/kd;

    iput-object p2, p0, Ldef/jh$a$2;->arN:Ldef/jh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(J)V
    .locals 1

    .line 74
    :try_start_0
    iget-object v0, p0, Ldef/jh$a$2;->arM:Ldef/kd;

    invoke-interface {v0, p1, p2}, Ldef/kd;->accept(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 76
    :catch_0
    iget-object v0, p0, Ldef/jh$a$2;->arN:Ldef/jh;

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Ldef/jh$a$2;->arN:Ldef/jh;

    invoke-interface {v0, p1, p2}, Ldef/jh;->accept(J)V

    :cond_0
    :goto_0
    return-void
.end method
