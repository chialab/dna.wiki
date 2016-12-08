## [DNA](DNA.md)[.MIXINS](DNA.MIXINS.md).TemplateMixin
Simple Custom Component with template handling using the `template` property.
    















**Source:**

> [dna-core/src/mixins/template-component.js](dna-core_src_mixins_template-component.js.md), [line 3](dna-core_src_mixins_template-component.js.md#line3)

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

> [dna-core/src/mixins/template-component.js](dna-core_src_mixins_template-component.js.md), [line 35](dna-core_src_mixins_template-component.js.md#line35)


---





#### propertyChangedCallback()



Trigger rerender on property changes.




























**Source:**

> [dna-core/src/mixins/template-component.js](dna-core_src_mixins_template-component.js.md), [line 47](dna-core_src_mixins_template-component.js.md#line47)


---





#### render(tpl)



Update Component child nodes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`tpl` |*`function`*, *`string`*
 |A template to use instead of `this.template`.|







#### Throws



**Type:** *`TypeError`*

Will throw if the template type is not supported.

    


















**Source:**

> [dna-core/src/mixins/template-component.js](dna-core_src_mixins_template-component.js.md), [line 59](dna-core_src_mixins_template-component.js.md#line59)


---