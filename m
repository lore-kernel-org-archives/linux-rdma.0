Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601264;
	b=KnkBnOEsUE+ZQw9h+N9ekrq290hnMFLFY8y1wW95JrNN1Wqwz0bMmcAVwI1kpDDFNPub
	 0oTgIFM2CaZbfuV3zDzrmdyNmy/Nbd67HpZuKIpcjVU2Df7tL4+/9+WEBsikwJcG5E9IS
	 r0U4JHATN0iJZ6CJQdQZvwf4ex9k++mv5O6DslQ1knaOOHSh+iCgg3CM5CXNRuP1JmzB6
	 S69CAuDerxxI/B/isoRc8/zCMLW/ZUD2gxVs0NhbE8bwk4Scuc5Lt4KXCVsDgTMTC89lT
	 Gt6KUqic/xwq02djT7KogoYgIuFe4occrAviZs2xc3tlPXVtojYEudHJJ1Tpe61jLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601264;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JCp2vNrRO6Pa+5nyw8yycol1/HGQRptWYCVX3GuV4lY=;
	b=cGdrYkJ5X5QSLCI49uvs4n4f4ihrZ4/PHYNWzr7AqQ42qxpdxIxczWqGi9T4olaGpAfc
	 OlMmSYJ66zrhlBW+p5cYxOTpwtGvy/pKGbZQJIUdZve4DEDTaVPIjaLd3G2PEXYQUtwjY
	 Ivzu5PUkCReDmaH2TsMV0ZTXJbWg1NkKJ42+VIQu/eWIiZ0L3+YQNX18YMeVZkNZ/aSep
	 ZRXdGTQSZIxNouIWqYDe0Tt5DTYclhJPoJ1eutNMSklnBaNrzPyPjss6jDo/Yls07sgFB
	 xWLwm/+28DFzV0mHJEQAzuFsTV3hb5StWRY34Boa1binr0ZosBUqtirR2hK/z6LOn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjOZ9stp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8C2606A32D;
	Fri, 18 Dec 2026 13:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjOZ9stp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233B81F000DB;
	Fri, 18 Dec 2026 13:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601264;
	bh=JCp2vNrRO6Pa+5nyw8yycol1/HGQRptWYCVX3GuV4lY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DjOZ9stpghhXCZFwX3bUdUXenP0uH+jCq/C4hsrjOLRkcB4pm1BAqR+4MkwqYewzS
	 iAPUdfqFZs5tp2xXGzkPpAa956vpk3KkPY2fAGXc0hmPu/0FSiTCp8KquPGBRQturm
	 y+elz6OyIvpvXhj/Jh4Hd+MfqPDGeFuLJLaBEcN5U7ozXchTVlwxa8mtCGCVtvjZ82
	 2+oSzcaLqG14DN56MS8yzgDMwOYBGYVHqrGfxhh39VNchTuHCLyqOqJnHR61eu4tpK
	 e8+t6S5RvltDDYAFuxP3dHfTOrgMqLDJy2zh8pWm8APZGh7xrq2T9Oy9vbVXgTRCCh
	 KzXQpWl5CrQqw==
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
Subject: [PATCH net-next v3 08/15] xsk: Drop references of a run of buffers at once
Date: Fri, 18 Dec 2026 14:38:33 +0100
Message-ID: <20261218133846.1145413-9-bjorn@kernel.org>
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

Currently, the AF_XDP provider drops the page pool reference of a
buffer inside the redirect, before the driver drops its own. A driver
that lets go of a page after its last buffer still holds the chunk
then, so the chunk returns later, on an extra empty descriptor. A
return in the middle of a poll also shows the RX ring and wakes the
reader.

Drop the references of a run of buffers from one chunk together, when
a buffer comes from another chunk or at the NAPI flush. A chunk that
this frees returns on the descriptor of the last buffer of the run. A
return while a run is pending ends the run first. Returns wait for the
flush of a poll that delivered to the socket, and go out at once
otherwise.

Only the queue NAPI delivers, so a run needs no lock and never
outlives its poll. A receiver that goes during the poll still gets its
run dropped before its RX ring goes.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- Reserve RX room for a pending run only when one exists, so that an
  RX ring of two entries receives (Sashiko).
- The comments name no driver.

 net/xdp/xsk.c    |  2 +-
 net/xdp/xsk_mp.c | 82 +++++++++++++++++++++++++++++++++++++-----------
 net/xdp/xsk_mp.h |  2 +-
 3 files changed, 66 insertions(+), 20 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index ec195a73a820..6941a25d552c 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -470,7 +470,7 @@ static void xsk_flush(struct xdp_sock *xs)
 	struct xsk_mp *mp = READ_ONCE(xs->pool->mp);
 
 	if (mp)
