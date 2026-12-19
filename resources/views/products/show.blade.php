@extends('products.layout')
@section('title', $product->name)
@section('content')
<div class="surface-card bg-white border p-5 sm:p-8 grid md:grid-cols-2 gap-8">
    <img src="{{ asset('storage/'.$product->image) }}" alt="{{ $product->name }}" class="product-image w-full h-full max-h-[520px] object-cover">
    <div class="space-y-3">
        <p class="eyebrow">{{ $product->category->name }}</p>
        <h1 class="page-heading text-3xl sm:text-4xl font-extrabold">{{ $product->name }}</h1>
        <p class="text-2xl font-extrabold text-brand">₱{{ number_format($product->price, 2) }}</p>
        <p class="inline-flex bg-[#edf3e6] text-[#456b4b] px-3 py-1.5 rounded-full text-sm font-bold">Stock: {{ $product->stock }}</p>
        <div class="border-t border-[#edf0e9] pt-5 mt-5">
            <p class="text-brand-muted leading-7">{{ $product->description }}</p>
        </div>
        <div class="flex items-center gap-3 pt-3">
            <a href="{{ route('products.edit', $product) }}" class="primary-action px-5 py-3 rounded-xl font-extrabold">Edit product</a>
            <a href="{{ route('products.index') }}" class="font-bold text-brand-link">Back to products</a>
        </div>
    </div>
</div>
@endsection
