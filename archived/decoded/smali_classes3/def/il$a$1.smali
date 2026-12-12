.class final Ldef/il$a$1;
.super Ljava/lang/Object;
.source "DoubleConsumer.java"

# interfaces
.implements Ldef/il;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/il$a;->a(Ldef/il;Ldef/il;)Ldef/il;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ark:Ldef/il;

.field final synthetic arl:Ldef/il;


# direct methods
.method constructor <init>(Ldef/il;Ldef/il;)V
    .locals 0

    .line 34
    iput-object p1, p0, Ldef/il$a$1;->ark:Ldef/il;

    iput-object p2, p0, Ldef/il$a$1;->arl:Ldef/il;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(D)V
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/il$a$1;->ark:Ldef/il;

    invoke-interface {v0, p1, p2}, Ldef/il;->accept(D)V

    .line 38
    iget-object v0, p0, Ldef/il$a$1;->arl:Ldef/il;

    invoke-interface {v0, p1, p2}, Ldef/il;->accept(D)V

    return-void
.end method
