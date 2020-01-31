# Helpers

The DNA module exports a set of useful methods too. Sometimes those methods are based on Custom Elements specification, others they are internally used helpers with a completly custom logic.

## get

Like the [`CustomElementRegistry.get`](https://developer.mozilla.org/en-US/docs/Web/API/CustomElementRegistry/get) method, it returns the Component constructor defined for a given tag:

```ts
import { Component, define, get } from '@chialab/dna';

class XElement extends Component {}

define('x-element', XElement);

get('x-element') // -> XElement
```

## whenDefined

Like the [`CustomElementRegistry.whenDefined`](https://developer.mozilla.org/en-US/docs/Web/API/CustomElementRegistry/whenDefined) method, it returns a Promise that resolves once a Component has been defined with the name:

```ts
import { whenDefined } from '@chialab/dna';

import('./x-element.js');

whenDefined('x-element')
    .then(() => {
        // -> The x-element has been defined
    });
```

## upgrade

Like the [`CustomElementRegistry.upgrade`](https://developer.mozilla.org/en-US/docs/Web/API/CustomElementRegistry/upgrade) method, it is used to upgrade nodes that had been created before element definition:

```ts
import { Component, DOM, define, upgrade } from '@chialab/dna';

class XElement extends Component {}

const element = DOM.createElement('x-element');
console.log(Object.getPrototypeOf(element));
// -> HTMLElement

define('x-element', XElement);
upgrade(element);
console.log(Object.getPrototypeOf(element));
// -> XElement
```

All children and descendants of the passed element will be upgraded too, so `upgrade` can be used for tag re-hydration after a server side rendering:

```ts
import { upgrade } from '@chialab/dna';

document.addEventListener('DOMContentLoaded', (event) => {
    upgrade(document.body);
});
```

## mixin

This function extends a natuve `HTMLElement` constructor with all DNA Component capabilities. This is useful, in combination with [`DOM.get`](./manipulating-the-dom#native-elements), to extend native constructors instead of using the default `Component` class:

```ts
import { mixin, DOM } from '@chialab/dna';

// get the native HTMLAnchorElement constructor for <a> elements.
const AnchorElement = DOM.get('HTMLAnchorElement');

// mix DNA features with the base class
export class AnchorComponent extends mixin(AnchorElement) {
    ...
}

// the component inherit the HTMLAnchorElement's href behavior
const a = new AnchorComponent();
a.setAttribute('href', '/demo');
console.log(a.href);
// -> https://my.domain/demo
```

## css

The `css` helper is a method internally used by DNA convert a CSS string into its scoped Shadow DOM version. This can be used to add extra manipulation to the CSS string:

```ts
import { Component, html, css, define } from '@chialab/dna';

const data = css('my-element', 'h1 { color: red; }')
        .replace(/red/g, 'blue');

export class MyElement extends Component {
    // do NOT add the `scoped` attribute to the style element
    render() {
        return html`<style>${data}</style>`;
    }
}

define('my-element', MyElement);
```

## compile

The `compile` helper compiles an expression into an [InterpolationFunction](./API#InterpolationFunction), a function which interpolates data using its context. It is internally used to provide interpolation to a template generated from `<template>` element.

```ts
import { compile } from '@chialab/dna';

const fn = compile(`Hello, my name is {{firstName.toUpperCase()}} and I'm {{age * 2}} years old. I was born on {{birthdate.toLocaleDateString()}}`);

console.log(fn.call({
    name: 'Alan',
    age: 20,
    birthdate: new Date('05/05/1993'),
}))
// -> Hello, my name is Alan and I'm 40 years old. I was born on 05/05/1993.
```

<aside class="note">

Since the `compile` method generates a function which evaluate any script inside the interpolation symbols, you must make sure it is safe code. Furthemore, interpolated scripts will not be transpiled by Babel or any other transpiler, so any unsupported syntax by the browser will throw a `SyntaxError`.

</aside>