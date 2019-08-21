# Templates

Templates are the main part of a Component definition because they are used to render the Component's state as well as instantiate and update child elements. Furthemore, templates can be used also outside the Component definition in order to split and reuse partials.

During a render cycle, DNA uses an in-place DOM diffing algorithm to check which nodes are to update, create or remove. In order to efficiently compare DOM nodes, templates cannot be raw HTML strings. They need to be modeled through the [`h`](./API#h) helper, a method which is used to describe elements and texts:

```ts
h('ul', { 'class': 'list' },
    h('li', { 'class': 'listitem' }, 'Item 1'),
    h('li', { 'class': 'listitem' }, 'Item 2'),
    h('li', { 'class': 'listitem' }, 'Item 3')
);
```

<aside class="note">
Are you familiar with JSX? Yes, DNA templates are 100% compaitible with JSX transpiled output.
</aside>

Unless you are using JSX, writing and manteining templates like the example above can be pain. Since a computational performance problem should not be a problem for a components author, DNA template can be created using template strings or `<template>` nodes interpolation. Anyway, each of this solutions internally uses the `h` helper so they are 100% equivalent.

### Text interpolation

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

### Attribute interpolation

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
