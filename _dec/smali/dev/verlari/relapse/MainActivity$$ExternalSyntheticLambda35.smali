.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda35;->f$0:Ldev/verlari/relapse/MainActivity;

    iput-boolean p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda35;->f$1:Z

    iput-object p3, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda35;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda35;->f$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda35;->f$1:Z

    iget-object v2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda35;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ldev/verlari/relapse/MainActivity;->lambda$appStatePrompt$202$dev-verlari-relapse-MainActivity(ZLjava/lang/String;)V

    return-void
.end method
