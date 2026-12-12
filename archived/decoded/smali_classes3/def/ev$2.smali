.class final Ldef/ev$2;
.super Ljava/lang/Object;
.source "InterceptorServiceImpl.java"

# interfaces
.implements Ldef/fg;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ev;->a(ILdef/gc;Ldef/fb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic mp:Ldef/fb;

.field final synthetic ms:Ldef/gc;

.field final synthetic mt:I


# direct methods
.method constructor <init>(Ldef/gc;ILdef/fb;)V
    .locals 0

    .line 77
    iput-object p1, p0, Ldef/ev$2;->ms:Ldef/gc;

    iput p2, p0, Ldef/ev$2;->mt:I

    iput-object p3, p0, Ldef/ev$2;->mp:Ldef/fb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/fb;)V
    .locals 2

    .line 81
    iget-object v0, p0, Ldef/ev$2;->ms:Ldef/gc;

    invoke-virtual {v0}, Ldef/gc;->countDown()V

    .line 82
    iget v0, p0, Ldef/ev$2;->mt:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ldef/ev$2;->ms:Ldef/gc;

    invoke-static {v0, v1, p1}, Ldef/ev;->b(ILdef/gc;Ldef/fb;)V

    return-void
.end method

.method public j(Ljava/lang/Throwable;)V
    .locals 2

    .line 89
    iget-object v0, p0, Ldef/ev$2;->mp:Ldef/fb;

    if-nez p1, :cond_0

    new-instance p1, Ldef/ey;

    const-string v1, "No message."

    invoke-direct {p1, v1}, Ldef/ey;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Ldef/fb;->m(Ljava/lang/Object;)Ldef/fb;

    .line 90
    iget-object p1, p0, Ldef/ev$2;->ms:Ldef/gc;

    invoke-virtual {p1}, Ldef/gc;->cancel()V

    return-void
.end method
