# Order Delivery Process

## Current process (As-Is)
```mermaid
flowchart LR
    A[Customer orders] --> B[Payment approved]
    B --> C[Seller prepares]
    C --> D[Carrier ships]
    D --> E[Customer receives]
    E --> F[Customer reviews]
```

## Proposed process (To-Be)
```mermaid
flowchart LR
    A[Customer orders] --> B[Payment approved]
    B --> C[Seller prepares]
    C --> G{Shipped on time?}
    G -- No --> H[Alert seller]
    H --> C
    G -- Yes --> D[Carrier ships]
    D --> I{Delay expected?}
    I -- Yes --> J[Notify customer]
    I -- No --> E[Customer receives]
    J --> E
    E --> F[Customer reviews]
```