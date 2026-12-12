.class public final Ldef/ly$a;
.super Ljava/lang/Object;
.source "InputStreamRewinder.java"

# interfaces
.implements Ldef/ls$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ly;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ls$a<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field private final ayb:Ldef/mi;


# direct methods
.method public constructor <init>(Ldef/mi;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Ldef/ly$a;->ayb:Ldef/mi;

    return-void
.end method


# virtual methods
.method public synthetic H(Ljava/lang/Object;)Ldef/ls;
    .locals 0
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 42
    check-cast p1, Ljava/io/InputStream;

    invoke-virtual {p0, p1}, Ldef/ly$a;->i(Ljava/io/InputStream;)Ldef/ls;

    move-result-object p1

    return-object p1
.end method

.method public i(Ljava/io/InputStream;)Ldef/ls;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ldef/ls<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 52
    new-instance v0, Ldef/ly;

    iget-object v1, p0, Ldef/ly$a;->ayb:Ldef/mi;

    invoke-direct {v0, p1, v1}, Ldef/ly;-><init>(Ljava/io/InputStream;Ldef/mi;)V

    return-object v0
.end method

.method public wW()Ljava/lang/Class;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 58
    const-class v0, Ljava/io/InputStream;

    return-object v0
.end method
