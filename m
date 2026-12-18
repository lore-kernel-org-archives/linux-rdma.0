Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601329;
	b=aEeKhbJ/7tiCPQyqoDGVpcO3pAQWEwr1wFdaNTNruf78pwH/EU9nydVxiGv49ZrcKkNe
	 bEEfodgBTB8gj+aSSuSKtttb/F2e/qD4OJ1QcAEVnFJBW+BZ3wyhHzUXhptm0nMd6Y3bv
	 ISkqACQsVa7bHN7NNjzDF2fCNTutVacg3EvTf7uaOj35Uup+z0+ZO0AvIuLkF/hTomCcH
	 7A1RWwPxDHYWVtdO6OacKGoTniRK5oTnA93h5AAQgi6SJuzo/Jp4u3feZ7YLJXeTi96kQ
	 KYIXQhFPbXLMUFv+m7YjnDc1yVtsTHN11qkjDel3AImNXBG5iezFY8ty2oZTM/wsx4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iko/uYSGRVzwmvESpZ5vqdHbzNTwoq5MsXGhqgy5B3I=;
	b=UU1mqfYBjfevgB6+D7/R3bzONqCKpIgSutibsVAt2qSZYA1XEXLMunkf1U5CcZ/FV+SS
	 zJme6WO+HMeW6RT/rt0dzwNl3W+7fxz+7JFQvExpdKK6+7ztghd07X53lUznOCOPNXNnx
	 IQMC5bD1JddzflCq4o+TmawSZon4w0gyAI1HezW6/H1jwwlbtSJQXFtpKmDfJT/ubIzcl
	 +reS6UoOyDCU3jdGEbd5LxhWBv3JcWm8wWmlcTy+O+9uLKmiZ7V/izuKII2KdPPJiIc9Y
	 RJzfo3T0SYcqIs4GjVhZcovdq1tnIssD2aaxHmpAp588pwg9pPKCh9DbTRKrVQ3GO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3gOB9Mw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C407606A33C;
	Fri, 18 Dec 2026 13:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3gOB9Mw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39FEF1F000E4;
	Fri, 18 Dec 2026 13:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601329;
	bh=iko/uYSGRVzwmvESpZ5vqdHbzNTwoq5MsXGhqgy5B3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E3gOB9Mw3UMSMQ+XrE/XQ2pl2b5HGBRsi/66dHqFDUGXwVIGFDfXPpszyOCzCvtTx
	 +MmRqaklLVF7P8b2JfaYAoP12gSHzDfjmcaKih9oEg7p135khqARFdFFBVp9ZIou+H
	 IMwCH/a0+JKJwKXmIrzD+tXfrlYCeUPx7VSyGoX8uI7benPBJ+d/FNi/XAZMnhyE9e
	 Ct22/6j4APIWVjGDcO8g7amck24KjV6ETCyOWGV8+7muDA/YRdPR9VhsKQX56owaez
	 eYeN5MTSjtKO3W97pVK+fs1kpd9COAS0nGHhgCoxfe2WfTJh4c1b1aHEdjG1TENxME
	 RRIoz3jxfitDg==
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
Subject: [PATCH net-next v3 15/15] Documentation: xsk: Describe explicit chunk return
Date: Fri, 18 Dec 2026 14:38:40 +0100
Message-ID: <20261218133846.1145413-16-bjorn@kernel.org>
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

XDP_UMEM_EXPLICIT_RETURN changes who owns a chunk and when, what the
program may do, and how chunks come back. None of it is documented.

Describe the setup and its errors, the program, receive and chunk
return, need_wakeup, TX of received buffers, and the driver rule.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v3:
- A descriptor that only gives a chunk back no longer says why the
  kernel posts it (Magnus).
- Say when the chunks the kernel owes come back after the receiving
  socket goes, how much RX ring room a packet needs, and the driver
  rules on locking and pool size. Add the netif_close() fallback,
  MSG_DONTWAIT, XDP_OPTIONS and the bind of a device that is down
  (Sashiko).
- Say that a bind on a device that is down fails with ENETDOWN or
  starts the queue at the open, depending on the driver (Sashiko).
- Ask for a full barrier between the FILL producer and the need_wakeup
  read, give the locking rule of the flag contract, and say that a
  bind on a queue with another DMA device than the queues sharing its
  UMEM fails (Sashiko).
- Say that a driver may refuse a larger RX ring or MTU while the
  device is down, and keep the text within 80 columns (Dragos).
- The EOPNOTSUPP for another DMA device covers the queues of the same
  device that share the UMEM, as DMA maps are kept per device
  (Sashiko).
- Rename XDP-only to AF_XDP memory provider, see Mina's review of v2
  02/15.
- Name no driver, drop the page pool cache sizes and the description
  of how the program works on the packet, and cut the section by about
  a third.

 Documentation/networking/af_xdp.rst | 193 +++++++++++++++++++++++++++-
 1 file changed, 192 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/af_xdp.rst b/Documentation/networking/af_xdp.rst
