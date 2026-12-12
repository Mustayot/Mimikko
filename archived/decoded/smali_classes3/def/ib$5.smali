.class Ldef/ib$5;
.super Ljava/lang/Object;
.source "Stream.java"

# interfaces
.implements Ldef/ja;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ib;->toArray()[Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ja<",
        "[",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic aqW:Ldef/ib;


# direct methods
.method constructor <init>(Ldef/ib;)V
    .locals 0

    .line 1635
    iput-object p1, p0, Ldef/ib$5;->aqW:Ldef/ib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(I)Ljava/lang/Object;
    .locals 0

    .line 1635
    invoke-virtual {p0, p1}, Ldef/ib$5;->bV(I)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bV(I)[Ljava/lang/Object;
    .locals 0

    .line 1639
    new-array p1, p1, [Ljava/lang/Object;

    return-object p1
.end method
