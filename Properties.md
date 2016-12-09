Properties are source of truth for component state. They differ from DOM `attributes` because can accept any sort of object (not only strings or numbers) and let DNA to achieve the abstraction it requires for interoperability.

But defining class properties as getters and setters can be redundant just without implementing validation and observers, that are two primary features for building great components.

With the `prop` helper and `PropertiesMixin`, DNA can set up a strong property system: during the initialization it will search for `properties` member in all the prototype chain (so you can inherit properties from super classes or other mixins) and define instance's getters and setters through the `prop` helper.
```js
import { prop, BaseComponent } from '@dnajs/core';

export class MyComponent extend BaseComponent {
    get properties() {
        return {
             firstName: String,
             lastName: prop.STRING,
             age: prop.NUMBER.validate(n => n > 0),
             children: prop.ARRAY.default([]),
             married: prop.BOOLEAN.attribute(),
             role: prop.STRING.default('visitor').observe('onRoleChanged'),
        };
    }

    get fullname() {
        return `${this.firstName} ${this.lastName}`;
    }

    onRoleChanged() {
        //
    }
}
```