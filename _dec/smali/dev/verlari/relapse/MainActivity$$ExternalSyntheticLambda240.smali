.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda240;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ldev/verlari/relapse/MainActivity$Ask;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda240;->f$0:Ldev/verlari/relapse/MainActivity;

    iput-boolean p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda240;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda240;->f$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda240;->f$1:Z

    invoke-virtual {v0, v1, p1}, Ldev/verlari/relapse/MainActivity;->lambda$appStatePrompt$203$dev-verlari-relapse-MainActivity(ZLjava/lang/String;)V

    return-void
.end method
