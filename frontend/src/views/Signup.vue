<template>
  <div class="signup-page">
    <h1>Sign Up</h1>
    <form @submit.prevent="handleSignup">
      <div>
        <label>Name:</label>
        <input v-model="name" type="text" required />
      </div>
      <div>
        <label>Email:</label>
        <input v-model="email" type="email" required />
      </div>
      <div>
        <label>Password:</label>
        <input v-model="password" type="password" required />
      </div>
      <button type="submit">Create Account</button>
    </form>

    <p v-if="errorMessage" style="color:red">{{ errorMessage }}</p>
  </div>
</template>

<script setup>
import { ref } from "vue";
import { useRouter } from "vue-router";
const router = useRouter();

const name = ref("");
const email = ref("");
const password = ref("");
const errorMessage = ref("");

async function handleSignup() {
  const query = `
    mutation($name: String!, $email: String!, $password: String!) {
      signup(name: $name, email: $email, password: $password) {
        token
        user {
          id
          name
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
          name: name.value,
          email: email.value,
          password: password.value,
        },
      }),
    });

    const data = await res.json();
    console.log("Signup response:", data);

    if (data.errors) {
      errorMessage.value = data.errors[0].message;
    } else {
      const { token, user } = data.data.signup;
      localStorage.setItem("token", token);
      console.log("New user created:", user);
      errorMessage.value = "";
      router.push("/login")
    }
  } catch (err) {
    console.log(err)
    errorMessage.value = "Network error";
  }
}
</script>

<style>
.signup-page {
  max-width: 400px;
  margin: 2rem auto;
  padding: 1rem;
  border: 1px solid #ccc;
  border-radius: 6px;
}
.signup-page input {
  width: 90%;
  padding: 0.5rem;
  margin: 0.25rem 0 1rem;
}
</style>
