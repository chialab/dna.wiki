# Templates

Templates are the main part of a Component definition since they are used to render the Component's state as well as instantiate and update child elements. Furthemore, templates can be used also outside the Component definition in order to split and reuse partials.

DNA's templates are functions that returns HyperFunctions which generate or update DOM nodes. They can be defined directly as HyperFunction (using the `h` helper), via JSX transpilation, via template strings (both runtime and transpilation) or with `<template>` nodes (runtime only). Anyway, each of this solutions internally uses the `h` helper so they are 100% equivalent.

### interpolation

#### Text interpolation

```ts
get template() {
    return html`<span>${this.firstName} ${this.lastName}</span>`;
}
```

<details>
<summary>JSX</summary>
<div>

```ts
get template() {
    return <span>{this.firstName} {this.lastName}</span>;
}
```

</div>
</details>

<details>
<summary>Template tag</summary>
<div>

```html
<template>
    <span>{firstName} {lastName}</span>
</template>
```

</div>
</details>

<details>
<summary>Hyper</summary>
<div>

```ts
get template() {
    return h('span', null, this.firstName, ' ', this.lastName);
}
```
</div>
</details>

#### Attribute interpolation

```ts
get template() {
    return html`<input name=${this.name} disabled=${this.disabled} required />`;
}
```

<details>
<summary>JSX</summary>
<div>

```ts
get template() {
    return <input name={this.name} disabled={this.disabled} required />;
}
```

</div>
</details>

<details>
<summary>Template tag</summary>
<div>

```html
<template>
    <input name={name} disabled={disabled} required />
</template>
```

</div>
</details>

<details>
<summary>Hyper</summary>
<div>


```ts
get template() {
    return h('input', { name: this.name, disabled: this.disabled, required: true });
}
```
</div>
</details>

### loops

[TODO]

### conditionals

[TODO]

### async/await

[TODO]

## Shadow DOM

[TODO]

## How it works?

Instead of using a VirtualDOM implementation, DNA uses an in-place DOM diffing algorithm to check which nodes are to update, create or remove, in order to increase performance while consuming less memory. Also, since the `h` helper generates a Hyper function which is invoked only during the render-cycle, DNA avoids useless nodes instantion.

[TODO]
