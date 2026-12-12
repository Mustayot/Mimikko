.class Ldef/eo$1;
.super Ldef/ei;
.source "VivoCompatImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/eo;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic mk:Ldef/eo;


# direct methods
.method constructor <init>(Ldef/eo;)V
    .locals 0

    .line 20
    iput-object p1, p0, Ldef/eo$1;->mk:Ldef/eo;

    invoke-direct {p0}, Ldef/ei;-><init>()V

    return-void
.end method


# virtual methods
.method public ez()Z
    .locals 1

    .line 23
    iget-object v0, p0, Ldef/eo$1;->mk:Ldef/eo;

    invoke-virtual {v0}, Ldef/eo;->ez()Z

    move-result v0

    return v0
.end method

.method public v(Landroid/content/Context;)Z
    .locals 1

    .line 28
    iget-object v0, p0, Ldef/eo$1;->mk:Ldef/eo;

    invoke-virtual {v0, p1}, Ldef/eo;->v(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method
