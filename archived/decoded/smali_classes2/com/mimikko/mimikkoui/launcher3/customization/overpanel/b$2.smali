.class Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$2;
.super Ljava/lang/Object;
.source "DefaultBottomPanelAdapter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->alH()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic crq:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$2;->crq:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;)I
    .locals 0

    .line 108
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->getOrder()I

    move-result p1

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->getOrder()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 105
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$2;->a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;)I

    move-result p1

    return p1
.end method
