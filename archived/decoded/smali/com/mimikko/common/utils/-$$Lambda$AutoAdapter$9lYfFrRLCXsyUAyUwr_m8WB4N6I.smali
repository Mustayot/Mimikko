.class public final synthetic Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$9lYfFrRLCXsyUAyUwr_m8WB4N6I;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/ij;


# instance fields
.field private final synthetic f$0:Lcom/chad/library/adapter/base/BaseViewHolder;

.field private final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$9lYfFrRLCXsyUAyUwr_m8WB4N6I;->f$0:Lcom/chad/library/adapter/base/BaseViewHolder;

    iput-object p2, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$9lYfFrRLCXsyUAyUwr_m8WB4N6I;->f$1:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$9lYfFrRLCXsyUAyUwr_m8WB4N6I;->f$0:Lcom/chad/library/adapter/base/BaseViewHolder;

    iget-object v1, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$9lYfFrRLCXsyUAyUwr_m8WB4N6I;->f$1:Ljava/lang/Object;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/AutoAdapter;->lambda$9lYfFrRLCXsyUAyUwr_m8WB4N6I(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;Ljava/util/Map$Entry;)V

    return-void
.end method