-		xsk_mp_flush(mp);
+		xsk_mp_flush(mp, xs);
 	xskq_prod_submit(xs->rx);
 	/* The provider releases FILL as it takes it, see xsk_mp_take_fill() */
 	if (!mp)
diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
index fc6c025ade6b..e33d88c7ee86 100644
--- a/net/xdp/xsk_mp.c
+++ b/net/xdp/xsk_mp.c
@@ -8,9 +8,11 @@
  * span chunks. Each buffer of a packet that XDP redirects to the socket
  * becomes one RX descriptor, at the address the device chose.
  *
- * The socket drops the page pool reference of each buffer it takes. A chunk
- * goes back to userspace once nothing in the kernel uses it, if a buffer of
- * it reached the socket: the descriptor of the buffer that freed it carries
+ * The socket drops the page pool references of the buffers it takes, those
+ * of a run of buffers of one chunk together, once a buffer of another chunk
+ * comes or the NAPI poll ends. A chunk goes back to userspace once nothing
+ * in the kernel uses it, if a buffer of it reached the socket: the last
+ * descriptor of the run that freed it carries
  * XDP_RX_CHUNK_RETURNED, or, when the device lets go of the chunk later, an
  * empty descriptor at the chunk does:
  *
@@ -84,6 +86,13 @@ struct xsk_mp {
 	 * file.
 	 */
 	struct xsk_queue *fq;
+	/* Chunk of the last buffers the socket took in this NAPI poll, and
+	 * their number. Their references are dropped together, see
+	 * xsk_mp_drop_pend(). Set only from the socket taking a buffer until
+	 * the flush of that poll, or a return in between.
+	 */
+	struct net_iov *pend;
+	u32 pend_nr;
 	/* Page pool of the chunks that went back to userspace and still count
 	 * against it, and their number, see xsk_mp_returned()
 	 */
@@ -285,19 +294,24 @@ static void xsk_mp_publish(struct xsk_mp *mp, struct xdp_sock *xs)
 	xs->sk.sk_data_ready(&xs->sk);
 }
 
-/* Drops the reference of the buffer of @niov that the socket took at the
- * last RX descriptor. Only the owner of the queue changes the count of a
- * chunk that delivers to the socket, so this needs no atomic.
+/* Drops the references of the buffers the socket took from one chunk. Only
+ * the owner of the queue changes the count of a chunk that delivers to the
+ * socket, so this needs no atomic.
  */
