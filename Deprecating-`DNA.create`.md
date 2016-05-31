`DNA.create` is an useful method for DNA components creation which handles auto prototype inheritance from `DNABaseComponent`, but the future of javascript is ES6 with native class support, so this method will be dismissed in a short.

If you still need support for browsers which not support ES6, you would use [Chialab/es6-classes](https://github.com/Chialab/es6-classes) to emulate class inheritance:

```js
function Component() {};

Classes.inherit(Component, DNA.DNABaseComponent);
Classes.define(Component, { /* prototype */ }, { /* static */ });

DNA.register('my-component', {
  prototype: Component,
});
```