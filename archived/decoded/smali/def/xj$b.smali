.class final Ldef/xj$b;
.super Ljava/lang/Object;
.source "HttpProxyCacheServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/xj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "b"
.end annotation


# instance fields
.field final synthetic aQm:Ldef/xj;

.field private final socket:Ljava/net/Socket;


# direct methods
.method public constructor <init>(Ldef/xj;Ljava/net/Socket;)V
    .locals 0

    .line 334
    iput-object p1, p0, Ldef/xj$b;->aQm:Ldef/xj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 335
    iput-object p2, p0, Ldef/xj$b;->socket:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 340
    iget-object v0, p0, Ldef/xj$b;->aQm:Ldef/xj;

    iget-object v1, p0, Ldef/xj$b;->socket:Ljava/net/Socket;

    invoke-static {v0, v1}, Ldef/xj;->a(Ldef/xj;Ljava/net/Socket;)V

    return-void
.end method
