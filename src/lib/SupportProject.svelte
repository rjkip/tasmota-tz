<script>
  import { reportEventOnce } from '#lib/events.js';
</script>

<h2>💖 Support the project</h2>

<div class="support-options">
  <div class="section">
    <h3>☕ Ko-fi</h3>
    <p>
      <a
        href="https://ko-fi.com/D1D8K5VHY/?hidefeed=true"
        onclick={() => reportEventOnce('donate')}
        target="_blank"
      >
        Buy me a coffee!<span></span>
      </a>
    </p>
  </div>
</div>

<style>
  .support-options {
    display: flex;
    flex-direction: row;
    gap: 1em;
  }
  .section {
    border-radius: var(--box-border-radius);
    border: 1px solid silver;
    padding: 1em;

    & > :first-child {
      margin-block-start: 0;
    }
    & > :last-child {
      margin-block-end: 0;
    }
  }

  .section {
    position: relative;
  }
  .section a span {
    position: absolute;
    inset: 0;
  }
  .section h3 {
    margin: 0;
  }
  .section p {
    margin: 0.5em 0 0 0;
  }

  .reinier {
    display: flex;
    gap: 1em;
    align-items: start;
  }
  .reinier img {
    width: 60px;
    aspect-ratio: 1 / 1;
    flex-shrink: 0;
  }
</style>
