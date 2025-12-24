import React from 'react';
import { createRoot } from 'react-dom/client';
import { make as TestApp } from './_build/default/test/output/test/TestApp.js';

const root = createRoot(document.getElementById('root'));
root.render(React.createElement(TestApp, {}));
