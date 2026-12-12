.class Ldef/ayq$1;
.super Ljava/lang/Object;
.source "AssistantShadowManager.java"

# interfaces
.implements Ldef/ays$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ayq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cqK:Ldef/ayq;


# direct methods
.method constructor <init>(Ldef/ayq;)V
    .locals 0

    .line 45
    iput-object p1, p0, Ldef/ayq$1;->cqK:Ldef/ayq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bb(F)V
    .locals 1

    .line 53
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->alT()Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/b;->bc(F)V

    return-void
.end method

.method public h(Lcom/android/launcher3/CellLayout;)Z
    .locals 1

    .line 48
    iget-object v0, p0, Ldef/ayq$1;->cqK:Ldef/ayq;

    invoke-static {v0, p1}, Ldef/ayq;->a(Ldef/ayq;Lcom/android/launcher3/CellLayout;)Z

    move-result p1

    return p1
.end method
