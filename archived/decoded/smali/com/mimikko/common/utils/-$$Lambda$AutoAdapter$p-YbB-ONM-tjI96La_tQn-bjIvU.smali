.class public final synthetic Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$p-YbB-ONM-tjI96La_tQn-bjIvU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/ij;


# instance fields
.field private final synthetic f$0:Ljava/lang/Object;

.field private final synthetic f$1:Lcom/chad/library/adapter/base/BaseViewHolder;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$p-YbB-ONM-tjI96La_tQn-bjIvU;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$p-YbB-ONM-tjI96La_tQn-bjIvU;->f$1:Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$p-YbB-ONM-tjI96La_tQn-bjIvU;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$p-YbB-ONM-tjI96La_tQn-bjIvU;->f$1:Lcom/chad/library/adapter/base/BaseViewHolder;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/AutoAdapter;->lambda$p-YbB-ONM-tjI96La_tQn-bjIvU(Ljava/lang/Object;Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V

    return-void
.end method
