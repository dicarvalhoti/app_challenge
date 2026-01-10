# App Challenge – Tasks Sync

Aplicação Rails desenvolvida como desafio técnico para demonstrar consumo de API externa, atualização de dados no backend e atualização da interface **sem reload**, utilizando **Stimulus**, **ViewComponent**, **Flowbite** e **Pagy**.

---

## ✨ Funcionalidades

- Listagem de Tasks 
- Botão global **“Sincronizar usuário”** (fora da tabela)
- Consumo de API externa (`jsonplaceholder.typicode.com`)
- Atualização dos dados das tasks no backend
- Atualização da tabela no frontend via **Stimulus**, sem reload
- Interface estilizada com **Flowbite**
- Ícones SVG inline com **rails_heroicon**

---

## 🧱 Stack utilizada

- Ruby on Rails 8.1.2
- ViewComponent
- Stimulus (Hotwire)
- Tailwind CSS + Flowbite
- Heroicons (`rails_heroicon`)
- esbuild
- Propshaft

---

## 📦 Modelo

### Task

| Campo | Tipo |
|------|------|
| title | string |
| completed | boolean |
| external_user_name | string |
| external_company | string |
| external_city | string |

---

## 🚀 Como rodar o projeto localmente

### Pré-requisitos

- Ruby 3.x
- Node.js (>= 18)
- Yarn
- SQLite (ou outro banco configurado)

---

### 1️⃣ Clone o repositório

```bash
git clone https://github.com/seu-usuario/app-challenge.git
cd app-challenge
```

```bash
bundle install
yarn install
bin/rails db:create db:migrate
bin/dev
```
http://localhost:3000/tasks
