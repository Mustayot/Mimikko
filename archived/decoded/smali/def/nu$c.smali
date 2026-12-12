.class public final Ldef/nu$c;
.super Ljava/lang/Object;
.source "DataUrlLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Model:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "TModel;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field private final aDs:Ldef/nu$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nu$a<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    new-instance v0, Ldef/nu$c$1;

    invoke-direct {v0, p0}, Ldef/nu$c$1;-><init>(Ldef/nu$c;)V

    iput-object v0, p0, Ldef/nu$c;->aDs:Ldef/nu$a;

    return-void
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 1
    .param p1    # Ldef/oh;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oh;",
            ")",
            "Ldef/od<",
            "TModel;",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 163
    new-instance p1, Ldef/nu;

    iget-object v0, p0, Ldef/nu$c;->aDs:Ldef/nu$a;

    invoke-direct {p1, v0}, Ldef/nu;-><init>(Ldef/nu$a;)V

    return-object p1
.end method

.method public yM()V
    .locals 0

    return-void
.end method
