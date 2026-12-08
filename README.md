# Unwind

![Home, high-stress button and the letting-go breathing exercise](docs/screens-home-letting-go.png)

![3-Minuten-Reset (premium): check-in, suggestion, gentle activation and mood check](docs/screens-3-minute-reset.png)

Unwind is an app that helps professionals to have a better work/life balance. I took it from user interviews through market research, MVP scoping and a Figma prototype, and then built the MVP as a working Flutter app. That app is this repo.

Presentations:
- [Unwind (English)](https://gamma.app/docs/Unwind-EN-kiczlsmxyc39cjj)
- [Unwind (German)](https://gamma.app/docs/Unwind-nx1rame09c6fa0l)

## The problem

Many people close the laptop but keep working in their heads, and don't really have a separation between their work and private lifes. Open tasks follow them into the evening, and real recovery never starts.

Two-thirds of European employees report excessive stress at work, and 29% of EU employees suffer from stress, depression or anxiety (OSH Pulse, Lepaya).

The target group is people aged 20 to 50 with high-performing personalities, working in demanding industries such as tech, healthcare and finance.

## What users told me

I ran 4 qualitative interviews with young professionals to understand their behavior, emotions and evening routines.

- **100%** have no mental end to the workday. Work ends officially, but it doesn't end in their heads.
- **75%** can't switch off in the evening because open tasks keep coming back.
- **75%** have no energy left for long or complex relaxation routines after work.

Together these explain the core product decision. Unwind is not another wellness app. It is a short, everyday transition between work and personal life.

## Where it fits

The mental health and sleep app market is crowded, but most products target meditation or sleep. Meditation often starts too late in the evening, and sleep apps start even later.

What's missing is the moment in between, when the laptop closes, work finishes, but the mind keeps working. No app offers a clear workday checkout, and that is where Unwind positions itself.

## The MVP

The MVP has four pieces:

- **High-stress button:** a two-minute letting-go exercise for acute stress, available any time.
- **Brain dump:** write down whatever is still on your mind. Each line is parked as a to-do for tomorrow, so it's out of your head tonight. Afterwards, a short reflection asks what helped you today, to keep the focus on the positive.
- **3-Minuten-Reset (premium):** a routine that adapts to your current mood, stress and energy levels. Free users see it locked and can start a 7-day free trial.
- **Daily end-of-day reminder:** a push notification at a fixed time, for example 6 pm. It is designed in Figma but not built in this app yet.

## Business model

Unwind uses a freemium model with a premium subscription.

1. **Free:** the daily workday checkout and the basic exercises. This keeps the barrier to entry low at the moment someone is stressed.
2. **Premium:** personalized routines and extended micro-sessions. Users build trust in the app before they are asked to pay.
3. **Focus:** daily use turns into a habit, and the upgrade prompt comes after users have already felt the value.

A B2B version for companies is planned later as an additional growth channel.

## Roadmap and success metrics

**1. Collaborations with creators and experts**
- Goal: 30% engagement with creator content.
- Steps: sign up 2 pilot creators and develop 3 expert-led exercises.

**2. Thought control and overview**
- Goal: 60% retention within 7 days, and 80% of users rate the thought preview as helpful.
- Step: build the thought preview flow.

## Risks

- **Willingness to pay:** it's not a given that people will pay for mental recovery and they may use already other apps/solutions for it.
- **Proving it works:** short exercises have to feel genuinely effective.
- **Habit formation:** people might use the app now and then instead of building a routine.
- **Positioning:** without a clearly defined target group, the positioning gets diluted.

## How I worked

- **Started with the problem.** I ran user interviews to better understand the problem and define the scope.
- **Kept the MVP small.** I chose three core flows plus one premium feature, so the upgrade moment can be tested early.
- **Built monetization in from the start.** Free and premium access is handled in one place in the code, so real in-app purchases can be added later without touching the screens.
- **Defined a measurable outcome for each roadmap item,** for example engagement, 7-day retention and perceived helpfulness.
- **Took the prototype all the way to working software.** I designed the screens in Figma and then built them as a Flutter app with AI-assisted development. This shows how a design turns into a buildable backlog, and where design and implementation pull in different directions.

## Try the app

The app's UI is in German. You need Flutter 3.50 or newer.

```bash
flutter pub get
flutter run -d chrome
```

It also runs on an iOS simulator or an Android emulator. In a wide browser window, the app is shown at phone width.

To try the premium flow, use the "Unwind Premium" switch in Einstellungen. You can also tap the locked 3-Minuten-Reset card and choose "Kostenlos testen". No real payments are involved, and the app starts in the free version on every launch.

Here is where to find things in the code:

```
lib/
  theme/      design tokens taken from the Figma variables
  state/      free / premium access
  data/       mock content and the "for tomorrow" list
  routing/    navigation, including the premium gate
  shared/     shared widgets and asset paths
  features/   one folder per screen or flow
assets/       images and icons exported from Figma
test/         tests for premium gating and the to-do list
```

Run the tests with `flutter test`.

---

## Next
- Add translations to english
- Add more exercises for the premium version
- Add push notifications
