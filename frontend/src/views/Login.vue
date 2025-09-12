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
import { useAuthStore } from "../stores/auth";
import { useRouter } from "vue-router";
const router = useRouter();

const auth = useAuthStore();

const email = ref("");
const password = ref("");
const errorMessage = ref("");

async function handleLogin() {
  const query = `
    mutation($email: String!, $password: String!) {
      login(email: $email, password: $password) {
        token
        user {
          id
          email
        }
      }
    }
  `;

  try {
    const res = await fetch("http://localhost:4567/graphql", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        query,
        variables: {
          email: email.value,
          password: password.value,
        },
      }),
    });

    const data = await res.json();
    console.log("Login response:", data);

    if (data.errors) {
      errorMessage.value = data.errors[0].message;
    } else {
      const { token, user } = data.data.login;
      localStorage.setItem("token", token);
      localStorage.setItem("user", JSON.stringify(user))
      errorMessage.value = "";
      router.push("/posts")
    }
  } catch (err) {
    console.log(err)
    errorMessage.value = "Network error";
  }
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
