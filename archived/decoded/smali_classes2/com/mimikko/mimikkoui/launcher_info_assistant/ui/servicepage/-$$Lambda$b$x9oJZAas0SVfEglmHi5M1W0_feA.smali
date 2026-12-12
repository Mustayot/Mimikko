.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$b$x9oJZAas0SVfEglmHi5M1W0_feA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field private final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$b$x9oJZAas0SVfEglmHi5M1W0_feA;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/-$$Lambda$b$x9oJZAas0SVfEglmHi5M1W0_feA;->f$0:Ljava/util/List;

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-static {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/b;->lambda$x9oJZAas0SVfEglmHi5M1W0_feA(Ljava/util/List;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I

    move-result p1

    return p1
.end method
