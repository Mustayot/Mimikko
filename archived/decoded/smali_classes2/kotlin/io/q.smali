.class final Lkotlin/io/q;
.super Ljava/lang/Object;
.source "ReadWrite.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ccq<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010(\n\u0000\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u000f\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0007H\u0096\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    aMD = {
        "Lkotlin/io/LinesSequence;",
        "Lkotlin/sequences/Sequence;",
        "",
        "reader",
        "Ljava/io/BufferedReader;",
        "(Ljava/io/BufferedReader;)V",
        "iterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dPf:Ljava/io/BufferedReader;


# direct methods
.method public constructor <init>(Ljava/io/BufferedReader;)V
    .locals 1
    .param p1    # Ljava/io/BufferedReader;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "reader"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlin/io/q;->dPf:Ljava/io/BufferedReader;

    return-void
.end method

.method public static final synthetic a(Lkotlin/io/q;)Ljava/io/BufferedReader;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 67
    iget-object p0, p0, Lkotlin/io/q;->dPf:Ljava/io/BufferedReader;

    return-object p0
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 69
    new-instance v0, Lkotlin/io/q$a;

    invoke-direct {v0, p0}, Lkotlin/io/q$a;-><init>(Lkotlin/io/q;)V

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method
