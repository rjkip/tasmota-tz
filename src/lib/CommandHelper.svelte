<script>
  import GeolocatingMap from './map/GeolocatingMap.svelte';
  import TimeZoneCommand from './TimeZoneCommand.svelte';
  import TimeZoneSelector from './TimeZoneSelector.svelte';

  let latLng = $state();
  let latLngSelectedOnce = $state(false);
  let countryIso = $state();
  let selectedTimeZone = $state();

  let sectionCommand = $state();

  function onLocating() {
    latLng = null;
    countryIso = null;
  }
  function onLocated(located) {
    latLng = located.latLng;
    countryIso = located.countryIso;

    latLngSelectedOnce = true;
  }

  function onCopy() {
    sectionCommand.scrollIntoView({ behavior: 'smooth', block: 'start' });
  }
</script>

<div class="sections">
  <section class:enabled={true}>
    <h2>📌 Pick the location of your Tasmota device</h2>
    <GeolocatingMap onlocating={onLocating} onlocated={onLocated} tall={!latLngSelectedOnce} />
  </section>

  <section class:enabled={latLng}>
    <h2>🕙 Select a time zone for that location</h2>
    {#if latLng}
      <TimeZoneSelector bind:timeZone={selectedTimeZone} filterByCountryIso={countryIso} />
    {/if}
  </section>

  <section class:enabled={latLng && selectedTimeZone} bind:this={sectionCommand}>
    <h2>🚀 Execute commands on your Tasmota device</h2>
    {#if latLng && selectedTimeZone}
      <TimeZoneCommand timeZone={selectedTimeZone} {latLng} oncopied={onCopy} />
    {/if}
  </section>
</div>

<style>
  section {
    transition: all 200ms;
  }
  section:not(.enabled) {
    background: #cccccc;
    opacity: 0.5;
    pointer-events: none;
    user-select: none;
    filter: grayscale();
  }
</style>
