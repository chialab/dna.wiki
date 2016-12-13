## [DNA](DNA)[.MIXINS](DNA.MIXINS).StyleMixin
Simple Custom Component with css style handling using the `css` property.
    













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

> [src/mixins/style-component.js](src_mixins_style-component.js), [line 111](src_mixins_style-component.js#line111)

---




#### connectedCallback()



Create or update a style element for a component.




























**Source:**

> [src/mixins/style-component.js](src_mixins_style-component.js), [line 124](src_mixins_style-component.js#line124)

---





**Source:**

> [src/mixins/style-component.js](src_mixins_style-component.js), [line 83](src_mixins_style-component.js#line83)