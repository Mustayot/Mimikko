.class public Ldef/nv$b;
.super Ldef/nv$a;
.source "FileLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/nv$a<",
        "Landroid/os/ParcelFileDescriptor;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 161
    new-instance v0, Ldef/nv$b$1;

    invoke-direct {v0}, Ldef/nv$b$1;-><init>()V

    invoke-direct {p0, v0}, Ldef/nv$a;-><init>(Ldef/nv$d;)V

    return-void
.end method
