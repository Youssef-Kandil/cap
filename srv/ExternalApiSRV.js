import axios from "axios";
import cds from "@sap/cds";


// === implementation of the external api service ===
export default cds.service.impl(async function () {


    const { ExternalAPI } = this.entities;

    this.on('READ', ExternalAPI, async (req) => {
        try {
            // jsonplaceholder is being blocked by your network (ECONNRESET error)
            // Using a working alternative API (dummyjson)
            const response = await axios.get('https://dummyjson.com/posts');
            // dummyjson returns { posts: [...] }, so we return the posts array
            return response.data.posts;
        } catch (error) {
            req.error(500, error.message);
        }
    });
});

