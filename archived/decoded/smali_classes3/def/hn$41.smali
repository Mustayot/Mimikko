.class final Ldef/hn$41;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/js;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/js<",
        "Ljava/lang/StringBuilder;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 224
    invoke-virtual {p0}, Ldef/hn$41;->tV()Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method

.method public tV()Ljava/lang/StringBuilder;
    .locals 1

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    return-object v0
.end method
