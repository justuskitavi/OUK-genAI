"""Simple Banking System in Jac"""

# Edge: Transaction (money flow between accounts)
edge transaction {
    has amount: int;
}

# Node: Account (bank account with a balance)
node Account {
    has name: str;
    has balance: int = 0;
}

# Walker: MoneyFlow (simulate walking through transactions)
walker MoneyFlow {
    can start with entry {
        print(f"Starting at account: {here.name} (Balance: {here.balance})");
        visit;
    }

    can visit {
        # Print current account
        print(f"At {here.name}, Balance = {here.balance}");

        # Follow transactions
        for t in here.out_edges {
            if t.type == transaction {
                print(f"{here.name} sent {t.amount} to {t.to.name}");
                take t;   # move along the transaction
            }
        }
    }
}

# Main entry point
with entry {
    # Create accounts
    alice = spawn Account(name="Alice", balance=1000);
    bob   = spawn Account(name="Bob", balance=500);
    carol = spawn Account(name="Carol", balance=200);

    # Create transactions
    connect alice(->transaction(amount=200)) bob;
    connect bob(->transaction(amount=50)) carol;
    connect alice(->transaction(amount=100)) carol;

    # Explore money flow starting from Alice
    root spawn MoneyFlow() from alice;
}
