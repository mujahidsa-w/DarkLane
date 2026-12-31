#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "DLPlayerController.generated.h"

class UDLMainMenuWidget;

UCLASS()
class DARKLANE_API ADLPlayerController : public APlayerController
{
    GENERATED_BODY()

protected:
    virtual void BeginPlay() override;

private:
    UPROPERTY()
    TObjectPtr<UDLMainMenuWidget> LobbyWidget;
};
