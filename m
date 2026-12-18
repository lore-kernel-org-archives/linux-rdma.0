Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601217;
	b=yNlWMVIgpw2BgzWrTwVTCxpjK41P51YcW3HkReyK3We+7jyu1PxQOaO107Q3I4vlD0s1
	 cqFVB7hYyvdKZpNxiCbgONfYYtYyx+sYWzi04LkHGoZAHmEg2ukKY2mjtLAzLZf5FzAHB
	 yRbeweVbUsJzhGKvpakngs8n2qBWfI49+IDp4kA5BT0mc6a1KpyXzWNvC1ppkawaZaHp9
	 YJ3+jT8+RUnlZ/JHqSp/e+4zZA/O7m+llhhzf6+YZNAmAHLO4WKUIsQCl9i31QJosMeZT
	 f4vbHs6YzEzIV3prKNtHpJy+K4TXxRQAhvBj7x4E3hvcSav99+fCReXLLKKMIBGYiQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DgkBc9s0hR5kfl2cvIl+Gvy9tVHgcEAFDBuhFBWc1L8=;
	b=yS06qSS9KBXwu/F+AbxNTPtZeItCAPLkr3kU0b69TKJqv1NwiWz2OKKgzY3k705/pEEo
	 lBaxiTFpa6z5mJpCbQzi/neKcKZ03EmHM1DE46GH+U74wl8Ci7Uk73usgQiD/TfO6zEwn
	 KBPS/XhBGtfmhsMW0Px4zE6e9G3n34bRo0/zvua4fPR8X6r5bjB333G1Q60ZyHhpCZZW+
	 Aw7gWM04z9JuOjOK0vJ0ky5l/JTMSUz7BEeg3MWfMspBOZUcDYqIwtlctotDMP1D730NN
	 xkC9kPqX2mcAybCgcKrRuxnXyxX5Owvy+sAXXrztJ3LbDLU2I5nOvKdk2juStH2EdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpqUFuaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8CE606A6A2;
	Fri, 18 Dec 2026 13:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpqUFuaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC4D1F000DB;
	Fri, 18 Dec 2026 13:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601217;
	bh=DgkBc9s0hR5kfl2cvIl+Gvy9tVHgcEAFDBuhFBWc1L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fpqUFuaX2DUW7mPJuTJlC/Vg2mQTFdi138vMLtV4k5BtxA7q568j919mxQbrY3Rzw
	 wUcTw0AMG8tSg+Z5p725zNiwaBZ0kUyGXQrp0UZaic1z92FZNnY64OGqTKYK5qrzrk
	 fNa8zTTxrQTLvHf9yLZg//wOYEoH/gxaivz7JyLi3v4XRa/aUfquDdgafLUBwNsAdv
	 WWg53TW23KD8vPx7rV9N6Q+OD00AdMXEHAIgGrthBJHHcsOWqlHYJ2sRZtmT9AQnNZ
	 uDrZ+48RzMVjhaWgoWDQGMHtO0qSm1i8ll23qLpEQP391vCvQQ/dASZ4d2ciqXa8qJ
	 FochCNNyry4bw==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: Stuart Clark <stuclar@meta.com>,
	Richard Patel <ripatel@wii.dev>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Mina Almasry <almasrymina@google.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	kernel-team@meta.com,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
	David Wei <dw@davidwei.uk>,
	Tao Cui <cuitao@kylinos.cn>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 03/15] page_pool: Let memory providers take back net_iovs
Date: Fri, 18 Dec 2026 14:38:28 +0100
Message-ID: <20261218133846.1145413-4-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218133846.1145413-1-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, a provider learns of the last put of a net_iov only through
its release hook, which takes the net_iov out of its page pool. The
AF_XDP provider later in this series must see that put, as it returns
a chunk to userspace only once the device is done with it too.

Let a provider mark a net_iov so that its last put goes to the
provider's new hand_off() instead of the page pool cache. It may
decline, never runs in hard IRQ context, and for a pool of an AF_XDP
memory provider runs in the one context that uses the queue's buffers.
The net_iovs that a pool still caches when it goes away reach the
release hook instead.

