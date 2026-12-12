.class final Ldef/if$a$1;
.super Ljava/lang/Object;
.source "BooleanConsumer.java"

# interfaces
.implements Ldef/if;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/if$a;->a(Ldef/if;Ldef/if;)Ldef/if;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arc:Ldef/if;

.field final synthetic ard:Ldef/if;


# direct methods
.method constructor <init>(Ldef/if;Ldef/if;)V
    .locals 0

    .line 34
    iput-object p1, p0, Ldef/if$a$1;->arc:Ldef/if;

    iput-object p2, p0, Ldef/if$a$1;->ard:Ldef/if;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aZ(Z)V
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/if$a$1;->arc:Ldef/if;

    invoke-interface {v0, p1}, Ldef/if;->aZ(Z)V

    .line 38
    iget-object v0, p0, Ldef/if$a$1;->ard:Ldef/if;

    invoke-interface {v0, p1}, Ldef/if;->aZ(Z)V

    return-void
.end method
