import { createRouter, createWebHistory } from 'vue-router'
import Login from "../views/Login.vue"
import Signup from "../views/Signup.vue"
import Posts from "../views/Posts.vue"
import Post from "../views/Post.vue"

const routes = [
  { path: "/", redirect: "/login" },
  { path: "/login", name: "Login", component: Login },
  { path: "/signup", name: "Signup", component: Signup },
  { path: "/posts", name: "Posts", component: Posts, meta: { requiresAuth: true} },
  { path: "/posts/:id", name: "Post", component: Post, meta: { requiresAuth: true}, props: true },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
})

router.beforeEach((to, from, next) => {
  const isLoggedIn = !!localStorage.getItem("token")
  if (to.meta.requiresAuth && !isLoggedIn) {
    next("/login")
  } else {
    next()
  }
})

export default router;
