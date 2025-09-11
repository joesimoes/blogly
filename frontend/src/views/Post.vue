<template>
  <div v-if="notification" class="notification is-primary">
    {{ notification }}
  </div>

  <div class="container">
    <div class="box">
      <h1 class="title">{{ post.title }}</h1>
      <p class="body">{{ post.body }}</p>
      <router-link to="/posts" class="button is-light mt-4">Back to all posts</router-link>
    </div>
  </div>
</template>

<script setup>
  import { ref, onMounted, onBeforeUnmount } from "vue"
  import { useRoute } from "vue-router"

  const route = useRoute()
  const post = ref({ title: "", body: "" })
  const notification = ref("")
  let ws

  const fetchPost = async () => {
    const query = `
      query($id: ID!) {
        post(id: $id) {
          title
          body
        }
      }
    `
    const res = await fetch("http://localhost:4567/graphql", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ query, variables: { id: route.params.id } }),
    })

    const data = await res.json()
    post.value = data.data.post
  }

  onMounted(() => {
    fetchPost()

    ws = new WebSocket("ws://localhost:4567/ws")
    ws.onopen = () => console.log("WebSocket connected")
    ws.onmessage = (event) => {
      const newPost = JSON.parse(event.data)

      notification.value = `${newPost.user.name} just added a new post!`
      setTimeout(() => (notification.value = ""), 5000)
    }
  })

  onBeforeUnmount(() => {
    if (ws) ws.close()
  })
</script>
<style scoped>
.notification {
  position: fixed;
  top: 1rem;
  right: 1rem;
  z-index: 1000;
}
</style>
