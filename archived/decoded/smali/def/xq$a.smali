.class Ldef/xq$a;
.super Ljava/lang/Object;
.source "ProxyCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/xq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic aQM:Ldef/xq;


# direct methods
.method private constructor <init>(Ldef/xq;)V
    .locals 0

    .line 183
    iput-object p1, p0, Ldef/xq$a;->aQM:Ldef/xq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/xq;Ldef/xq$1;)V
    .locals 0

    .line 183
    invoke-direct {p0, p1}, Ldef/xq$a;-><init>(Ldef/xq;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 187
    iget-object v0, p0, Ldef/xq$a;->aQM:Ldef/xq;

    invoke-static {v0}, Ldef/xq;->a(Ldef/xq;)V

    return-void
.end method
