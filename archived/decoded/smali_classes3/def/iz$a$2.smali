.class final Ldef/iz$a$2;
.super Ljava/lang/Object;
.source "IntConsumer.java"

# interfaces
.implements Ldef/iz;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/iz$a;->a(Ldef/jz;Ldef/iz;)Ldef/iz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arC:Ldef/jz;

.field final synthetic arD:Ldef/iz;


# direct methods
.method constructor <init>(Ldef/jz;Ldef/iz;)V
    .locals 0

    .line 73
    iput-object p1, p0, Ldef/iz$a$2;->arC:Ldef/jz;

    iput-object p2, p0, Ldef/iz$a$2;->arD:Ldef/iz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(I)V
    .locals 1

    .line 78
    :try_start_0
    iget-object v0, p0, Ldef/iz$a$2;->arC:Ldef/jz;

    invoke-interface {v0, p1}, Ldef/jz;->accept(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 80
    :catch_0
    iget-object v0, p0, Ldef/iz$a$2;->arD:Ldef/iz;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Ldef/iz$a$2;->arD:Ldef/iz;

    invoke-interface {v0, p1}, Ldef/iz;->accept(I)V

    :cond_0
    :goto_0
    return-void
.end method
