Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856472;
	b=V2GBqnc3YxXM1xelzyuXxKpmYd32wGFQEhuLTWf7ie9vVI5m4VFXp5ynriSwkas5cwBU
	 HhFTx07zaqPDhMLYRh6YcEn3ehnz1tDA3yVJ6VyT8Mz0I6huftr37AwHlNRj5zwuc34Hs
	 7MsAlGqbmQS591joY3zw7o31kXfOf8uXjWIOdm1Hx9B7xLTvauDqA4mC1T+PootYRHH4e
	 PY5XtJZYIXHhIrInQTKMqRgf4ebc4ssXwN/hT1g24IWr9cjHGYZihg5vkj3dGqJfCd+AL
	 yxjvV8ZfdOTVQA8hksDnv+JvUsiI4BpMSqZjK23/RTshJTe5VPOu6zk3Sm14WkwVvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856472;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ZIE4IXybTR7G+os7BhLU+3wOBwDzzPezRdjf7UBWQY=;
	b=rviEN+dvlpE5qBl6yCUEgznWpXF7cEOfliSvpcYqVrPe29b0naNfEDdAUjrdNUVNgDmO
	 jmdRAGnLUtjlJzXDCJmRJx9NXG6iLJt0o2kj9uoLZ9hKR9MQTo+vklxv2rnJtkBOX13AF
	 xKVJWbXr0D7SuHV9vSyQXN/LvZ/FcvP4ZbJp+8AVQm31gKSuTpz+KbsQZpXnsZhUu4dwN
	 uEJjiMhC1Niz5Wgo9bOFoR6T0KHo9+b4lcHcb5xKvIAmgT09YInJqUfrFJK1INb+5w9hu
	 ZSIfJ4EU5iXRfTfEjriM4NXUFS+6JqbzPK3hE3KW8nDTtf7r7M7KSZt9tSM2tMlHRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590F2606A31F;
	Sat,  2 Jan 2027 02:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 23093ae2065311f29a56ed5b684f684d-20270102
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f0c51a26-da98-4677-8088-a0095662d37f,IP:10,
	URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-15
X-CID-INFO: VERSION:1.3.19,REQID:f0c51a26-da98-4677-8088-a0095662d37f,IP:10,UR
	L:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-15
X-CID-META: VersionHash:7db8b62,CLOUDID:73b9eb086c45345ade6efef686d7d66e,BulkI
	D:270102102058OJ8NY177,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|850|86
	5|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 23093ae2065311f29a56ed5b684f684d-20270102
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.120.178)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1518964934; Sat, 02 Jan 2027 10:20:54 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: count pages per iovec for MSG_ZEROCOPY
Date: Fri,  1 Jan 2027 21:20:51 -0500
Message-ID: <20270102022051.1489499-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mm_account_pinned_pages() estimates the charge from the byte count
and adds two pages.  A send of 17 one-byte iovecs on separate pages
is charged just two pages, while a page-aligned 64 KiB buffer is
charged 18 pages with 4 KiB pages.

Pass the caller's iov_iter and count pages with iov_iter_npages_cap(),
capped at one page past RLIMIT_MEMLOCK.  IP output paths fall back to
the old estimate when getfrag is not ip_generic_getfrag.  CAP_IPC_LOCK
and RLIM_INFINITY still skip accounting, and ITER_UBUF stays O(1).
Per-segment counting can overcharge iovecs that share a page, even
when their fragments can be merged: under a 64 KiB limit, sending 20
one-byte iovecs in one page used to succeed and now fails with ENOBUFS.

I found this while trying to reproduce another issue.  With a 64 KiB
RLIMIT_MEMLOCK and SO_ZEROCOPY enabled on a TCP socket, I could send
all 17 bytes as uid 1000 using sendmsg(MSG_ZEROCOPY).  This required
no kernel changes or error injection.

With the fix, that send fails with ENOBUFS and the aligned 64 KiB send
succeeds.  The IPv4 and IPv6 TCP and UDP msg_zerocopy selftests passed
on loopback, including the mixed-fragment UDP cork tests.

Fixes: a91dbff551a6 ("sock: ulimit on MSG_ZEROCOPY pages")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
---
Tested on arm64 KVM with 4 KiB pages, KASAN, UBSAN, PROVE_LOCKING,
and DEBUG_ATOMIC_SLEEP.  There were no kernel warnings.

