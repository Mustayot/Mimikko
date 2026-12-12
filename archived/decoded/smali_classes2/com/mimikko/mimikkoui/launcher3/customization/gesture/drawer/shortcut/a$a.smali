.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;
.super Landroid/support/v7/util/DiffUtil$Callback;
.source "ShortcutMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field cpn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation
.end field

.field cpo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic cpp:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;)V"
        }
    .end annotation

    .line 312
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpp:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-direct {p0}, Landroid/support/v7/util/DiffUtil$Callback;-><init>()V

    .line 313
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpn:Ljava/util/List;

    .line 314
    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpo:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public areContentsTheSame(II)Z
    .locals 1

    .line 337
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpn:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 338
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpo:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 339
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public areItemsTheSame(II)Z
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpn:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 331
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpo:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 332
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getNewListSize()I
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getOldListSize()I
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$a;->cpn:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
