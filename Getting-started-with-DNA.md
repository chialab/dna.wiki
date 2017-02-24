# Getting started with DNA

## Installation

The DNA project is composed by a pattern library (built on the top of [Custom Elements v1 specs](https://www.w3.org/TR/custom-elements/)) and a custom implementation. The pattern library, alias [`@dnajs/core`](https://www.npmjs.com/package/@dnajs/core), defines mixins and helpers for components creation and initialization. You can directly use this package if you want to manage yourself the component life cycle, but a set of ready-to-use implementation is provided too.

> Well written DNA components can switch the implementation library for fast and good interoperability. ❤️

Official implementations of the DNA pattern library are:

### [Custom Elements v1](https://www.npmjs.com/package/@dnajs/custom-elements-v1)

[![NPM](https://img.shields.io/npm/v/@dnajs/custom-elements-v1.svg)](https://www.npmjs.com/package/@dnajs/custom-elements-v1)

```sh
npm install @dnajs/custom-elements-v1
```
**CDN**
```html
<script src="https://unpkg.com/@dnajs/custom-elements-v1@latest/dist/dna-custom-elements-v1.js"></script>
```

Simply define DNA components as Custom Elements and let the browser to handle components life cycle. This is the easiest way to get started with DNA, but browser support is still not complete, unless you are using a polyfill. Components are fully compatible with Polymer 2 components or any other CE implementation.

#### [Custom Elements v0](https://www.npmjs.com/package/@dnajs/custom-elements-v0)

[![NPM](https://img.shields.io/npm/v/@dnajs/custom-elements-v0.svg)](https://www.npmjs.com/package/@dnajs/custom-elements-v0)

```sh
npm install @dnajs/custom-elements-v0
```
**CDN**
```html
<script src="https://unpkg.com/@dnajs/custom-elements-v0@latest/dist/dna-custom-elements-v0.js"></script>
```

Similar to the v1 implementation, but with Custom Elements v0 specs support.

### [Incremental DOM](https://www.npmjs.com/package/@dnajs/idom)

[![NPM](https://img.shields.io/npm/v/@dnajs/idom.svg)](https://www.npmjs.com/package/@dnajs/idom)

```sh
npm install @dnajs/idom
```
**CDN**
```html
<script src="https://unpkg.com/@dnajs/idom@latest/dist/dna-idom.js"></script>
```

This package uses [Incremental DOM library](https://github.com/google/incremental-dom) api and notifications to trigger component life cycle, so every component set up by an IDOM patch works as well the native Custom Element implementation, but without requiring a polyfill and with a large browser support. IDOM can really speed up your component rendering too if used  for templating thanks to its fast DOM diffing algorithm.

### [React](https://www.npmjs.com/package/@dnajs/react)

[![NPM](https://img.shields.io/npm/v/@dnajs/react.svg)](https://www.npmjs.com/package/@dnajs/react)

```sh
npm install @dnajs/react
```
**CDN**
```html
<script src="https://unpkg.com/@dnajs/react@latest/dist/dna-react.js"></script>
```

You can also use DNA components in your [React](https://facebook.github.io/react/) application thanks to this package, which provides an adapter for React components.

## Import and usage

In order to build components with DNA, you have to import the library, create the component class and then define the component.

#### ES6 Modules
```js
import { BaseComponent, define, ... } from '@dnajs/idom';
```

#### CJS Modules
```js
const BaseComponent = require('@dnajs/idom/dist/dna-idom.js').BaseComponent;
const define = require('@dnajs/idom/dist/dna-idom.js').define;
```

#### CDN

Use the global `DNA` namespace.
```js
const BaseComponent = DNA.BaseComponent;
const define = DNA.define;
```

#### Create component class
```js
class SampleComponent extends BaseComponent {
    ...
}
```

#### Define a component
```js
define('sample-component', SampleComponent);
```