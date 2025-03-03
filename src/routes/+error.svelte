<script lang="ts">
	import { page } from '$app/stores';
</script>

<svelte:head>
	<title>404 - Page non trouvée | Potluck Chalet 2025</title>
</svelte:head>

<div class="flex min-h-screen items-center bg-gray-900 px-4 py-8">
	<div class="mx-auto max-w-6xl">
		<div class="flex min-h-[calc(100vh-8rem)] flex-col items-center justify-center">
			<div class="w-full max-w-lg rounded-lg bg-gray-800 p-6 text-center shadow-md">
				<div class="mb-8 flex justify-center">
					<svg class="h-8 w-8 text-blue-400" viewBox="0 0 24 24" fill="none" stroke="currentColor">
						<path
							stroke-linecap="round"
							stroke-linejoin="round"
							stroke-width="1.5"
							d="M9.172 16.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"
						/>
					</svg>
				</div>

				<h1 class="mb-4 text-4xl font-bold text-gray-100 md:text-6xl">404</h1>
				<p class="mb-2 text-xl font-semibold text-gray-300">Page non trouvée</p>
				<p class="mb-8 text-gray-400">
					La page que vous recherchez n'existe pas ou a été déplacée.
				</p>

				<a
					href="/"
					class="inline-flex w-full items-center justify-center gap-2 rounded-md bg-blue-600 px-4 py-2 text-white transition-colors hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 focus:ring-offset-gray-800 disabled:cursor-not-allowed disabled:opacity-50"
				>
					Retourner à l'accueil
				</a>
			</div>
		</div>
	</div>
</div>
