<template>
  <div>
    <nav class="navbar p-3">
      <div class="navbar-brand">
        <h1 class="title is-4">Blogly</h1>
      </div>
      <div v-if="auth.user" class="navbar-end">
        <span class="navbar-item">
          Logged in as {{ auth.user.email }}
        </span>
        <a class="navbar-item" @click="auth.logout">
          Logout
        </a>
      </div>
    </nav>

    <main>
      <router-view />
    </main>
  </div>
</template>

<script setup>
  import { useAuthStore } from "./stores/auth"
  import { ref, onMounted } from "vue"
  import { useRouter } from "vue-router";
  const router = useRouter();
  const auth = useAuthStore();

  const currentUser = ref(null)

  onMounted(() => {
    const storedUser = localStorage.getItem("user")
    if (storedUser) {
      currentUser.value = JSON.parse(storedUser)
    }
  })
</script>
