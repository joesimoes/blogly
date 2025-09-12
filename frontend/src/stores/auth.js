import { defineStore } from "pinia"
import { useRouter } from "vue-router"

import { ref } from "vue"

export const useAuthStore = defineStore("auth", () => {
  const user = ref(null)
  const token = ref(localStorage.getItem("token") || null)
  const router = useRouter();

  function setUser(newUser, newToken) {
    user.value = newUser
    token.value = newToken

    if (newToken) {
      localStorage.setItem("token", newToken)
    }
  }

  function logout() {
    user.value = null
    token.value = null
    localStorage.removeItem("token")
    router.push("/login")
  }

  return { user, token, setUser, logout }
})
