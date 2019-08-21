# Templates

Templates are the main part of a Component definition because they are used to render the Component's state as well as instantiate and update child elements. Furthemore, templates can be used also outside the Component definition in order to split and reuse partials.

During a render cycle, DNA uses an in-place DOM diffing algorithm to check which nodes are to update, create or remove. In order to efficiently compare DOM nodes, templates cannot be plain HTML strings. They need to be modeled through the [`h`](./API#h) helper, a method which is used to describe elements and texts:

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

## Interpolation rules

When interpolating an expression, the following rules (based on the type of the result and context) are applied:

| Type | Content | Attribute |
| ---- | ---- | --------- |
| `string` | Added/updated as Text node | Added as value |
| `number` | Added/updated as Text node | Added as value |
| `object` | Added/updated as Text node | Added as value |
| `boolean` | / | Add/remove attribute |
| `null` | / | Remove attribute |
| `undefined` | / | Remove attribute |
| `array` | Add iterated content | `.toString()` as value |
| `object` | `.toString()` as Text node | `.toString()` as value |

### Content interpolation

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
<summary>Raw</summary>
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
<summary>Raw</summary>
<div>


```ts
get template() {
    return h('input', { name: this.name, disabled: this.disabled, required: true });
}
```
</div>
</details>

### Loops

When using loops it is necessary to keep in mind the [interpolation rules](#interpolation-rules): in order to correctly render a table or a list of data, we need to interpolate an array of templates:

```ts
get template() {
    return html`<ul>
        ${this.items.map((item, index) => html`<li>${index}. ${item}</li>`)}
    </ul>`;
}
```

<details>
<summary>JSX</summary>
<div>

```ts
get template() {
    return <ul>
        {this.items.map((item, index) => <li>{index}. {item}</li>)}
    </ul>;
}
```

</div>
</details>

<details>
<summary>Template tag</summary>
<div>

```html
<template>
    <ul>
        <template repeat={items} item="item" key="index">
            <li>{index}. {item}</li>
        </template>
    </ul>
</template>
```

</div>
</details>

<details>
<summary>Raw</summary>
<div>


```ts
get template() {
    return h('ul', null, this.items.map((item, index) => 
        h('li', null, index, '. ', item)
    ));
}
```
</div>
</details>

### Conditionals

You can create conditional interpolations based on a boolean value using ternary operator or logical expression which results in a template or any other value:

```ts
get template() {
    return html`
        ${this.avatar && html`<img src=${this.avatar} />`}
        <h1>${this.title || 'Untitled'}</h1>
        ${this.members.length ?
            html`${this.members.length} members` :
            'No members'
        }
    `;
}
```

<details>
<summary>JSX</summary>
<div>

```ts
get template() {
    return <>
        {this.avatar && <img src={this.avatar} />}
        <h1>{this.title || 'Untitled'}</h1>
        {this.members.length ?
            `${this.members.length} members` :
            'No members'
        }
    </>;
}
```

</div>
</details>

<details>
<summary>Template tag</summary>
<div>

```html
<template>
    <ul>
        <template if={avatar}>
            <img src={avatar} />
        </template>
        <h1>{title || 'Untitled'}</h1>
        <template if={members.length}>
            {members.length} members
        </template>
        <template if={!members.length}>
            No members
        </template>
    </ul>
</template>
```

</div>
</details>

<details>
<summary>Raw</summary>
<div>


```ts
get template() {
    return h(Fragment, null,
        this.avatar && h('img', { 'src': this.avatar }),
        h('h1', null, this.title || 'Untitled'),
        this.members.length ?
            `${this.members.length} members` :
            'No members'
    );
}
```
</div>
</details>

### async/await

[TODO]

## Shadow DOM

[TODO]
 