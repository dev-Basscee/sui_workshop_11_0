/*
/// Module: sui_workshop_11_0
module sui_workshop_11_0::sui_workshop_11_0;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

/// Module: sui_workshop_11_0
module sui_workshop_11_0::sui_workshop_11_0 {
    use sui::tx_context::TxContext;
    use sui::object::{Self, UID};

    // A basic object struct
    public struct WorkshopObject has key {
        id: UID,
    }

    // Init function to create the object when package is published
    fun init(ctx: &mut TxContext) {
        let obj = WorkshopObject {
            id: object::new(ctx),
        };
        // Transfer the object to the sender
        sui::transfer::transfer(obj, ctx.sender());
    }
}