With the same 64 KiB limit, TCP also returned ENOBUFS for 64 and 1024
one-byte iovecs on separate pages.  Before the fix, those calls sent
64 and 646 bytes.  Sending 20 one-byte iovecs within a single page
sent 20 bytes before and now fails with ENOBUFS.

For both IPv4 and IPv6, UDP accepted 16 one-byte iovecs on separate
pages and rejected 17 with ENOBUFS.  An aligned 60 KiB datagram
succeeded.  Empty datagrams returned zero on both kernels.  With a
zero limit, a one-byte TCP send failed with ENOBUFS on both.

I ran msg_zerocopy with -z -Z 0 as root and uid 1000.  I ran the
UDP cork tests (-c 4 -m) as root only.  The RDS test failed at both
ends with EOPNOTSUPP: the receiver sets SO_REUSEPORT on a non-INET
socket, and the sender uses the loopback transport while RDS zerocopy
requires TCP.  The RDS and virtio-vsock changes were build-tested
only.

 include/linux/skbuff.h                  |  6 ++++--
 net/core/skbuff.c                       | 24 +++++++++++++++++-------
 net/ipv4/ip_output.c                    |  2 ++
 net/ipv4/tcp.c                          |  1 +
 net/ipv6/ip6_output.c                   |  2 ++
 net/rds/message.c                       |  2 +-
 net/vmw_vsock/virtio_transport_common.c |  3 ++-
 7 files changed, 29 insertions(+), 11 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14e..4b9c1a1207d30 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -589,7 +589,8 @@ struct ubuf_info_msgzc {
 #define uarg_to_msgzc(ubuf_ptr)	container_of((ubuf_ptr), struct ubuf_info_msgzc, \
 					     ubuf)
 
-int mm_account_pinned_pages(struct mmpin *mmp, size_t size);
+int mm_account_pinned_pages(struct mmpin *mmp, size_t size,
+			    struct iov_iter *iter);
 void mm_unaccount_pinned_pages(struct mmpin *mmp);
 
 /* Preserve some data across TX submission and completion.
@@ -1770,7 +1771,8 @@ void net_zcopy_complete(struct sk_buff *skb, struct ubuf_info *uarg,
 			bool zerocopy_success);
 
 struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
-				       struct ubuf_info *uarg, bool devmem);
+				       struct ubuf_info *uarg,
+				       struct iov_iter *iter, bool devmem);
 
 void msg_zerocopy_put_abort(struct ubuf_info *uarg, bool have_uref);
 
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 31ed9d96c2683..809241e0a509a 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1742,7 +1742,8 @@ struct sk_buff *skb_morph(struct sk_buff *dst, struct sk_buff *src)
 }
 EXPORT_SYMBOL_GPL(skb_morph);
 
-int mm_account_pinned_pages(struct mmpin *mmp, size_t size)
+int mm_account_pinned_pages(struct mmpin *mmp, size_t size,
+			    struct iov_iter *iter)
 {
 	unsigned long max_pg, num_pg, new_pg, old_pg, rlim;
 	struct user_struct *user;
@@ -1754,8 +1755,16 @@ int mm_account_pinned_pages(struct mmpin *mmp, size_t size)
 	if (rlim == RLIM_INFINITY)
 		return 0;
 
-	num_pg = (size >> PAGE_SHIFT) + 2;	/* worst case */
 	max_pg = rlim >> PAGE_SHIFT;
+	if (iter) {
+		int cap = min_t(unsigned long, max_pg + 1, INT_MAX);
+
+		num_pg = iov_iter_npages_cap(iter, cap, size);
+		if (!num_pg)
+			return 0;
+	} else {
+		num_pg = (size >> PAGE_SHIFT) + 2;	/* worst case */
+	}
 	user = mmp->user ? : current_user();
 
 	old_pg = atomic_long_read(&user->locked_vm);
