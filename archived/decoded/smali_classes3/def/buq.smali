.class public Ldef/buq;
.super Ljava/lang/Object;


# instance fields
.field protected c:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aLF()V
    .locals 0

    invoke-static {}, Ldef/bur;->a()V

    invoke-static {}, Ldef/buo;->a()V

    invoke-static {}, Ldef/bup;->a()V

    invoke-static {}, Ldef/bus;->a()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Ldef/buq;->c:Ljava/lang/String;

    return-object v0
.end method
