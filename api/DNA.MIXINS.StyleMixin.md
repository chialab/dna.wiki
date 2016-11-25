## [DNA](DNA.md)[..MIXINS](DNA.MIXINS.md)StyleMixin

Simple Custom Component with css style handling using the `css` property.
    













**Source:**

> [src/mixins/style-component.js](src_mixins_style-component.js.md), [line 4](src_mixins_style-component.js.md#line4)




  ### Examples

// my-component.js
import { BaseComponent } from '@dnajs/core';
export class MyComponent extends BaseComponent {
  get css() {
    return '.my-component p { color: red; }'
  }
}

// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var element = new MyComponent();
var p = document.createElement('p');
p.innerText = 'Paragraph';
element.appendChild(p); // text inside `p` gets the red color