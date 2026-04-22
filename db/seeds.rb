ActivationStep.create!([
  { title: "Complete your business profile",    description: "Fill in your business name, physical address, and contact details so customers and our team can reach you.", position: 1, required: true  },
  { title: "Add your first product or service", description: "List at least one product or service with a price so your storefront is ready to take orders.",              position: 2, required: true  },
  { title: "Connect a payment method",          description: "Link your MTN Mobile Money or Airtel Money account so you can receive payouts directly.",                    position: 3, required: true  },
  { title: "Process a test transaction",        description: "Run a test payment to confirm your checkout and payout flow are working end to end.",                        position: 4, required: true  },
  { title: "Invite a team member",              description: "Add a colleague or staff member to help manage orders and your account.",                                     position: 5, required: false }
])

def create_merchant_with_steps(attrs, completed_count: 0, stuck_on: nil, stuck_note: nil)
  merchant = Merchant.create!(
    name:          attrs[:name],
    email:         attrs[:email],
    business_name: attrs[:business_name],
    onboarded_at:  attrs[:onboarded_days_ago].days.ago
  )

  ActivationStep.ordered.each do |step|
    ms = MerchantStep.create!(merchant: merchant, activation_step: step)

    if step.position <= completed_count
      ms.complete!
    elsif stuck_on && step.position == stuck_on
      ms.flag_stuck!(stuck_note)
    end
  end

  merchant
end

# 1. Fully activated — all 5 steps complete
create_merchant_with_steps(
  { name: "Nakato Fatuma", email: "fatuma@kabakagarments.ug", business_name: "Kabaka Garments", onboarded_days_ago: 18 },
  completed_count: 5
)

# 2. Stuck on step 2 — not sure how to list products
create_merchant_with_steps(
  { name: "Ssekandi Robert", email: "robert@rolexmasters.ug", business_name: "Rolex Masters", onboarded_days_ago: 9 },
  completed_count: 1,
  stuck_on: 2,
  stuck_note: "I sell several rolex variations — not sure how to separate them as different products"
)

# 3. Stuck on step 3 — Mobile Money linkage failing
create_merchant_with_steps(
  { name: "Nakirya Proscovia", email: "proscovia@greenleafproduce.ug", business_name: "Green Leaf Produce", onboarded_days_ago: 6 },
  completed_count: 2,
  stuck_on: 3,
  stuck_note: "My MTN Mobile Money number keeps failing the verification step"
)

# 4. In progress — 3 of 5 complete, no flags
create_merchant_with_steps(
  { name: "Kiggundu Ivan", email: "ivan@campalaelectronics.ug", business_name: "Kampala Electronics", onboarded_days_ago: 12 },
  completed_count: 3
)

# 5. In progress — 2 of 5 complete, no flags
create_merchant_with_steps(
  { name: "Nabirye Doreen", email: "doreen@nilecrafts.ug", business_name: "Nile Crafts & Gifts", onboarded_days_ago: 4 },
  completed_count: 2
)

# 6. Just onboarded — 0 steps complete
create_merchant_with_steps(
  { name: "Wasswa Daniel", email: "daniel@bodaconnect.ug", business_name: "Boda Connect Uganda", onboarded_days_ago: 1 },
  completed_count: 0
)
