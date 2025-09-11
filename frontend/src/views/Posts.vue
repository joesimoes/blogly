<template>
  <div class="posts-page container">
    <h1 class="page-title title has-text-centered">Blogly</h1>

    <div v-if="notification" class="notification is-primary">
      {{ notification }}
    </div>

    <form class="create-form box" @submit.prevent="createPost">
      <div class="field">
        <label class="label">Title</label>
        <div class="control">
          <input v-model="title" type="text" class="input" placeholder="Title" required />
        </div>
      </div>

      <div class="field">
        <label class="label">Body</label>
        <div class="control">
          <textarea v-model="body" class="textarea" placeholder="Body" required></textarea>
        </div>
      </div>

      <div class="control">
        <button type="submit" class="btn button is-primary">Create Post</button>
      </div>
    </form>


    <ul class="post-list">
      <li v-for="post in posts" :key="post.id" class="mb-4">
        <router-link :to="`/posts/${post.id}`" class="box post-link is-block">
          <span class="title is-5">{{ post.title }}</span>
          <span class="post-author is-size-7 has-text-grey is-pulled-right">
            written by {{ post.user?.name || "Unknown" }}
          </span>
        </router-link>
      </li>
    </ul>
  </div>
</template>

<script setup>
  import { ref, onMounted, onBeforeUnmount } from "vue"

  const posts = ref([])
  const title = ref("")
  const body = ref("")
  const notification = ref("")
  let ws

  const fetchPosts = async () => {
    const query = `query { posts {
                              id
                              title
                              user {
                                id
                                email
                                name
                              }
                            }
                          }`
    const res = await fetch("http://localhost:4567/graphql", {
      method: "POST",
      headers: { 
        "Content-Type": "application/json", 
        Authorization: `Bearer ${localStorage.getItem("token")}` 
      },
      body: JSON.stringify({ query }),
    })
    console.log(res)
    const data = await res.json()
    posts.value = data.data.posts
    console.log(data.data.posts)
  }

  const createPost = async () => {
    const mutation = `
      mutation($title: String!, $body: String!) {
        createPost(title: $title, body: $body) {
          id
          title
          user {
            id
            name
          }
        }
      }
    `
    const res = await fetch("http://localhost:4567/graphql", {
      method: "POST",
      headers: { 
        "Content-Type": "application/json",
        Authorization: `Bearer ${localStorage.getItem("token")}` 
      },
      body: JSON.stringify({ query: mutation, variables: { title: title.value, body: body.value } }),
    })
    const data = await res.json()
    if (data.data?.createPost) {
      title.value = ""
      body.value = ""
    }
  }

  onMounted(() => {
    fetchPosts()

    ws = new WebSocket("ws://localhost:4567/ws")
    ws.onopen = () => console.log("WebSocket connected")
    ws.onmessage = (event) => {
      const newPost = JSON.parse(event.data)

      posts.value.unshift(newPost)
      notification.value = `${newPost.user.name} just added a new post!`
      setTimeout(() => (notification.value = ""), 5000)
    }
  })

  onBeforeUnmount(() => {
    if (ws) ws.close()
  })
</script>
<style scoped>
.post-link:hover {
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.05);
}

.notification {
  position: fixed;
  top: 1rem;
  right: 1rem;
  z-index: 1000;
}
</style>