-static void xsk_mp_drop_buf(struct xsk_mp *mp, struct xdp_sock *xs,
-			    struct net_iov *niov)
+static void xsk_mp_drop_pend(struct xsk_mp *mp, struct xdp_sock *xs)
 {
+	struct net_iov *niov = mp->pend;
 	struct xdp_rxtx_ring *ring;
 	atomic_long_t *count;
 	long left;
 
+	if (!niov)
+		return;
+
+	mp->pend = NULL;
 	count = netmem_get_pp_ref_count_ref(net_iov_to_netmem(niov));
-	left = atomic_long_read(count) - 1;
+	left = atomic_long_read(count) - mp->pend_nr;
+	mp->pend_nr = 0;
 	if (left > 0) {
 		/* The device still uses it: its last put hands it off, onto
 		 * a descriptor that the RX ring keeps room for
@@ -310,8 +324,9 @@ static void xsk_mp_drop_buf(struct xsk_mp *mp, struct xdp_sock *xs,
 		return;
 	}
 
-	/* Free: back to userspace with this descriptor, with the count of a
-	 * free netmem
+	/* Free: back to userspace with the last descriptor of the run, with
+	 * the count of a free netmem. No return comes between a run and its
+	 * end, see xsk_mp_hand_off(), so that is the last one reserved.
 	 */
 	atomic_long_set(count, 1);
 	mp->owed -= niov->mp_hand_off;
@@ -324,6 +339,17 @@ static void xsk_mp_drop_buf(struct xsk_mp *mp, struct xdp_sock *xs,
 		XDP_RX_CHUNK_RETURNED;
 }
 
+/* The socket takes a buffer of @niov at the next RX descriptor */
+static void xsk_mp_take_buf(struct xsk_mp *mp, struct xdp_sock *xs,
+			    struct net_iov *niov)
+{
+	if (mp->pend != niov) {
+		xsk_mp_drop_pend(mp, xs);
+		mp->pend = niov;
+	}
+	mp->pend_nr++;
+}
+
 static netmem_ref xsk_mp_alloc_netmems(struct page_pool *pp, gfp_t gfp)
 {
 	/* The NAPI owns the need_wakeup flags */
@@ -402,6 +428,7 @@ static bool xsk_mp_hand_off(struct page_pool *pp, netmem_ref netmem)
 {
 	struct net_iov *niov = netmem_to_net_iov(netmem);
 	struct xsk_mp *mp = pp->mp_priv;
+	struct net_iov *pending;
 	struct xdp_sock *xs;
 
 	niov->mp_hand_off = 0;
@@ -423,8 +450,20 @@ static bool xsk_mp_hand_off(struct page_pool *pp, netmem_ref netmem)
 		return true;
 	}
 
+	/* A NAPI poll that delivered to the socket shows the descriptor with
+	 * its flush, as when the driver cleans its rings after its packets
+	 * or a program drops a packet. A pending run ends first, so that its
+	 * last descriptor stays the last of the run. A NAPI after its flush,
+	 * as when the driver reposts buffers, shows the descriptor at once,
+	 * and so does an owner outside the NAPI, which runs only while the
+	 * NAPI cannot. Only the NAPI of the queue puts the socket on its
+	 * flush list.
+	 */
+	pending = mp->pend;
+	xsk_mp_drop_pend(mp, xs);
 	xsk_mp_return(mp, xs, niov);
-	xsk_mp_publish(mp, xs);
+	if (!pending && !xs->flush_node.prev)
+		xsk_mp_publish(mp, xs);
 	rcu_read_unlock();
 	return true;
 }
@@ -793,10 +832,11 @@ static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp_sock *xs,
 			goto drop;
 
 	/* Room for the packet, and for a return of every chunk that the
-	 * kernel owes after it, so returns never wait: those it owes, and one
-	 * per buffer, as the device may keep the chunk of each
+	 * kernel owes after it, so returns never wait: those it owes, the
+	 * pending one if a run is pending, and one per buffer, as each may
+	 * start a run whose chunk the device keeps
 	 */
-	k = 2 * n + mp->owed;
+	k = 2 * n + !!mp->pend + mp->owed;
 	if (xskq_prod_nb_free(xs->rx, k) < k) {
 		xs->rx_queue_full++;
 		return -ENOBUFS;
@@ -815,9 +855,9 @@ static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp_sock *xs,
 			       skb_frag_off(frag);
 			len = skb_frag_size(frag);
 		}
+		xsk_mp_take_buf(mp, xs, niov);
 		__xskq_prod_reserve_desc(xs->rx, addr, len,
 					 i + 1 < n ? XDP_PKT_CONTD : 0);
-		xsk_mp_drop_buf(mp, xs, niov);
 	}
 
 	if (!head_desc) {
@@ -833,13 +873,19 @@ static int xsk_mp_rcv(struct xsk_mp *mp, struct xdp_sock *xs,
 
 /**
  * xsk_mp_flush - give back chunks at the end of a NAPI poll
- * @mp: provider of a socket that received in this poll
+ * @mp: provider of @xs
+ * @xs: socket that received in this poll
+ *
+ * @xs comes from the flush list, as the provider may have dropped it as
+ * its receiving socket during the poll, see xsk_mp_del_sock(). Its RX
+ * ring stays until the poll ends.
  *
  * Context: the queue NAPI, from xdp_do_flush(), before the RX ring is
  * submitted.
  */
-void xsk_mp_flush(struct xsk_mp *mp)
+void xsk_mp_flush(struct xsk_mp *mp, struct xdp_sock *xs)
 {
+	xsk_mp_drop_pend(mp, xs);
 	xsk_mp_flush_returned(mp);
 }
 
diff --git a/net/xdp/xsk_mp.h b/net/xdp/xsk_mp.h
index b2e3909f282f..3a83b615396b 100644
--- a/net/xdp/xsk_mp.h
+++ b/net/xdp/xsk_mp.h
@@ -13,7 +13,7 @@ int xsk_mp_bind(struct xsk_buff_pool *pool, struct net_device *dev,
 		u16 queue_id, u16 flags);
 void xsk_mp_unbind(struct xsk_buff_pool *pool);
 int xsk_mp_wakeup(struct xsk_mp *mp);
-void xsk_mp_flush(struct xsk_mp *mp);
+void xsk_mp_flush(struct xsk_mp *mp, struct xdp_sock *xs);
 void xsk_mp_add_sock(struct xsk_mp *mp, struct xdp_sock *xs);
 void xsk_mp_del_sock(struct xsk_mp *mp, struct xdp_sock *xs);
 bool xsk_mp_rx_taken(struct xsk_mp *mp);
-- 
2.53.1

