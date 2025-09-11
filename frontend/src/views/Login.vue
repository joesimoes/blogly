<template>
  <div class="login-page">
    <h1>Login</h1>
    <form @submit.prevent="handleLogin">
      <div>
        <label>Email:</label>
        <input v-model="email" type="email" required />
      </div>
      <div>
        <label>Password:</label>
        <input v-model="password" type="password" required />
      </div>
      <button type="submit">Login</button>
    </form>

    <p v-if="errorMessage" style="color:red">{{ errorMessage }}</p>
  </div>
</template>

<script setup>
import { ref } from "vue";
import { useAuthStore } from "../stores/auth"

const auth = useAuthStore();

const email = ref("");
const password = ref("");
const errorMessage = ref("");

function handleLogin() {
  const fakeToken = "jwt-token-placeholder";
  auth.setToken(fakeToken);
  auth.setUser({ email: email.value })

  console.log("Token stored in Pinia:", auth.token)
  console.log("User stored in Pinia:", auth.user)
}
</script>

<style>
.login-page {
  font-family: Arial, Helvetica, sans-serif;
  max-width: 400px;
  margin: 2rem auto;
  padding: 1rem;
  border: 1px solid #ccc;
  border-radius: 6px;
}
.login-page input {
  width: 90%;
  padding: 0.5rem;
  margin: 0.5rem;
}
</style>
