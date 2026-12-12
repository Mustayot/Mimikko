.class public final synthetic Ldef/-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ldef/bbc;

.field private final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldef/bbc;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI;->f$0:Ldef/bbc;

    iput-object p2, p0, Ldef/-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI;->f$0:Ldef/bbc;

    iget-object v1, p0, Ldef/-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Ldef/bbc;->lambda$5Y1wsgpOpHA9tG5m3rgWihzNbxI(Ldef/bbc;Ljava/lang/String;)V

    return-void
.end method
