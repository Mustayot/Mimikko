.class final Ldef/jj$a$3;
.super Ljava/lang/Object;
.source "LongPredicate.java"

# interfaces
.implements Ldef/jj;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jj$a;->c(Ldef/jj;Ldef/jj;)Ldef/jj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arP:Ldef/jj;

.field final synthetic arQ:Ldef/jj;


# direct methods
.method constructor <init>(Ldef/jj;Ldef/jj;)V
    .locals 0

    .line 67
    iput-object p1, p0, Ldef/jj$a$3;->arP:Ldef/jj;

    iput-object p2, p0, Ldef/jj$a$3;->arQ:Ldef/jj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(J)Z
    .locals 2

    .line 70
    iget-object v0, p0, Ldef/jj$a$3;->arP:Ldef/jj;

    invoke-interface {v0, p1, p2}, Ldef/jj;->test(J)Z

    move-result v0

    iget-object v1, p0, Ldef/jj$a$3;->arQ:Ldef/jj;

    invoke-interface {v1, p1, p2}, Ldef/jj;->test(J)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method
