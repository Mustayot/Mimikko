.class public Ldef/nv$a;
.super Ljava/lang/Object;
.source "FileLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "Ljava/io/File;",
        "TData;>;"
    }
.end annotation


# instance fields
.field private final aDv:Ldef/nv$d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nv$d<",
            "TData;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/nv$d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/nv$d<",
            "TData;>;)V"
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Ldef/nv$a;->aDv:Ldef/nv$d;

    return-void
.end method


# virtual methods
.method public final a(Ldef/oh;)Ldef/od;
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
            "Ljava/io/File;",
            "TData;>;"
        }
    .end annotation

    .line 122
    new-instance p1, Ldef/nv;

    iget-object v0, p0, Ldef/nv$a;->aDv:Ldef/nv$d;

    invoke-direct {p1, v0}, Ldef/nv;-><init>(Ldef/nv$d;)V

    return-object p1
.end method

.method public final yM()V
    .locals 0

    return-void
.end method
