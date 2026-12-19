@extends('products.layout')
@section('content')
<div class="flex flex-col sm:flex-row sm:items-end sm:justify-between gap-3">
    <div>
        <p class="eyebrow mb-2">Organize your collection</p>
        <h1 class="page-heading text-3xl sm:text-4xl font-extrabold">Categories</h1>
        <p class="text-sm text-brand-muted mt-2">Group your products to keep your store easy to browse.</p>
    </div>
    <a href="{{ route('categories.create') }}" class="primary-action px-4 py-3 rounded-xl font-extrabold text-sm text-center">+ Add Category</a>
</div>

<div class="surface-card bg-white border overflow-hidden">
    <div class="overflow-x-auto">
        <table class="w-full text-sm">
            <thead class="table-heading uppercase text-xs tracking-wider">
                <tr>
                    <th class="text-left px-5 py-3">Name</th>
                    <th class="text-left px-5 py-3">Products</th>
                    <th class="text-right px-5 py-3">Actions</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-[#edf0e9]">
                @forelse($categories as $category)
                    <tr class="table-row">
                        <td class="px-5 py-4 font-bold text-brand">{{ $category->name }}</td>
                        <td class="px-5 py-4 text-brand-muted">{{ $category->products_count }} items</td>
                        <td class="px-5 py-4">
                            <div class="flex justify-end gap-3">
                                <a href="{{ route('categories.edit', $category) }}" class="text-brand-link font-bold">Edit</a>
                                <form method="POST" action="{{ route('categories.destroy', $category) }}" onsubmit="return confirm('Delete this category and all its products?')">
                                    @csrf @method('DELETE')
                                    <button class="text-brand-danger font-bold">Delete</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                @empty
                    <tr><td colspan="3" class="px-5 py-10 text-center text-brand-muted">No categories yet.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
{{ $categories->links() }}
@endsection
