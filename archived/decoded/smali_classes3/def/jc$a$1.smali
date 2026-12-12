.class final Ldef/jc$a$1;
.super Ljava/lang/Object;
.source "IntSupplier.java"

# interfaces
.implements Ldef/jc;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jc$a;->a(Ldef/kc;I)Ldef/jc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arI:Ldef/kc;

.field final synthetic arJ:I


# direct methods
.method constructor <init>(Ldef/kc;I)V
    .locals 0

    .line 49
    iput-object p1, p0, Ldef/jc$a$1;->arI:Ldef/kc;

    iput p2, p0, Ldef/jc$a$1;->arJ:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsInt()I
    .locals 1

    .line 54
    :try_start_0
    iget-object v0, p0, Ldef/jc$a$1;->arI:Ldef/kc;

    invoke-interface {v0}, Ldef/kc;->getAsInt()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 56
    :catch_0
    iget v0, p0, Ldef/jc$a$1;->arJ:I

    return v0
.end method
