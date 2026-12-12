.class public interface abstract Ldef/nx;
.super Ljava/lang/Object;
.source "Headers.java"


# static fields
.field public static final aDC:Ldef/nx;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final aDD:Ldef/nx;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ldef/nx$1;

    invoke-direct {v0}, Ldef/nx$1;-><init>()V

    sput-object v0, Ldef/nx;->aDC:Ldef/nx;

    .line 30
    new-instance v0, Ldef/nz$a;

    invoke-direct {v0}, Ldef/nz$a;-><init>()V

    invoke-virtual {v0}, Ldef/nz$a;->yV()Ldef/nz;

    move-result-object v0

    sput-object v0, Ldef/nx;->aDD:Ldef/nx;

    return-void
.end method


# virtual methods
.method public abstract getHeaders()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method