Let a provider also count net_iovs off their page pool and back on in
bulk, keeping their page pool info, so that net_iovs in userspace pin
no pool.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- The kernel-doc of struct net_iov describes mp_hand_off and mp_state
  (Sashiko).
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15.

 include/net/netmem.h                    | 16 +++++++
 include/net/page_pool/memory_provider.h |  3 ++
 net/core/page_pool.c                    | 55 ++++++++++++++++++++++++-
 3 files changed, 72 insertions(+), 2 deletions(-)

diff --git a/include/net/netmem.h b/include/net/netmem.h
index 2cdfdd8fd6e6..90c62bad9146 100644
--- a/include/net/netmem.h
+++ b/include/net/netmem.h
@@ -97,10 +97,15 @@ enum net_iov_type {
  * @owner:	the net_iov_area this net_iov belongs to, if any.
  * @type:	the type of the memory.  Different types of net_iovs are
  *		supported.
+ * @mp_hand_off: the memory provider takes the net_iov back at its last
+ *		put, see netmem_mp_hand_off().
+ * @mp_state:	state of the memory provider.
  */
 struct net_iov {
 	struct netmem_desc desc;
 	enum net_iov_type type;
+	u8 mp_hand_off;
+	u8 mp_state;
 	struct net_iov_area *owner;
 };
 
@@ -128,6 +133,8 @@ static inline void net_iov_init(struct net_iov *niov,
 {
 	niov->owner = owner;
 	niov->type = type;
+	niov->mp_hand_off = 0;
+	niov->mp_state = 0;
 }
 
 /* netmem */
@@ -190,6 +197,15 @@ static inline struct net_iov *netmem_to_net_iov(netmem_ref netmem)
 	return NULL;
 }
 
+/* A provider takes the netmem back at its last put, see
+ * &memory_provider_ops.hand_off. Never true for pages.
+ */
+static inline bool netmem_mp_hand_off(netmem_ref netmem)
+{
+	return netmem_is_net_iov(netmem) &&
+	       netmem_to_net_iov(netmem)->mp_hand_off;
+}
+
 static inline netmem_ref net_iov_to_netmem(struct net_iov *niov)
 {
 	return (__force netmem_ref)((unsigned long)niov | NET_IOV);
diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_pool/memory_provider.h
index bceb5f7740e2..7ae173751f5e 100644
--- a/include/net/page_pool/memory_provider.h
+++ b/include/net/page_pool/memory_provider.h
@@ -22,6 +22,7 @@ struct sk_buff;
 struct memory_provider_ops {
 	netmem_ref (*alloc_netmems)(struct page_pool *pool, gfp_t gfp);
 	bool (*release_netmem)(struct page_pool *pool, netmem_ref netmem);
+	bool (*hand_off)(struct page_pool *pool, netmem_ref netmem);
 	int (*init)(struct page_pool *pool);
 	void (*destroy)(struct page_pool *pool);
 	int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
@@ -32,6 +33,8 @@ struct memory_provider_ops {
 bool net_mp_niov_set_dma_addr(struct net_iov *niov, dma_addr_t addr);
 void net_mp_niov_set_page_pool(struct page_pool *pool, struct net_iov *niov);
 void net_mp_niov_clear_page_pool(struct net_iov *niov);
+void net_mp_release_page_pool(struct page_pool *pool, u32 nr);
+void net_mp_hold_page_pool(struct page_pool *pool, u32 nr);
 
 int netif_mp_open_rxq(struct net_device *dev, unsigned int rxq_idx,
 		      const struct pp_memory_provider_params *p,
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index 1624c3f4f93d..78a1873db406 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -836,6 +836,15 @@ static bool __page_pool_page_can_be_recycled(netmem_ref netmem)
 	return likely(page_ref_count(page) == 1 && !page_is_pfmemalloc(page));
 }
 
+/* A memory provider takes back a free net_iov it marked, see
+ * &memory_provider_ops.hand_off
+ */
+static bool page_pool_hand_off(struct page_pool *pool, netmem_ref netmem)
+{
+	return unlikely(netmem_mp_hand_off(netmem)) &&
+	       pool->mp_ops->hand_off(pool, netmem);
+}
+
 /* If the page refcnt == 1, this will try to recycle the page.
  * If pool->dma_sync is set, we'll try to sync the DMA area for
  * the configured size min(dma_sync_size, pool->max_len).
@@ -848,6 +857,10 @@ __page_pool_put_page(struct page_pool *pool, netmem_ref netmem,
 {
 	lockdep_assert_no_hardirq();
 
+	/* The provider takes the net_iovs it marked */
+	if (page_pool_hand_off(pool, netmem))
+		return 0;
+
 	/* This allocator is optimized for the XDP mode that uses
 	 * one-frame-per-page, but have fallbacks that act like the
 	 * regular page allocator APIs.
@@ -1047,6 +1060,9 @@ static netmem_ref page_pool_drain_frag(struct page_pool *pool,
 	if (likely(page_pool_unref_netmem(netmem, drain_count)))
 		return 0;
 
+	if (page_pool_hand_off(pool, netmem))
+		return 0;
+
 	if (__page_pool_page_can_be_recycled(netmem)) {
 		page_pool_dma_sync_for_device(pool, netmem, -1);
 		return netmem;
@@ -1063,7 +1079,8 @@ static void page_pool_free_frag(struct page_pool *pool)
 
 	pool->frag_page = 0;
 
-	if (!netmem || page_pool_unref_netmem(netmem, drain_count))
+	if (!netmem || page_pool_unref_netmem(netmem, drain_count) ||
+	    page_pool_hand_off(pool, netmem))
 		return;
 
 	page_pool_return_netmem(pool, netmem);
@@ -1347,7 +1364,8 @@ bool net_mp_niov_set_dma_addr(struct net_iov *niov, dma_addr_t addr)
 }
 
 /* Associate a niov with a page pool. Should follow with a matching
- * net_mp_niov_clear_page_pool()
+ * net_mp_niov_clear_page_pool(), or net_mp_release_page_pool() for a niov
+ * that its provider takes back, see &memory_provider_ops.hand_off
  */
 void net_mp_niov_set_page_pool(struct page_pool *pool, struct net_iov *niov)
 {
@@ -1368,3 +1386,36 @@ void net_mp_niov_clear_page_pool(struct net_iov *niov)
 
 	page_pool_clear_pp_info(netmem);
 }
+
+/**
+ * net_mp_release_page_pool() - account niovs that left their page pool
+ * @pool: page pool that the niovs were taken from
+ * @nr: number of niovs
+ *
+ * Accounts @nr free niovs that only the provider holds, as a hand-off
+ * leaves them, as released from @pool, as page_pool_return_netmem() would,
+ * without calling the provider. They keep their page pool info: the
+ * provider gives them to a page pool again with net_mp_niov_set_page_pool(),
+ * or to @pool with net_mp_hold_page_pool(). Not traced per niov.
+ *
+ * @pool may go away at once, as the niovs may have been its last.
+ */
+void net_mp_release_page_pool(struct page_pool *pool, u32 nr)
+{
+	atomic_add(nr, &pool->pages_state_release_cnt);
+}
+
+/**
+ * net_mp_hold_page_pool() - account niovs that their page pool takes again
+ * @pool: page pool whose info the niovs still have
+ * @nr: number of niovs
+ *
+ * Accounts @nr niovs that net_mp_release_page_pool() released from @pool as
+ * held by @pool again, as net_mp_niov_set_page_pool() would. Called where
+ * @pool allocates, from &memory_provider_ops.alloc_netmems. Not traced per
+ * niov.
+ */
+void net_mp_hold_page_pool(struct page_pool *pool, u32 nr)
+{
+	pool->pages_state_hold_cnt += nr;
+}
-- 
2.53.1

