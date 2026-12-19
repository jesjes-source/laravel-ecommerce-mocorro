<div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
    @forelse($products as $product)
        <article class="product-card bg-white border p-3.5 text-sm">
            <a href="{{ route('products.show', $product) }}" class="block">
                <img src="{{ asset('storage/'.$product->image) }}" alt="{{ $product->name }}" class="product-image w-full h-48 object-cover">
                <p class="font-bold text-base text-brand mt-3 truncate">{{ $product->name }}</p>
            </a>
            <p class="text-brand-muted mt-1">{{ $product->category->name }}</p>
            <div class="flex items-center justify-between mt-2">
                <p class="font-extrabold text-brand">₱{{ number_format($product->price, 2) }}</p>
                <p class="text-xs font-semibold {{ $product->stock > 0 ? 'text-emerald-700' : 'text-brand-danger' }}">Stock: {{ $product->stock }}</p>
            </div>
            <div class="flex items-center gap-3 mt-3 pt-3 border-t border-[#edf0e9]">
                <a href="{{ route('products.edit', $product) }}" class="text-brand-link font-bold">Edit</a>
                <form method="POST" action="{{ route('products.destroy', $product) }}" class="ml-auto" onsubmit="return confirm('Delete this product?')">
                    @csrf @method('DELETE')
                    <button class="text-brand-danger font-bold">Delete</button>
                </form>
            </div>
        </article>
    @empty
        <div class="col-span-full surface-card bg-white border text-center px-6 py-14">
            <p class="text-3xl mb-3">No matches yet</p>
            <p class="text-brand-muted">Try another product name or category.</p>
        </div>
    @endforelse
</div>
{{ $products->links() }}