@@ -1786,7 +1795,7 @@ void mm_unaccount_pinned_pages(struct mmpin *mmp)
 EXPORT_SYMBOL_GPL(mm_unaccount_pinned_pages);
 
 static struct ubuf_info *msg_zerocopy_alloc(struct sock *sk, size_t size,
-					    bool devmem)
+					    struct iov_iter *iter, bool devmem)
 {
 	struct ubuf_info_msgzc *uarg;
 	struct sk_buff *skb;
@@ -1801,7 +1810,7 @@ static struct ubuf_info *msg_zerocopy_alloc(struct sock *sk, size_t size,
 	uarg = (void *)skb->cb;
 	uarg->mmp.user = NULL;
 
-	if (likely(!devmem) && mm_account_pinned_pages(&uarg->mmp, size)) {
+	if (likely(!devmem) && mm_account_pinned_pages(&uarg->mmp, size, iter)) {
 		kfree_skb(skb);
 		return NULL;
 	}
@@ -1824,7 +1833,8 @@ static inline struct sk_buff *skb_from_uarg(struct ubuf_info_msgzc *uarg)
 }
 
 struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
-				       struct ubuf_info *uarg, bool devmem)
+				       struct ubuf_info *uarg,
+				       struct iov_iter *iter, bool devmem)
 {
 	if (uarg) {
 		struct ubuf_info_msgzc *uarg_zc;
@@ -1855,7 +1865,7 @@ struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
 		next = (u32)atomic_read(&sk->sk_zckey);
 		if ((u32)(uarg_zc->id + uarg_zc->len) == next) {
 			if (likely(!devmem) &&
-			    mm_account_pinned_pages(&uarg_zc->mmp, size))
+			    mm_account_pinned_pages(&uarg_zc->mmp, size, iter))
 				return NULL;
 			uarg_zc->len++;
 			uarg_zc->bytelen = bytelen;
@@ -1870,7 +1880,7 @@ struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
 	}
 
 new_alloc:
-	return msg_zerocopy_alloc(sk, size, devmem);
+	return msg_zerocopy_alloc(sk, size, iter, devmem);
 }
 EXPORT_SYMBOL_GPL(msg_zerocopy_realloc);
 
diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index cc192ced800a5..695a1df2c4722 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -1042,6 +1042,8 @@ static int __ip_append_data(struct sock *sk,
 			}
 		} else if (sock_flag(sk, SOCK_ZEROCOPY)) {
 			uarg = msg_zerocopy_realloc(sk, length, skb_zcopy(skb),
+						    getfrag == ip_generic_getfrag ?
+						    &msg->msg_iter : NULL,
 						    false);
 			if (!uarg)
 				return -ENOBUFS;
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 83a00a725ed93..9ab9dc5a5eda6 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1151,6 +1151,7 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 		} else if (sock_flag(sk, SOCK_ZEROCOPY)) {
 			skb = tcp_write_queue_tail(sk);
 			uarg = msg_zerocopy_realloc(sk, size, skb_zcopy(skb),
+						    &msg->msg_iter,
 						    !sockc_err && sockc.dmabuf_id);
 			if (!uarg) {
 				err = -ENOBUFS;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 9efc336e3a0a9..216719145795a 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1576,6 +1576,8 @@ static int __ip6_append_data(struct sock *sk,
 			}
 		} else if (sock_flag(sk, SOCK_ZEROCOPY)) {
 			uarg = msg_zerocopy_realloc(sk, length, skb_zcopy(skb),
+						    getfrag == ip_generic_getfrag ?
+						    &msg->msg_iter : NULL,
 						    false);
 			if (!uarg)
 				return -ENOBUFS;
diff --git a/net/rds/message.c b/net/rds/message.c
index cea48ad745ca7..12e25a6855d02 100644
--- a/net/rds/message.c
+++ b/net/rds/message.c
@@ -471,7 +471,7 @@ static int rds_message_zcopy_from_user(struct rds_message *rm, struct iov_iter *
 	INIT_LIST_HEAD(&info->rs_zcookie_next);
 	rm->data.op_mmp_znotifier = &info->znotif;
 	if (mm_account_pinned_pages(&rm->data.op_mmp_znotifier->z_mmp,
-				    length)) {
+				    length, from)) {
 		ret = -ENOMEM;
 		goto err;
 	}
diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index bd2d43ff12138..8b33bb6d529e7 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -346,7 +346,8 @@ static int virtio_transport_send_pkt_info(struct vsock_sock *vsk,
 			can_zcopy = virtio_transport_can_zcopy(t_ops, info, pkt_len);
 		} else if (sock_flag(sk_vsock(vsk), SOCK_ZEROCOPY)) {
 			uarg = msg_zerocopy_realloc(sk_vsock(vsk), pkt_len,
-						    NULL, false);
+						    NULL, &info->msg->msg_iter,
+						    false);
 			if (!uarg) {
 				virtio_transport_put_credit(vvs, pkt_len);
 				return -ENOMEM;
-- 
2.47.3

