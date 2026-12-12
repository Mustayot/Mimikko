.class final Ldef/arv$a;
.super Ljava/lang/Object;
.source "LocNetManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/arv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field private synthetic bEY:Ldef/arv;

.field private bFb:Ldef/arw;


# direct methods
.method constructor <init>(Ldef/arv;Ldef/arw;)V
    .locals 0

    iput-object p1, p0, Ldef/arv$a;->bEY:Ldef/arv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Ldef/arv$a;->bFb:Ldef/arw;

    iput-object p2, p0, Ldef/arv$a;->bFb:Ldef/arw;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ldef/arv$a;->bEY:Ldef/arv;

    iget v1, v0, Ldef/arv;->a:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Ldef/arv;->a:I

    iget-object v0, p0, Ldef/arv$a;->bEY:Ldef/arv;

    iget-object v1, p0, Ldef/arv$a;->bFb:Ldef/arw;

    invoke-virtual {v0, v1}, Ldef/arv;->a(Ldef/arw;)V

    iget-object v0, p0, Ldef/arv$a;->bEY:Ldef/arv;

    iget v1, v0, Ldef/arv;->a:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Ldef/arv;->a:I

    return-void
.end method
