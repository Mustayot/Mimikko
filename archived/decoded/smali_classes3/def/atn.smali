.class public Ldef/atn;
.super Ljava/lang/Object;
.source "JsonServiceImpl.java"

# interfaces
.implements Ldef/fq;


# annotations
.annotation build Ldef/ff;
    path = "/service/json"
.end annotation


# instance fields
.field private gson:Lcom/google/gson/e;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Ldef/atn;->gson:Lcom/google/gson/e;

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Type;",
            ")TT;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Ldef/atn;->gson:Lcom/google/gson/e;

    invoke-virtual {v0, p1, p2}, Lcom/google/gson/e;->c(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Ldef/atn;->gson:Lcom/google/gson/e;

    invoke-virtual {v0, p1, p2}, Lcom/google/gson/e;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    .line 22
    new-instance p1, Lcom/google/gson/e;

    invoke-direct {p1}, Lcom/google/gson/e;-><init>()V

    iput-object p1, p0, Ldef/atn;->gson:Lcom/google/gson/e;

    return-void
.end method

.method public n(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Ldef/atn;->gson:Lcom/google/gson/e;

    invoke-virtual {v0, p1}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
