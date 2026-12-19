@extends('products.layout')
@section('content')
<div class="mb-5">
    <p class="eyebrow mb-2">{{ $product->exists ? 'Keep your listing up to date' : 'Grow your store collection' }}</p>
    <h1 class="page-heading text-3xl font-extrabold">{{ $product->exists ? 'Edit product' : 'Add a product' }}</h1>
</div>

<form method="POST" enctype="multipart/form-data"
      action="{{ $product->exists ? route('products.update', $product) : route('products.store') }}"
      class="surface-card bg-white p-5 sm:p-7 border grid sm:grid-cols-2 gap-5 text-sm">
    @csrf
    @if($product->exists) @method('PUT') @endif

    <div>
        <label class="block font-bold mb-2 text-brand" for="name">Product name</label>
        <input id="name" name="name" value="{{ old('name', $product->name) }}" placeholder="Product Name" required class="field-control border px-3 py-3 w-full">
    </div>
    <div>
        <label class="block font-bold mb-2 text-brand" for="category_id">Category</label>
        <select id="category_id" name="category_id" required class="field-control border px-3 py-3 w-full">
            @forelse($categories as $c)
                <option value="{{ $c->id }}" @selected(old('category_id', $product->category_id) == $c->id)>{{ $c->name }}</option>
            @empty
                <option value="">No categories available</option>
            @endforelse
        </select>
    </div>
    <div>
        <label class="block font-bold mb-2 text-brand" for="price">Price</label>
        <input id="price" type="number" step="0.01" name="price" value="{{ old('price', $product->price) }}" placeholder="0.00" required class="field-control border px-3 py-3 w-full">
    </div>
    <div>
        <label class="block font-bold mb-2 text-brand" for="stock">Stock</label>
        <input id="stock" type="number" name="stock" value="{{ old('stock', $product->stock) }}" placeholder="0" required class="field-control border px-3 py-3 w-full">
    </div>
    @if($product->exists)
        <div class="sm:col-span-2">
            <p class="font-bold mb-2">Current photo</p>
            <img src="{{ asset('storage/'.$product->image) }}" alt="Current photo" class="product-image w-40 h-40 object-cover border">
        </div>
    @endif
    <div class="sm:col-span-2">
        <label class="block font-bold mb-2 text-brand" for="image">{{ $product->exists ? 'Replace photo (optional)' : 'Product photo' }}</label>
        <input id="image" type="file" name="image" accept="image/*" @required(!$product->exists) class="field-control border px-3 py-3 w-full">
    </div>
    <div class="sm:col-span-2">
        <label class="block font-bold mb-2 text-brand" for="description">Description</label>
        <textarea id="description" name="description" rows="5" placeholder="Product Description" required class="field-control border px-3 py-3 w-full resize-y">{{ old('description', $product->description) }}</textarea>
    </div>
    <div class="sm:col-span-2 flex gap-2">
        <button class="primary-action px-5 py-3 rounded-xl font-extrabold">{{ $product->exists ? 'Save changes' : 'Add product' }}</button>
        <a href="{{ route('products.index') }}" class="border border-[#d7ded4] px-5 py-3 rounded-xl font-bold text-brand">Cancel</a>
    </div>
</form>
@endsection
