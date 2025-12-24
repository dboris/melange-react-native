import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import path from 'path';

const melangeOutput = path.resolve(__dirname, '_build/default/test/output/node_modules');

export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      'react-native': 'react-native-web',
      'melange-react-native': path.join(melangeOutput, 'melange-react-native'),
      'melange.js': path.join(melangeOutput, 'melange.js'),
      'melange': path.join(melangeOutput, 'melange'),
    },
  },
  optimizeDeps: {
    // Don't pre-bundle melange modules - they're already ES6
    exclude: ['melange-react-native', 'melange.js', 'melange'],
  },
  build: {
    outDir: 'dist',
  },
});
