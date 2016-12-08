## [DNA](DNA.md)[.MIXINS](DNA.MIXINS.md).StyleMixin
Simple Custom Component with css style handling using the `css` property.
    















**Source:**

> [dna-core/src/mixins/style-component.js](dna-core_src_mixins_style-component.js.md), [line 83](dna-core_src_mixins_style-component.js.md#line83)

### Example

```js
// my-component.js
import { BaseComponent } from '@dnajs/core';
export class MyComponent extends BaseComponent {
  get css() {
    return 'p { color: red; }'
  }
}
```
```js
// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var element = new MyComponent();
var p = document.createElement('p');
p.innerText = 'Paragraph';
element.appendChild(p); // text inside `p` gets the red color
```



### Methods



#### constructor()



Inherit all css properties.




























**Source:**

> [dna-core/src/mixins/style-component.js](dna-core_src_mixins_style-component.js.md), [line 111](dna-core_src_mixins_style-component.js.md#line111)


---





#### connectedCallback()



Create or update a style element for a component.




























**Source:**

> [dna-core/src/mixins/style-component.js](dna-core_src_mixins_style-component.js.md), [line 124](dna-core_src_mixins_style-component.js.md#line124)


---