<script>
  import '../app.css';
  import CommandHelper from '#lib/CommandHelper.svelte';

  const products = [
    {
      name: 'Calendar Plus',
      tagline: 'monday.com’s most powerful calendar',
      url: 'https://automagical.work/calendar-plus',
      logo: '/products/calendar-plus.png',
    },
    {
      name: 'Back Soon',
      tagline: 'What happens to your pet if something happens to you?',
      url: 'https://getbacksoon.com/',
      logo: '/products/back-soon.svg',
    },
    {
      name: 'Southern Escape Tours',
      tagline: 'Outdoor mystery puzzle tour in Christchurch, New Zealand',
      url: 'https://southernescapetours.co.nz/',
      logo: '/products/southern-escape-tours.webp',
    },
    {
      name: 'Automato',
      tagline: 'monday.com date automations',
      url: 'https://automagical.work/automato',
      logo: '/products/automato.png',
    },
  ];
</script>

<svelte:head>
  <title>Tasmota time zone command helper</title>
</svelte:head>

<main>
  <h1>🌅 Tasmota time zone command helper</h1>
  <p>
    Set up accurate sunrise and sunset timers on your Tasmota device. Just select your
    device&rsquo;s geographic location and time zone and execute the command on your device.
  </p>

  <CommandHelper />
</main>

<footer>
  <p>
    Other products by
    <a
      href="https://reinier.nz/?utm_source=tasmotatimezone.com&utm_medium=referral&utm_content=footer"
    >
      reinier.nz
    </a>
  </p>
  <ul class="products">
    {#each products as { name, tagline, url, logo }}
      <li>
        <a href="{url}?utm_source=tasmotatimezone.com&utm_medium=referral&utm_content=footer">
          <span class="name"><img src={logo} alt="" width="24" height="24" />{name}</span>
          <span class="tagline">{tagline}</span>
        </a>
      </li>
    {/each}
  </ul>
</footer>

<style>
  main {
    width: 100%;
    max-width: 70rem;
    margin: 1rem auto 6rem;
  }

  footer {
    margin-top: auto;
    padding: 1.5rem 1rem 1rem;
    background: #f5f6f8;
    /* Bleed the background to the viewport edges without affecting layout */
    box-shadow: 0 0 0 100vmax #f5f6f8;
    clip-path: inset(0 -100vmax -100vmax);
    text-align: center;
    line-height: 1.6;
  }
  footer a {
    color: black;
    font-weight: 700;
    text-decoration: none;
  }
  footer a:hover {
    text-decoration: underline;
  }
  /* Equal-width columns, each as wide as the widest card needs, centred */
  .products {
    display: grid;
    grid-auto-flow: column;
    grid-auto-columns: 1fr;
    gap: 0.75rem;
    width: fit-content;
    margin: 0 auto 2rem;
    padding: 0;
    list-style: none;
    text-align: left;
  }
  @media (max-width: 50rem) {
    .products {
      grid-auto-flow: row;
    }
  }
  .products a {
    display: flex;
    flex-direction: column;
    gap: 0.35rem;
    height: 100%;
    box-sizing: border-box;
    padding: 0.75rem 0.9rem;
    border: 1px solid var(--box-border-colour);
    border-radius: var(--box-border-radius);
    background: white;
    color: black;
    font-weight: 400;
    transition:
      border-color 150ms,
      box-shadow 150ms,
      transform 150ms;
  }
  .products a:hover {
    border-color: #aaa;
    box-shadow: 0 2px 8px rgb(0 0 0 / 0.08);
    transform: translateY(-1px);
    text-decoration: none;
  }
  .products .name {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    font-weight: 700;
  }
  .products img {
    flex: none;
    border-radius: 5px;
  }
  .products .tagline {
    font-size: 0.875rem;
    line-height: 1.4;
    color: #555;
  }
</style>
