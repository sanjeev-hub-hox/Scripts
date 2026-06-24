const axios = require("axios");

const BASE_URL = "https://marketing-be-hubbleorion.hubblehox.com/marketing/enquiry/admission-approvel";

// 🔴 Replace with your valid token (keep it secure)
const TOKEN = "eyJhbGciOiJSUzI1NiIsInR5cCIgOiAiSldUIiwia2lkIiA6ICJOV01uNDNhNmxPcnU4Y1Z2Nkp5dUdXUUtyYzdIOXVJQnRvaThjUHdYeWhnIn0.eyJleHAiOjE3NzYzMzM2NDEsImlhdCI6MTc3NjMzMTg0MSwianRpIjoiMzk5OTJmNmEtN2M1Mi00NzJiLTkzZTEtYjM0NWYyZTQzZGZmIiwiaXNzIjoiaHR0cHM6Ly9nYXRld2F5LmFtcGVyc2FuZGdyb3VwLmluL3JlYWxtcy9hbXBlcnNhbmQtaW50ZXJuYWwiLCJhdWQiOiJhY2NvdW50Iiwic3ViIjoiOTZlZGVlM2ItMTIxMC00NjZlLTg2MzQtOGQ2OTFmYjAwYjBkIiwidHlwIjoiQmVhcmVyIiwiYXpwIjoiaHViYmxlb3Jpb24tYWRtaW4tcGFuZWwiLCJzZXNzaW9uX3N0YXRlIjoiMzRhMzIxZDEtZjc3Yi00MjUzLWIxY2MtYWQ2YzRmOTFhY2NiIiwiYWNyIjoiMSIsImFsbG93ZWQtb3JpZ2lucyI6WyJodHRwczovL2FkbWluLXBhbmVsLWh1YmJsZW9yaW9uLmh1YmJsZWhveC5jb20iXSwicmVhbG1fYWNjZXNzIjp7InJvbGVzIjpbImRlZmF1bHQtcm9sZXMtYWQtaW50cmVncmF0aW9uLXRlc3QiLCJvZmZsaW5lX2FjY2VzcyIsInVtYV9hdXRob3JpemF0aW9uIl19LCJyZXNvdXJjZV9hY2Nlc3MiOnsiYWNjb3VudCI6eyJyb2xlcyI6WyJtYW5hZ2UtYWNjb3VudCIsIm1hbmFnZS1hY2NvdW50LWxpbmtzIiwidmlldy1wcm9maWxlIl19fSwic2NvcGUiOiJwcm9maWxlIGVtYWlsIGN1c3RvbVRva2VuU2NvcGUiLCJzaWQiOiIzNGEzMjFkMS1mNzdiLTQyNTMtYjFjYy1hZDZjNGY5MWFjY2IiLCJyZWFsbUZsYWciOiJpbnRlcm5hbCIsInBob25lTnVtYmVyIjoiOTY5OTg5MTQyMCIsImVtYWlsX3ZlcmlmaWVkIjpmYWxzZSwibWFuYWdlciI6IkNOPVJvaGFuIFRoYWxlLE9VPVRlc3QgT1UsT1U9VXNlcnMsT1U9SVQsT1U9VkVSVEVYLERDPXZpYmd5b3JzY2hvb2xzLERDPWNvbSIsIm5hbWUiOiJQUzEiLCJkZXNpZ25hdGlvbiI6IlRlc3QgU1NPIiwicHJlZmVycmVkX3VzZXJuYW1lIjoicHMxIiwiZ2l2ZW5fbmFtZSI6IlBTMSIsImVtYWlsIjoicHMxQHZnb3Mub3JnIn0.BVuf6ESB4tdOldClx-99zkIRv6ZYynBHhIxq9IqFzhOpYEUNLeVx9n6iMtVsP_n_LNrvGWUzrSeow2RjE8i-qhDM7cDI98nLUzOEUosEO4XWemDe3uDBhvHZEV2W6ZwcMe20UUz28ogwSR_2eYAxbDmHjrAPntKIU15YC33UYjkPYSOTgFMqMGapYiF7yT9u0EkTty_eQXUNUb48lYY7Kz-rHWxyK3nnvFJpmv37I_6Q0bWSZvKrVXdvlEuKPJWf1nPwaYOdU6QyDt4JeIQhEcpnCNK-deV3Ozyr6tGdO4N5UKpGFKmSibQj5zNdOugVlwC8D79udsi88cvchTViTw";

// Clean & prepare enquiry IDs
let enquiryString = `IN260000080524,
IN260000082916
IN250000075402
IN260000108306
IN260000108404
IN260000108152
IN260000108378
IN260000108586
IN260000109514
IN260000109512
IN260000107621
IN260000110053
IN260000108471
IN260000113683
IN260000110533
IN260000113695
IN260000112934
IN260000109348
IN260000113692
IN260000114522
IN260000114572`;

// Convert to array & clean invalid chars like "__"
const enquiryIds = enquiryString
  .replace(/__/g, "")
  .split(/\s+/)
  .filter(Boolean);

async function approveEnquiries() {
  for (const id of enquiryIds) {
    try {
      const url = `${BASE_URL}/${id.trim()}`;

      const response = await axios.get(url, {
        headers: {
          Authorization: `Bearer ${TOKEN}`,
          Accept: "application/json",
        },
      });

      console.log(`✅ Approved: ${id}`, response.status);
    } catch (error) {
      console.error(`❌ Failed: ${id}`, error.response?.status || error.message);
    }
  }
}

approveEnquiries();