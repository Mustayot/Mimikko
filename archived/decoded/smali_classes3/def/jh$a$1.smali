.class final Ldef/jh$a$1;
.super Ljava/lang/Object;
.source "LongConsumer.java"

# interfaces
.implements Ldef/jh;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jh$a;->a(Ldef/jh;Ldef/jh;)Ldef/jh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arK:Ldef/jh;

.field final synthetic arL:Ldef/jh;


# direct methods
.method constructor <init>(Ldef/jh;Ldef/jh;)V
    .locals 0

    .line 34
    iput-object p1, p0, Ldef/jh$a$1;->arK:Ldef/jh;

    iput-object p2, p0, Ldef/jh$a$1;->arL:Ldef/jh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(J)V
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/jh$a$1;->arK:Ldef/jh;

    invoke-interface {v0, p1, p2}, Ldef/jh;->accept(J)V

    .line 38
    iget-object v0, p0, Ldef/jh$a$1;->arL:Ldef/jh;

    invoke-interface {v0, p1, p2}, Ldef/jh;->accept(J)V

    return-void
.end method
