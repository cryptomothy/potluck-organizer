<script lang="ts">
	import { onMount } from 'svelte';
	import { supabase } from '$lib/supabase';

	type DishType = 'Entrée' | 'Plat principal' | 'Dessert';

	type RestrictionType = 'Allergie' | 'Intolérance' | 'Régime' | 'Préférence';

	type DietaryRestriction = {
		id: number;
		participant_id: number;
		restriction: string;
		type: RestrictionType;
		details: string;
	};

	// Ajout des icônes SVG pour chaque type
	const typeIcons: Record<DishType, string> = {
		Entrée: `<svg class="h-6 w-6" viewBox="0 0 24 24">
      <path fill="currentColor" d="M12 2a5.5 5.5 0 0 0-5.137 3.529a13 13 0 0 0-1.26-.296a14.5 14.5 0 0 0-2.647-.232l-.172.004l-.048.002a.76.76 0 0 0-.728.709l-.001.02l-.002.049q-.003.06-.004.171c-.002.146-.001.355.008.612c.02.514.077 1.228.224 2.035c.134.735.348 1.565.69 2.397H2.75a.75.75 0 0 0-.75.75V12c0 5.523 4.477 10 10 10s10-4.477 10-10v-.25a.75.75 0 0 0-.75-.75h-.253l.002-.125a4.88 4.88 0 0 0-3.666-4.724A5.5 5.5 0 0 0 11.999 2M8.273 6.04a4.001 4.001 0 0 1 7.441-.023a4.88 4.88 0 0 0-4.022 2.82a7.6 7.6 0 0 0-.917-1.114c-.749-.749-1.62-1.29-2.502-1.683M19.5 10.875q0 .063-.003.125h-6.729l-.018-.05v-.075a3.375 3.375 0 1 1 6.75 0M9.715 8.784c.643.642 1.109 1.415 1.445 2.216h-2.1L7.28 9.22a.75.75 0 1 0-1.06 1.06l.72.72H4.57c-.44-.876-.704-1.813-.86-2.667a13 13 0 0 1-.2-1.822v-.002h.001c.46.017 1.101.068 1.822.2c1.46.267 3.16.85 4.383 2.075M4.788 16.5h14.424a8.5 8.5 0 0 1-7.212 4a8.5 8.5 0 0 1-7.212-4m-1.274-4h16.972a8.5 8.5 0 0 1-.53 2.5H4.044a8.5 8.5 0 0 1-.53-2.5m-.796-7.492h.018z" />
    </svg>`,
		'Plat principal': `<svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 48 48">
      <g fill="currentColor">
        <path d="M5 28a1 1 0 1 0 0 2h3a8 8 0 0 0 8 8h16a8 8 0 0 0 8-8h3a1 1 0 1 0 0-2z" />
        <path fill-rule="evenodd" d="M23.105 10.054L24 10.5l.895.447l-.002.003l-.012.025l-.05.11a9 9 0 0 0-.6 1.861c-.236 1.179-.149 2.222.476 2.847c1.375 1.375 1.288 3.332 1.024 4.653a11 11 0 0 1-.806 2.438l-.02.043l-.007.013l-.002.005l-.001.001L24 22.5l-.895-.447l.002-.003l.012-.025l.05-.11a9 9 0 0 0 .6-1.861c.236-1.179.149-2.222-.476-2.847c-1.375-1.375-1.288-3.332-1.024-4.653a11 11 0 0 1 .806-2.438l.02-.043l.007-.013l.002-.004zm-7.935 2.387l.83.56c.829.559.83.558.83.558v-.001v.001l-.013.02l-.054.085a6 6 0 0 0-.192.344a5.8 5.8 0 0 0-.45 1.128c-.24.892-.154 1.596.474 2.06c1.622 1.202 1.536 2.999 1.214 4.19a7.8 7.8 0 0 1-.605 1.528a8 8 0 0 1-.363.627l-.008.012l-.002.004l-.001.001s-.001.002-.83-.558s-.83-.559-.83-.559l.013-.019l.054-.086a7 7 0 0 0 .192-.344c.155-.298.333-.698.45-1.128c.24-.892.154-1.595-.474-2.06c-1.622-1.202-1.536-2.998-1.214-4.19c.165-.612.409-1.15.605-1.528a8 8 0 0 1 .363-.626l.007-.012l.003-.005zm17 0l.83.56c.829.559.83.558.83.558v-.001v.001l-.013.02l-.054.085a6 6 0 0 0-.192.344a5.8 5.8 0 0 0-.45 1.128c-.24.892-.154 1.596.474 2.06c1.622 1.202 1.536 2.999 1.214 4.19a7.8 7.8 0 0 1-.605 1.528a8 8 0 0 1-.362.627l-.008.012l-.003.004l-.001.001s-.001.002-.83-.558s-.83-.559-.83-.559l.013-.019l.054-.086a7 7 0 0 0 .192-.344c.155-.298.333-.698.45-1.128c.24-.892.154-1.595-.474-2.06c-1.622-1.202-1.536-2.998-1.214-4.19c.165-.612.409-1.15.605-1.528a8 8 0 0 1 .362-.626l.008-.012l.003-.005z" clip-rule="evenodd" />
      </g>
    </svg>`,
		Dessert: `<svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
			<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 15.546c-.523 0-1.046.151-1.5.454a2.704 2.704 0 01-3 0 2.704 2.704 0 00-3 0 2.704 2.704 0 01-3 0 2.701 2.701 0 00-1.5-.454M9 6v2m3-2v2m3-2v2M9 3h.01M12 3h.01M15 3h.01M21 21v-7a2 2 0 00-2-2H5a2 2 0 00-2 2v7h18zm-3-9v-2a2 2 0 00-2-2H8a2 2 0 00-2 2v2h12z" />
		</svg>`
	};

	let state = {
		participants: [] as { id: number; name: string; dish: string; type: DishType }[],
		newName: '',
		newDish: '',
		newType: 'Plat principal' as DishType,
		newRestriction: '',
		newRestrictionDetails: '',
		newRestrictionType: 'Préférence' as RestrictionType,
		dietaryRestrictions: [] as DietaryRestriction[]
	};

	let isLoading = true;
	let isSubmitting = false;
	let isLoadingRestrictions = true;
	let isSubmittingRestriction = false;

	async function loadParticipants() {
		isLoading = true;

		// Délai minimum d'une seconde
		const loadingDelay = new Promise((resolve) => setTimeout(resolve, 1000));

		const { data, error } = await supabase
			.from('participants')
			.select('*')
			.order('created_at', { ascending: true });

		// Attendre à la fois les données et le délai
		await loadingDelay;

		if (error) {
			console.error('Erreur lors du chargement:', error);
			return;
		}

		state.participants = data;
		isLoading = false;
	}

	async function loadDietaryRestrictions() {
		isLoadingRestrictions = true;

		// Délai minimum d'une seconde
		const loadingDelay = new Promise((resolve) => setTimeout(resolve, 1000));

		const { data, error } = await supabase
			.from('dietary_restrictions')
			.select('*')
			.order('created_at', { ascending: true });

		// Attendre à la fois les données et le délai
		await loadingDelay;

		if (error) {
			console.error('Erreur lors du chargement des restrictions:', error);
			return;
		}

		state.dietaryRestrictions = data || [];
		isLoadingRestrictions = false;
	}

	async function addParticipant() {
		if (state.newName && state.newDish) {
			isSubmitting = true;

			// Délai minimum d'une seconde
			const submitDelay = new Promise((resolve) => setTimeout(resolve, 1000));

			const { data, error } = await supabase
				.from('participants')
				.insert([
					{
						name: state.newName,
						dish: state.newDish,
						type: state.newType
					}
				])
				.select();

			await submitDelay;

			if (error) {
				console.error("Erreur lors de l'ajout:", error);
				isSubmitting = false;
				return;
			}

			state.participants = [...state.participants, data[0]];
			state.newName = '';
			state.newDish = '';
			isSubmitting = false;
		}
	}

	async function addDietaryRestriction() {
		if (!state.newRestriction) return;

		isSubmittingRestriction = true;

		// Délai minimum d'une seconde
		const submitDelay = new Promise((resolve) => setTimeout(resolve, 1000));

		const { data, error } = await supabase
			.from('dietary_restrictions')
			.insert([
				{
					restriction: state.newRestriction,
					type: state.newRestrictionType,
					details: state.newRestrictionDetails,
					participant_id: state.participants[state.participants.length - 1]?.id
				}
			])
			.select();

		await submitDelay;

		if (error) {
			console.error("Erreur lors de l'ajout de la restriction:", error);
			isSubmittingRestriction = false;
			return;
		}

		state.dietaryRestrictions = [...state.dietaryRestrictions, data[0]];
		state.newRestriction = '';
		state.newRestrictionType = 'Préférence';
		state.newRestrictionDetails = '';
		isSubmittingRestriction = false;
	}

	// Charger les participants au démarrage
	onMount(() => {
		loadParticipants();
		loadDietaryRestrictions();

		const subscription = supabase
			.channel('any')
			.on(
				'postgres_changes',
				{ event: '*', schema: 'public', table: 'participants' },
				loadParticipants
			)
			.on(
				'postgres_changes',
				{ event: '*', schema: 'public', table: 'dietary_restrictions' },
				loadDietaryRestrictions
			)
			.subscribe();

		return () => {
			subscription.unsubscribe();
		};
	});
