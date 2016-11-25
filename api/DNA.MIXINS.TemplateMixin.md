## [DNA](DNA.md)[..MIXINS](DNA.MIXINS.md)TemplateMixin

Simple Custom Component with template handling using the `template` property.
    













**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js.md), [line 3](src_mixins_template-component.js.md#line3)




  ### Examples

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

// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var element = new MyComponent();
console.log(element.innerHTML); // logs "&lt;h1>Newton&lt;/h1>"

    
  


### Methods



#### connectedCallback()



Render the component when connected.



















**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js.md), [line 52](src_mixins_template-component.js.md#line52)











---




#### constructor()



Attach properties observers in order to update children.



















**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js.md), [line 32](src_mixins_template-component.js.md#line32)











---




#### render(tpl)



Update Component child nodes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`tpl` |*function*, *string* |A template to use instead of `this.template`.|
















**Source:**

> [src/mixins/template-component.js](src_mixins_template-component.js.md), [line 64](src_mixins_template-component.js.md#line64)









#### Throws



**Type:** *TypeError*
Will throw if the template type is not supported.

    


---