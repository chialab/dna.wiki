Custom Element specifications define, as well as the `constructor` behavior, three life cycle callbacks for components: `connectedCallback`, `disconnectedCallback` and `attributeChangedCallback`.

### `constructor`

As well as any other Class, the `constructor` is the initialization method for a component. It can handle instance properties and events, but it should not manipulate the DOM, so no rendering or attribute changes can be done during initialization. It just set up the component.

### `connectedCallback`

Fires when the component has been appended to the any DOM tree. At this point, it can updated some custom attributes, interact with other elements and, most important, rendered for the first time.

### `disconnectedCallback`

Fires when the component has been detached from a DOM tree. It could mean that it has been moved to a different position (the `connectCallback` will fire again then) or definitively
 removed. Because of no general `destroyed` callback is provided, it is a good practice to treat this callback for listener remotion or generic cleaning operation.

### `attributeChangedCallback`

Fires when a component DOM attribute changes. This is a very useful callback for setting initial values or trigger changes from an upper scope. It is where you can control the state of your component.

## Extra callbacks

All DNA implementation are exporting a [`BaseComponent`](DNA.BaseComponent) which implements the [`PropertiesMixin`](DNA.MIXINS.PropertiesMixin). This particular mixin let you to control component properties with type checking, observers, auto update on `attributeChangedCallback` and more. In addition, it also triggers the custom `propertyChangedCallback` when a component property has been updated.
