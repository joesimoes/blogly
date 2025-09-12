<template>
  <div>
    <nav class="navbar p-3">
      <div class="navbar-brand">
        <h1 class="title is-4">Blogly</h1>
      </div>
      <div class="navbar-end">
        <span v-if="currentUser" class="navbar-item">
          Logged in as {{ currentUser.email }} 
        </span>
        <a v-if="currentUser" class="navbar-item" @click="logout">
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
  import { ref, onMounted } from "vue"
  import { useRouter } from "vue-router";
  const router = useRouter();

  const currentUser = ref(null)

  onMounted(() => {
    const storedUser = localStorage.getItem("user")
    if (storedUser) {
      currentUser.value = JSON.parse(storedUser)
    }
  })

  function logout() {
    localStorage.removeItem("token")
    localStorage.removeItem("user")
    currentUser.value = null
    router.push("/login")
  }
</script>