</script>

<svelte:head>
	<title>Potluck Chalet 2025</title>
</svelte:head>

<div class="min-h-screen bg-gray-900 px-4 py-8">
	<h1 class="mb-8 text-center text-3xl font-bold text-gray-100 md:mb-20 md:text-6xl">
		Potluck Chalet 2025
	</h1>

	<div class="mx-auto max-w-6xl">
		<div class="grid items-start gap-8 md:grid-cols-2">
			<div class="rounded-lg bg-gray-800 p-6 shadow-md">
				<div class="mb-4 flex items-center gap-3">
					<svg class="h-6 w-6 text-blue-400" viewBox="0 0 24 24" fill="none" stroke="currentColor">
						<path
							stroke-linecap="round"
							stroke-linejoin="round"
							stroke-width="2"
							d="M12 4v16m8-8H4"
						/>
					</svg>
					<h2 class="text-xl font-semibold text-gray-100">Ajouter un plat</h2>
				</div>

				<form on:submit|preventDefault={addParticipant} class="space-y-4">
					<div>
						<label for="name" class="block text-sm font-medium text-gray-300"> Votre nom </label>
						<input
							type="text"
							id="name"
							bind:value={state.newName}
							class="mt-1 block w-full rounded-md border-gray-600 bg-gray-700 text-gray-100 placeholder-gray-400 shadow-sm focus:border-blue-500 focus:ring-blue-500"
							required
						/>
					</div>

					<div>
						<label for="dish" class="block text-sm font-medium text-gray-300">
							Plat à apporter
						</label>
						<input
							type="text"
							id="dish"
							bind:value={state.newDish}
							class="mt-1 block w-full rounded-md border-gray-600 bg-gray-700 text-gray-100 placeholder-gray-400 shadow-sm focus:border-blue-500 focus:ring-blue-500"
							required
						/>
					</div>

					<div>
						<label for="type" class="block text-sm font-medium text-gray-300"> Type de plat </label>
						<select
							id="type"
							bind:value={state.newType}
							class="mt-1 block w-full rounded-md border-gray-600 bg-gray-700 text-gray-100 shadow-sm focus:border-blue-500 focus:ring-blue-500"
						>
							<option value="Entrée">Entrée</option>
							<option value="Plat principal">Plat principal</option>
							<option value="Dessert">Dessert</option>
						</select>
					</div>

					<button
						type="submit"
						disabled={isSubmitting}
						class="w-full rounded-md bg-blue-600 px-4 py-2 text-white transition-colors hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 focus:ring-offset-gray-800 disabled:cursor-not-allowed disabled:opacity-50"
					>
						{#if isSubmitting}
							<div class="flex items-center justify-center gap-2">
								<div
									class="h-4 w-4 animate-spin rounded-full border-2 border-gray-300 border-t-white"
								></div>
								<span>Ajout en cours...</span>
							</div>
						{:else}
							Ajouter au pot luck
						{/if}
					</button>
				</form>
			</div>

			<div class="rounded-lg bg-gray-800 p-6 shadow-md">
				<div class="mb-4 flex items-center gap-3">
					<svg class="h-6 w-6 text-blue-400" viewBox="0 0 24 24" fill="none" stroke="currentColor">
						<path
							stroke-linecap="round"
							stroke-linejoin="round"
							stroke-width="2"
							d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"
						/>
					</svg>
					<h2 class="text-xl font-semibold text-gray-100">
						Liste des participants ({state.participants.length})
					</h2>
				</div>
				<div class="space-y-3">
					{#if isLoading}
						<div class="flex items-center justify-center py-20">
							<div
								class="h-8 w-8 animate-spin rounded-full border-4 border-gray-600 border-t-blue-500"
							></div>
						</div>
					{:else if state.participants.length === 0}
						<div class="flex flex-col items-center justify-center py-20 text-gray-400">
							<svg class="mb-4 h-16 w-16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
								<path
									stroke-linecap="round"
									stroke-linejoin="round"
									stroke-width="1.5"
									d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2M7 7h10"
								/>
							</svg>
							<p class="text-lg">Aucun plat n'a encore été ajouté</p>
							<p class="text-sm">Soyez le premier à contribuer au festin !</p>
						</div>
					{:else}
						{#each state.participants as participant}
							<div class="flex items-center justify-between rounded-lg bg-gray-700 p-3">
								<div class="flex items-center gap-3">
									<div
										class="flex h-8 w-8 items-center justify-center rounded-full bg-gray-600 text-blue-400"
									>
										{@html typeIcons[participant.type]}
									</div>
									<div>
										<p class="font-medium text-gray-100">{participant.name}</p>
										<p class="text-gray-300">
											<span class="text-sm font-medium text-blue-400">{participant.type}</span> -
											{participant.dish}
										</p>
									</div>
								</div>
							</div>
						{/each}
					{/if}
				</div>
			</div>

			<!-- Nouvelle section pour les restrictions alimentaires -->
			<div class="mt-8 grid items-start gap-8 md:col-span-2 md:grid-cols-2">
				<div class="rounded-lg bg-gray-800 p-6 shadow-md">
					<div class="mb-4 flex items-center gap-3">
						<svg
							class="h-6 w-6 text-blue-400"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
						>
							<path
								stroke-linecap="round"
								stroke-linejoin="round"
								stroke-width="2"
								d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"
							/>
						</svg>
						<h2 class="text-xl font-semibold text-gray-100">Ajouter une restriction alimentaire</h2>
					</div>

					<form on:submit|preventDefault={addDietaryRestriction} class="space-y-4">
						<div>
							<label for="restrictionType" class="block text-sm font-medium text-gray-300">
								Type de restriction
							</label>
							<select
								id="restrictionType"
								bind:value={state.newRestrictionType}
								class="mt-1 block w-full rounded-md border-gray-600 bg-gray-700 text-gray-100 shadow-sm focus:border-blue-500 focus:ring-blue-500"
							>
								<option value="Allergie">Allergie</option>
								<option value="Intolérance">Intolérance</option>
								<option value="Régime">Régime alimentaire</option>
								<option value="Préférence">Préférence alimentaire</option>
							</select>
						</div>

						<div>
							<label for="restriction" class="block text-sm font-medium text-gray-300">
								Description
							</label>
							<input
								type="text"
								id="restriction"
								bind:value={state.newRestriction}
								placeholder="Ex: Noix, Végétarien, Sans gluten..."
								class="mt-1 block w-full rounded-md border-gray-600 bg-gray-700 text-gray-100 placeholder-gray-400 shadow-sm focus:border-blue-500 focus:ring-blue-500"
							/>
						</div>

						<div>
							<label for="details" class="block text-sm font-medium text-gray-300">
								Détails supplémentaires
							</label>
							<textarea
								id="details"
								bind:value={state.newRestrictionDetails}
								placeholder="Précisions importantes..."
								class="mt-1 block w-full rounded-md border-gray-600 bg-gray-700 text-gray-100 placeholder-gray-400 shadow-sm focus:border-blue-500 focus:ring-blue-500"
								rows="3"
							></textarea>
						</div>

						<button
							type="submit"
							disabled={isSubmittingRestriction}
							class="w-full rounded-md bg-blue-600 px-4 py-2 text-white transition-colors hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 focus:ring-offset-gray-800 disabled:cursor-not-allowed disabled:opacity-50"
						>
							{#if isSubmittingRestriction}
								<div class="flex items-center justify-center gap-2">
									<div
										class="h-4 w-4 animate-spin rounded-full border-2 border-gray-300 border-t-white"
									></div>
									<span>Ajout en cours...</span>
								</div>
							{:else}
								Ajouter une restriction
							{/if}
						</button>
					</form>
				</div>

				<div class="rounded-lg bg-gray-800 p-6 shadow-md">
					<div class="mb-4 flex items-center gap-3">
						<svg
							class="h-6 w-6 text-blue-400"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
						>
							<path
								stroke-linecap="round"
								stroke-linejoin="round"
								stroke-width="2"
								d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"
							/>
						</svg>
						<h2 class="text-xl font-semibold text-gray-100">
							Liste des restrictions ({state.dietaryRestrictions.length})
						</h2>
					</div>

					<div class="space-y-3">
						{#if isLoadingRestrictions}
							<div class="flex items-center justify-center py-20">
								<div
									class="h-8 w-8 animate-spin rounded-full border-4 border-gray-600 border-t-blue-500"
								></div>
							</div>
						{:else if state.dietaryRestrictions.length === 0}
							<div class="flex flex-col items-center justify-center py-20 text-gray-400">
								<svg class="mb-4 h-16 w-16" fill="none" stroke="currentColor" viewBox="0 0 24 24">
									<path
										stroke-linecap="round"
										stroke-linejoin="round"
										stroke-width="1.5"
										d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"
									/>
								</svg>
								<p class="text-lg">Aucune restriction alimentaire</p>
								<p class="text-sm">Ajoutez vos restrictions si nécessaire</p>
							</div>
						{:else}
							{#each state.dietaryRestrictions as restriction}
								<div
									class="rounded-lg p-3 {restriction.type === 'Allergie'
										? 'bg-red-900/50'
										: restriction.type === 'Intolérance'
											? 'bg-pink-900/50'
											: restriction.type === 'Régime'
												? 'bg-orange-900/50'
												: 'bg-gray-700'}"
								>
									<div class="flex items-start gap-2">
										{#if restriction.type === 'Allergie'}
											<svg
												class="h-5 w-5 text-red-400"
												viewBox="0 0 24 24"
												fill="none"
												stroke="currentColor"
											>
												<path
													stroke-linecap="round"
													stroke-linejoin="round"
													stroke-width="2"
													d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"
												/>
											</svg>
										{:else if restriction.type === 'Intolérance'}
											<svg
												class="h-5 w-5 text-pink-400"
												viewBox="0 0 24 24"
												fill="none"
												stroke="currentColor"
											>
												<path
													stroke-linecap="round"
													stroke-linejoin="round"
													stroke-width="2"
													d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z"
												/>
											</svg>
										{:else if restriction.type === 'Régime'}
											<svg
												class="h-5 w-5 text-orange-400"
												viewBox="0 0 24 24"
												fill="none"
												stroke="currentColor"
											>
												<path
													stroke-linecap="round"
													stroke-linejoin="round"
													stroke-width="2"
													d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"
												/>
											</svg>
										{/if}
										<div>
											<p
												class="text-sm font-medium {restriction.type === 'Allergie'
													? 'text-red-400'
													: restriction.type === 'Intolérance'
														? 'text-pink-400'
														: restriction.type === 'Régime'
															? 'text-orange-400'
															: 'text-blue-400'}"
											>
												{restriction.type}
											</p>
											<p class="font-medium text-gray-100">{restriction.restriction}</p>
										</div>
									</div>
									{#if restriction.details}
										<p class="mt-1 text-sm text-gray-300">{restriction.details}</p>
									{/if}
								</div>
							{/each}
						{/if}
					</div>
				</div>
			</div>
		</div>
	</div>
</div>
