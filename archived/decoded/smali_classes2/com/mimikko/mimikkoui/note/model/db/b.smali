.class public Lcom/mimikko/mimikkoui/note/model/db/b;
.super Ldef/chs;
.source "DaoSession.java"


# instance fields
.field private final czA:Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

.field private final czB:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

.field private final czy:Ldef/cik;

.field private final czz:Ldef/cik;


# direct methods
.method public constructor <init>(Ldef/cid;Lorg/greenrobot/greendao/identityscope/IdentityScopeType;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cid;",
            "Lorg/greenrobot/greendao/identityscope/IdentityScopeType;",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Ldef/chq<",
            "**>;>;",
            "Ldef/cik;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1}, Ldef/chs;-><init>(Ldef/cid;)V

    .line 36
    const-class p1, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/cik;

    invoke-virtual {p1}, Ldef/cik;->aYp()Ldef/cik;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czy:Ldef/cik;

    .line 37
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czy:Ldef/cik;

    invoke-virtual {p1, p2}, Ldef/cik;->c(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)V

    .line 39
    const-class p1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/cik;

    invoke-virtual {p1}, Ldef/cik;->aYp()Ldef/cik;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czz:Ldef/cik;

    .line 40
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czz:Ldef/cik;

    invoke-virtual {p1, p2}, Ldef/cik;->c(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)V

    .line 42
    new-instance p1, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czy:Ldef/cik;

    invoke-direct {p1, p2, p0}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;-><init>(Ldef/cik;Lcom/mimikko/mimikkoui/note/model/db/b;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czA:Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

    .line 43
    new-instance p1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czz:Ldef/cik;

    invoke-direct {p1, p2, p0}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;-><init>(Ldef/cik;Lcom/mimikko/mimikkoui/note/model/db/b;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czB:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    .line 45
    const-class p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteContentEntity;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czA:Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/b;->a(Ljava/lang/Class;Ldef/chq;)V

    .line 46
    const-class p1, Lcom/mimikko/mimikkoui/note/model/entity/NoteEntity;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czB:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/model/db/b;->a(Ljava/lang/Class;Ldef/chq;)V

    return-void
.end method


# virtual methods
.method public aot()Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czA:Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

    return-object v0
.end method

.method public aou()Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czB:Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    return-object v0
.end method

.method public clear()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czy:Ldef/cik;

    invoke-virtual {v0}, Ldef/cik;->aYr()V

    .line 51
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/model/db/b;->czz:Ldef/cik;

    invoke-virtual {v0}, Ldef/cik;->aYr()V

    return-void
.end method
