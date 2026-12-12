.class final Ldef/il$a$2;
.super Ljava/lang/Object;
.source "DoubleConsumer.java"

# interfaces
.implements Ldef/il;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/il$a;->a(Ldef/ju;Ldef/il;)Ldef/il;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arm:Ldef/ju;

.field final synthetic arn:Ldef/il;


# direct methods
.method constructor <init>(Ldef/ju;Ldef/il;)V
    .locals 0

    .line 69
    iput-object p1, p0, Ldef/il$a$2;->arm:Ldef/ju;

    iput-object p2, p0, Ldef/il$a$2;->arn:Ldef/il;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(D)V
    .locals 1

    .line 74
    :try_start_0
    iget-object v0, p0, Ldef/il$a$2;->arm:Ldef/ju;

    invoke-interface {v0, p1, p2}, Ldef/ju;->accept(D)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 76
    :catch_0
    iget-object v0, p0, Ldef/il$a$2;->arn:Ldef/il;

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Ldef/il$a$2;->arn:Ldef/il;

    invoke-interface {v0, p1, p2}, Ldef/il;->accept(D)V

    :cond_0
    :goto_0
    return-void
.end method
