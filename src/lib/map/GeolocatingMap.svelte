<script>
  import SearchControl from './SearchControl.svelte';
  import Map from './Map.svelte';
  import { reverseGeocodeCountry } from '../nominatim.js';

  /**
   * @typedef {Object} Props
   * @property {boolean} [tall]
   * @property {() => void} [onlocating]
   * @property {(located: { latLng: any, countryIso: string | null }) => void} [onlocated]
   */

  /** @type {Props} */
  let { tall = true, onlocating, onlocated } = $props();

  let marker = $state(),
    geolocating = $state(false),
    searchQuery = $state('');

  async function resolveAndDispatch(latLng) {
    marker = latLng;

    let countryIso = null;
    try {
      geolocating = true;
      onlocating?.();
      const result = await reverseGeocodeCountry(latLng);
      countryIso = result.countryIso;
      searchQuery = result.displayName;
    } catch (e) {
      console.warn('Error while reverse geolocating; continuing without country ISO code...', e);
    } finally {
      geolocating = false;
    }

    onlocated?.({ latLng, countryIso });
  }
</script>

<div class="layers" class:tall>
  <div class="controls-layer">
    <div class="search-control">
      <SearchControl bind:query={searchQuery} onlocation={(latLng) => resolveAndDispatch(latLng)} />
    </div>
  </div>
  <div class="map-layer">
    <Map {marker} markerThrobbing={geolocating} onclick={(latLng) => resolveAndDispatch(latLng)} />
  </div>
</div>

<style>
  .layers {
    display: grid;
    height: 20rem;
    transition: height 500ms;
  }
  .layers.tall {
    height: 30rem;
  }
  .layers > * {
    grid-column: 1;
    grid-row: 1;
  }

  .controls-layer {
    z-index: 100;
    pointer-events: none;
  }
  .map-layer {
    z-index: 0;
  }

  .search-control {
    margin: 1em;
  }
</style>
