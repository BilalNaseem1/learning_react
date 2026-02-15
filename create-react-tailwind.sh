#!/bin/bash

APP_NAME=${1:-my-app}

echo $APP_NAME | npm create vite@latest $APP_NAME -- --template react --yes

cd $APP_NAME || exit

npm install
npm install -D tailwindcss @tailwindcss/vite

cat > vite.config.js << 'EOF'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'

export default defineConfig({
  plugins: [
    react(),
    tailwindcss(),
  ],
})
EOF

cat > src/index.css << 'EOF'
@import "tailwindcss";
EOF

cat > src/App.jsx << 'EOF'
function App() {
  return (
    <div className="text-3xl">
      Hello world!
    </div>
  )
}
export default App
EOF

echo "✅ Done! Run: cd $APP_NAME && npm run dev"