index 538e71adb759..6434b9605ea4 100644
--- a/Documentation/networking/af_xdp.rst
+++ b/Documentation/networking/af_xdp.rst
@@ -429,7 +429,9 @@ There is also an option to set the headroom of each single buffer in
 the UMEM. If you set this to N bytes, it means that the packet will
 start N bytes into the buffer leaving the first N bytes for the
 application to use. The final option is the flags field, but it will
-be dealt with in separate sections for each UMEM flag.
+be dealt with in separate sections for each UMEM flag. With the
+XDP_UMEM_EXPLICIT_RETURN flag, chunks are pages that the device fills in
+its own layout, see the "Explicit Chunk Return" section.
 
 SO_BINDTODEVICE setsockopt
 --------------------------
@@ -761,6 +763,195 @@ processing. Note that the Tx batch API guarantees that it will provide
 a batch of Tx descriptors that ends with full packet at the end. This
 to facilitate extending a zero-copy driver with multi-buffer support.
 
+Explicit Chunk Return
+=====================
+
+In the classic zero-copy mode, the driver fills one UMEM frame per
+buffer, at the UMEM headroom, and each RX descriptor gives its frame
+back to the application. The driver needs a receive path of its own
+for AF_XDP.
+
+With the XDP_UMEM_EXPLICIT_RETURN UMEM flag, an RX descriptor does not
+give its chunk back. The device places buffers in UMEM chunks as it
+places them in the pages of its page pool. Several buffers may share a
+chunk, a packet may span chunks, and the device picks the offsets. A
+chunk comes back only when an RX descriptor carries
+XDP_RX_CHUNK_RETURNED, and the application must not reuse it before.
+The kernel stores none of its own structures in the chunks.
+
+The UMEM backs the page pools of the bound queue through a memory
+provider, so the driver needs no AF_XDP code. A driver supports the
+mode if it runs native XDP with XDP_REDIRECT, takes its receive
+buffers from a page pool that allows such providers, and can restart a
+queue.
+
+Setting up
+----------
+
+* Register the UMEM with XDP_UMEM_EXPLICIT_RETURN, aligned chunks of
+  PAGE_SIZE, and no headroom. The UMEM must hold more chunks than each
+  page pool of the queue and its cache can hold, or the bind fails
+  with ENOSPC. The driver sizes its page pools from the ring size and
+  the MTU. While the device is down, a driver may refuse a larger RX
+  ring or MTU with EBUSY.
+
+* Before the bind, attach a native XDP program to the device itself
+  through netlink, or the bind fails with ENOENT. A program attached
+  through a BPF link or to an upper device such as a bond does not
+  count. While the UMEM backs the queue, the program cannot be detached
+  (EBUSY), and only netlink can replace it. The UMEM stops backing the
+  queue shortly after the last socket of the queue is gone, its fd
+  closed and its rings unmapped, so a tool that detaches the program
+  right after closing its sockets should retry on EBUSY. If the queue
+  cannot restart without the UMEM, the kernel closes the device, as
+  the old queue may still use the UMEM.
+
+* Put chunks on the FILL ring before the bind. The bind starts the
+  queue with the chunks it finds there, and the queue drops packets
+  while it has none. On a device that is down, the bind fails with
+  ENETDOWN or the open of the device starts the queue, depending on
+  the driver.
+
+* Bind with XDP_USE_NEED_WAKEUP, or the bind fails with EINVAL. Bind
+  with XDP_USE_SG to receive packets that the device splits over more
+  than one buffer.
+
+* The bind needs CAP_NET_ADMIN in the initial user namespace, or it
+  fails with EPERM, as the program of the queue then drops every packet
+  that it does not redirect to the socket, and cannot be detached.
+
+* XDP_COPY and XDP_ZEROCOPY fail with EOPNOTSUPP, as this mode is
+  neither, and XDP_OPTIONS reports no XDP_OPTIONS_ZEROCOPY. The bind
+  also fails with EOPNOTSUPP on a device without native XDP_REDIRECT
+  or queue management, with XDP_USE_SG on a device without
+  multi-buffer RX, on a queue without an RX queue or one that the
+  device leases from another device, and on a queue without a DMA
+  device or with another one than the queues of the device on the
+  UMEM. It fails with EBUSY on a queue that the device leases to
+  another device, and with ENODATA on a queue whose page pools do not
+  take the provider. A driver may refuse with EBUSY settings that
+  would keep the queue from restarting while the provider is bound. A
+  queue id beyond both the RX and the TX queues fails with EINVAL.
+
+* A socket that binds with XDP_SHARED_UMEM to the same queue takes the
+  setup of the first, and passes no flags of its own.
+
+* One socket per queue receives, the first one with an RX ring.
+  Another socket with an RX ring gets EBUSY, also once the receiving
+  socket is gone. Sockets that share the UMEM may transmit.
+
+The XDP program
+---------------
+
+Buffers of the bound queue may only go to its receiving socket, through
+an XSKMAP entry. Every other verdict or redirect drops the packet,
+XDP_PASS included. A queue without a receiving socket drops every
+packet.
+
+Receiving
+---------
+
+A FILL entry hands a whole chunk to the kernel, by its address. Each
+buffer of a packet becomes one RX descriptor that points at the data,
+anywhere in a chunk, and XDP_PKT_CONTD chains the buffers of a packet
+as described in the multi-buffer section. The device leaves the
+headroom of native XDP in front of the first buffer, and metadata that
+the program wrote sits in front of it. A packet whose metadata does
+not fit in front of its first buffer, in the same chunk, is dropped.
+
+The kernel gives a chunk back with XDP_RX_CHUNK_RETURNED in the options
+of an RX descriptor:
+
+* On a descriptor of a packet, the kernel is done with the chunk of
+  that descriptor, and the application owns the whole chunk again.
+
+* A descriptor with length zero and without XDP_PKT_CONTD, at the
+  address of a chunk, only gives that chunk back. It comes after the
+  descriptors of the buffers in the chunk and is never part of a
+  packet.
+
+A first descriptor of length zero with XDP_PKT_CONTD is an empty head.
+It carries no bytes, and its address anchors the metadata in front of
+it. The kernel posts one, on a socket bound with XDP_USE_SG, when the
+device put every byte of a packet in fragments and the program wrote
+metadata. XDP_PKT_CONTD tells the two apart, never
+XDP_RX_CHUNK_RETURNED:
+
+=========  ==============  ======================  ==========================
+Length     XDP_PKT_CONTD   XDP_RX_CHUNK_RETURNED   The descriptor
+=========  ==============  ======================  ==========================
+non-zero   either          either                  carries data of a packet;
+                                                   with the flag, its chunk
+                                                   came back
+zero       set             either                  is an empty head; with the
+                                                   flag, its chunk came back
+zero       clear           always set              only gives a chunk back
+=========  ==============  ======================  ==========================
+
+A TX descriptor that carries XDP_RX_CHUNK_RETURNED is invalid.
+
+A chunk may go on the FILL ring again once it came back and the
+application is done with all its buffers. The kernel never gives back
+single buffers. Chunks whose buffers all stayed in the kernel, as for
+dropped packets, stay with the kernel. Once the UMEM stops backing the
+queue, every chunk that the queue had not returned is the
+application's again, without a descriptor. The chunks that the
+kernel still owes when the receiving socket goes, while another socket
+keeps the UMEM on the queue, are the application's again only then.
+
+The kernel keeps room in the RX ring for one descriptor per chunk that
+it still owes back, so a return never waits for room. A packet of n
+buffers needs room for up to 2 * n + 1 descriptors and one per chunk
+owed, so an RX ring of one entry receives nothing. A packet that would
+leave less room is dropped and counted in rx_ring_full. A queue
+restart returns the chunks that the old queue owes.
+
+Within a queue, the kernel skips a FILL entry of a chunk that it still
+holds. Across queues that share a UMEM it does not check, as with
+classic zero copy, so a chunk on the FILL rings of two queues may be
+written by both devices.
+
+The kernel sets the need_wakeup flag of the FILL ring at bind and when
+the queue finds no chunks to take, and clears it once the queue took
+chunks. Check the flag, not the FILL ring. recvmsg() with MSG_DONTWAIT
+or poll() then schedules the NAPI of the queue. Put a full barrier,
+such as __atomic_thread_fence(__ATOMIC_SEQ_CST), between the store of
+the FILL producer and the read of the flag. The kernel puts one
+between setting the flag and its last look at the FILL ring, and a
+wakeup can be lost without both. Returns need no wakeup. With
+preferred busy polling, the poll of the application runs the NAPI of
+the queue.
+
+Drivers
+-------
+
+The provider takes no lock. A driver that lets it back a page pool,
+with PP_FLAG_ALLOW_XSK_NETMEM, lets one context at a time use the
+buffers of the queue, its NAPI or an operation that runs only while
+that NAPI cannot use the rings. It fills the rings outside the NAPI
+only under the instance lock of the device, runs the NAPI once after
+the queue starts, and sizes each page pool in the pages that its rings
+may post.
+
+Transmitting
+------------
+
+Sockets in this mode transmit in copy mode only. A buffer that the
+application received may go on the TX ring, within these limits:
+
+* TX takes no descriptor of length zero. A forwarder skips the empty
+  head of a received packet.
+
+* With XDP_UMEM_TX_METADATA_LEN, every TX descriptor needs that much
+  room in front of it, in its chunk, so forwarded buffers cannot carry
+  TX metadata. A received buffer may start anywhere in a chunk, and
+  the room in front of it may hold another packet.
+
+* A TX completion returns the address of the descriptor, not its
+  chunk. A chunk may go on the FILL ring only once an RX descriptor
+  returned it and every TX descriptor that points into it is on the
+  COMPLETION ring.
+
 Sample application
 ==================
 There is a xdpsock benchmarking/test application that can be found at
-- 
2.53.1

