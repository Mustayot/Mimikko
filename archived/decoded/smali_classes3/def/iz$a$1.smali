.class final Ldef/iz$a$1;
.super Ljava/lang/Object;
.source "IntConsumer.java"

# interfaces
.implements Ldef/iz;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/iz$a;->a(Ldef/iz;Ldef/iz;)Ldef/iz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arB:Ldef/iz;

.field final synthetic arz:Ldef/iz;


# direct methods
.method constructor <init>(Ldef/iz;Ldef/iz;)V
    .locals 0

    .line 38
    iput-object p1, p0, Ldef/iz$a$1;->arz:Ldef/iz;

    iput-object p2, p0, Ldef/iz$a$1;->arB:Ldef/iz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(I)V
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/iz$a$1;->arz:Ldef/iz;

    invoke-interface {v0, p1}, Ldef/iz;->accept(I)V

    .line 42
    iget-object v0, p0, Ldef/iz$a$1;->arB:Ldef/iz;

    invoke-interface {v0, p1}, Ldef/iz;->accept(I)V

    return-void
.end method
