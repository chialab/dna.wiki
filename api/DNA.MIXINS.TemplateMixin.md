## [DNA](DNA)[.MIXINS](DNA.MIXINS).TemplateMixin
Simple Custom Component with template handling using the `template` property.
    













### Example

```js
// my-component.js
import { BaseComponent } from '@dnajs/core';
export class MyComponent extends BaseComponent {
  get template() {
    return `&lt;h1>${this.name}&lt;/h1>`;
  }
  get name() {
    return 'Newton';
  }
}
```
```js
// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var element = new MyComponent();
console.log(element.innerHTML); // logs "&lt;h1>Newton&lt;/h1>"
```



### Methods



#### connectedCallback()



Render the component when connected.




























**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js), [line 35](src_mixins_template-component.js#line35)

---




#### propertyChangedCallback()



Trigger rerender on property changes.




























**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js), [line 47](src_mixins_template-component.js#line47)

---




#### render(tpl)



Update Component child nodes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`tpl` |*`function`*, *`string`* |A template to use instead of `this.template`.|







#### Throws



**Type:** *`TypeError`*
Will throw if the template type is not supported.

    


















**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js), [line 59](src_mixins_template-component.js#line59)

---





**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js), [line 3](src_mixins_template-component.js#line3)