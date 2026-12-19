@extends('products.layout')
@section('content')
<div class="max-w-xl mx-auto">
    <div class="mb-5">
        <p class="eyebrow mb-2">Organize your collection</p>
        <h1 class="page-heading text-3xl font-extrabold">{{ $category->exists ? 'Edit category' : 'Add a category' }}</h1>
    </div>

    <form method="POST" action="{{ $category->exists ? route('categories.update', $category) : route('categories.store') }}"
          class="surface-card bg-white p-5 sm:p-7 border space-y-5 text-sm">
        @csrf
        @if($category->exists) @method('PUT') @endif

        <div>
            <label for="name" class="block font-bold text-brand mb-2">Category name</label>
            <input id="name" name="name" value="{{ old('name', $category->name) }}" required
                   class="field-control border px-3 py-3 w-full"
                   placeholder="For example, Shoes">
        </div>

        <div class="flex gap-2 pt-2">
            <button class="primary-action px-5 py-3 rounded-xl font-extrabold">
                {{ $category->exists ? 'Save changes' : 'Add Category' }}
            </button>
            <a href="{{ route('categories.index') }}" class="border border-[#d7ded4] px-5 py-3 rounded-xl font-bold text-brand">Cancel</a>
        </div>
    </form>
</div>
@endsection
