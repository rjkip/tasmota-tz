<script>
  import { browser } from '$app/environment';
  import { onMount } from 'svelte';
  import { reportEventOnce } from '$lib/events.js';

  /**
   * @typedef {Object} Props
   * @property {any} marker
   * @property {boolean} [markerThrobbing]
   * @property {(latLng: any) => void} [onclick]
   */

  /** @type {Props} */
  let { marker, markerThrobbing = false, onclick } = $props();
  // Leaflet objects must not be deeply proxied; markerObj is only bookkeeping, not reactive
  let mountPoint = $state(),
    map = $state.raw(),
    markerObj;

  onMount(async () => {
    if (!browser) return;

    const L = await import('leaflet');

    map = L.map(mountPoint, { zoomControl: false, doubleClickZoom: false });
    L.control
      .zoom({
        position: 'topright',
      })
      .addTo(map);

    // Get most of the world's land mass into view
    map.setView([30, 20], 2);

    L.tileLayer(`https://tile.osm.ch/switzerland/{z}/{x}/{y}.png`, {
      attribution: `© <a href="https://www.openstreetmap.org/copyright" target="_blank">OpenStreetMap</a> contributors`,
    }).addTo(map);

    map.on('click', (event) => {
      if (event.originalEvent.detail === 1) {
        reportEventOnce('geolocation/map-select');
        onclick?.(event.latlng);
      }
    });

    let observer;
    if ('ResizeObserver' in window) {
      observer = new ResizeObserver(() => map.invalidateSize());
      observer.observe(mountPoint);
    }

    return () => {
      if (observer) {
        observer.unobserve(mountPoint);
      }
      map.remove();
    };
  });

  $effect(() => {
    if (map && marker) {
      if (markerObj) markerObj.remove();
      markerObj = L.marker(marker).addTo(map);
      markerObj._icon.classList.toggle('map-marker-throbbing', markerThrobbing);
      map.flyTo(marker, Math.max(map.getZoom(), 5));
    }
  });
</script>

<div class="map" bind:this={mountPoint}></div>

<style>
  .map {
    width: 100%;
    height: 100%;
    border-radius: var(--box-border-radius);
  }

  :global(.map-marker-throbbing) {
    animation: opacity-throb 500ms infinite;
  }
</style>
