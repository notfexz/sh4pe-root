.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda175;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;

.field public final synthetic f$1:Ldev/verlari/relapse/MainActivity$ConnectCand;


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;Ldev/verlari/relapse/MainActivity$ConnectCand;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda175;->f$0:Ldev/verlari/relapse/MainActivity;

    iput-object p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda175;->f$1:Ldev/verlari/relapse/MainActivity$ConnectCand;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda175;->f$0:Ldev/verlari/relapse/MainActivity;

    iget-object v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda175;->f$1:Ldev/verlari/relapse/MainActivity$ConnectCand;

    invoke-virtual {v0, v1}, Ldev/verlari/relapse/MainActivity;->lambda$autoConnect$158$dev-verlari-relapse-MainActivity(Ldev/verlari/relapse/MainActivity$ConnectCand;)V

    return-void
.end method
