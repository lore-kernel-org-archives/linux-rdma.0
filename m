Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601189;
	b=IRgOJNyAva+QAvvRB4eLcrVcC67yc1jlxmF10tfbzdexnKzoaE3PGP2tsGc6rVhGZqaz
	 WWRTd0e4Sjv+hup10sl0jQQeenwXwIjD6/qtnU57LbQ5A5NJPbwaay/AdKj0KlwTnNGiU
	 HI/8RuaaiboTALjI/nCxA7Nni3UkO9vYTLduXNa8qpCXuCLTu0NW59kusJa+EUdIpRCJX
	 4JB0FisRfhb6RVWn2/ALOxx1Q/gOf0ukHMz9akBEccZEiMsT0bVR2ctC9Tk1sCdEhxQIm
	 pyx+nbPlZCzKml/ATn64T7RuNe2MF31Gf8xw8G9GRy04WcPR5LxNOE6xN4HXr4OEIxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lt6Bq8cksi6KyRxwSDvb1MYP/FJkw/EUI1cUvfXoq9w=;
	b=5FKViCxzaQzonGnT6U9lmB5BuWIFt8D+n6Rq1aYYlthcfrkSZt0XhFGWGYG49GINwq8F
	 8R5UDR2ppmRW9tz2OarQ/fgp/TL4wPbd93nTWfeT/e5RpKl2R2wlevp4Zyo/vU4X+Yi1q
	 5mikJD97XMBsKvCj9cF5QzXefUEo/f+gfSdeULAQhAsNvQgcDTj/pJSB+E5PDG+ZFQbYH
	 cGAa7qN7GbhzN39GtcdB7po+PKd9QztZ5ra2Gt7Z0DcjO78DBaFpfSIPZOpZWlhoiFSpz
	 VXDNUAGzZ9aUikikA9wsm2UBptj0PTaEudzZUhm+6dd8oGvL8fuf4lnLIm7mpHjSHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp3Lwl8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0935606A32D;
	Fri, 18 Dec 2026 13:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp3Lwl8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956671F000DB;
	Fri, 18 Dec 2026 13:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601189;
	bh=Lt6Bq8cksi6KyRxwSDvb1MYP/FJkw/EUI1cUvfXoq9w=;
	h=From:To:Cc:Subject:Date;
	b=Cp3Lwl8kJ1Z+55JFmcciiQrvQQhhEVXJpPky6+Eskk5YmSWN9GP1gqRwo1VbiTtyi
	 znS2rYJrxlXDqsISV2PcguivyxLual3L6UvgGM2aILC8y/9DfYyBh2tla5Nu+W/Ask
	 H9cwfQLDWKpCK5HGjRxR94Fk0cq8HtsFL3RyFp0YwH2lraoeoPQCaCgPc1BW1sGSi1
	 S2fGaN1A7LA3tJfDVxJOghwUO+Sl1BBmLkFlYQ8hHus9RQTGLw9ItVVwUJ9cvTxS0D
	 YcFgAYh96khhNnPXj+ImITqDhmaMYk/h2P4DqAvYzMdU14N1G7fvYZiODsqekuHY4l
	 kwLN5ejBt7z/g==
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
Subject: [PATCH net-next v3 00/15] xsk: Return UMEM chunks explicitly
Date: Fri, 18 Dec 2026 14:38:25 +0100
Message-ID: <20261218133846.1145413-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Nothing brings out the holiday spirit like zero-copy!

AF_XDP zero copy fills one UMEM chunk per buffer, at the UMEM
headroom, and each RX descriptor gives its chunk back. Drivers carry a
second RX path for that layout, and cannot use their own buffer sizes
or pack small packets into a page.

This series adds explicit chunk return. With XDP_UMEM_EXPLICIT_RETURN,
the device lays out buffers in the chunks as it does in pages, so a
chunk may hold several buffers and a packet may span chunks. A chunk
comes back on a descriptor with XDP_RX_CHUNK_RETURNED, or without one
once the UMEM stops backing the queue.

The chunks back the RX page pools of the bound queue through an AF_XDP
memory provider, so drivers need no AF_XDP code. fbnic and mlx5 add 41
and 131 lines to handle buffers as netmem and refuse settings that the
provider cannot take. A native XDP program redirects packets to the
socket. The kernel keeps nothing in the chunks, as userspace may write
them at any time.

The provider takes no lock. The driver uses the buffers of a queue
from one context at a time, and passes them only to the socket of the
queue. XDP_PASS and XDP_TX of these buffers need a copy, which a
follow-up adds. Sockets transmit in copy mode only.

Performance on 50 Gb/s links with preferred busy polling (application
and NAPI on one CPU), 4 KiB chunks and an untouched payload, against
net-next with the whole-chunk series. Each value is the mean of 3 runs
on each of 3 boots (mlx5) or 2 boots (fbnic). Mpps at 66 B, where the
generator offered 61.0 Mpps:

                    native XDP_DROP   explicit   classic zero copy
  MTU   NIC         base      v3      return     base      v3
  1500  mlx5        30.86     30.02   17.31      23.23     23.29
        fbnic       37.48     37.94   26.68      n/a
  5000  mlx5        38.02     36.96   18.27      cannot bind
        fbnic       37.58     37.91   26.91      n/a

Gb/s of frames at 1500 B and 5000 B. The generator offered line rate
(4.10 Mpps) at 1500 B and 99% of line rate (1.23 Mpps) at 5000 B,
where packets take two or more buffers. Only native XDP_DROP of v3 on
mlx5 at 1500 B falls short of the offered load, by 0.5%:

                    native XDP_DROP   explicit   classic zero copy
  MTU   frame NIC   base      v3      return     base      v3
  1500  1500  mlx5  49.2      49.0    49.2       49.2      49.2
              fbnic 49.2      49.2    49.2       n/a
  5000  5000  mlx5  49.2      49.2    49.2       cannot bind
              fbnic 49.2      49.2    49.2       n/a

The full branch, with bnxt, zero-copy TX with explicit return and the
follow-up optimizations, is at
https://github.com/fb-bjorn/linux/tree/xsk-er-v3-full.

Dependency: "xsk: Give zero-copy multi-buffer pools the whole
chunk",
https://lore.kernel.org/netdev/20261218081905.831289-1-bjorn@kernel.org/.
Without it, XDP_ADJUST_TAIL_GROW with explicit return fails on fbnic.

v2: https://lore.kernel.org/netdev/20261204162723.755897-1-bjorn@kernel.org/
v1: https://lore.kernel.org/netdev/20261124112707.118678-1-bjorn@kernel.org/

Changes since v2:
 - after Mina, the provider keeps its own view of the UMEM, and
   struct net_iov_area and the provider ops stay as they are.
   "XDP-only" is now "AF_XDP memory provider";
 - the mlx5 restart patch is split in two and v2 patch 13 is gone
   (Dragos). Patch 11 follows the new TX SQ drain. The
   AF_XDP-only PTP, TX port timestamp and HTB checks are gone;
 - the selftest has a BIND_BUSY case, waits with poll(), and skips
   the new cases on a kernel without explicit return;
 - af_xdp.rst is a third shorter;
 - fixes from Magnus, Alexander, Dragos and a machine review, listed
   in each patch.

Björn Töpel (15):
  xdp: Read AF_XDP provider buffers through the socket
  net: Let AF_XDP memory providers back queues
  page_pool: Let memory providers take back net_iovs
  xdp: Run programs on AF_XDP provider buffers
  xsk: Back a queue's page pools with UMEM chunks
  xsk: Deliver packets and return chunks explicitly
  xsk: Receive with explicit chunk return
  xsk: Drop references of a run of buffers at once
  eth: fbnic: Receive into AF_XDP memory providers
  net/mlx5e: Skip AF_XDP provider RQs in the wait for posted WQEs
  net/mlx5e: Close the old channels first with AF_XDP providers
  net/mlx5e: Receive into AF_XDP memory providers
  net/mlx5e: Release AF_XDP provider pages earlier
  selftests: net: xsk: Test explicit chunk return
  Documentation: xsk: Describe explicit chunk return

 Documentation/netlink/specs/netdev.yaml       |   8 +
 Documentation/networking/af_xdp.rst           | 193 +++-
 Documentation/networking/netmem.rst           |   7 +
 MAINTAINERS                                   |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/en.h  |   5 +
 .../ethernet/mellanox/mlx5/core/en_ethtool.c  |   8 +
 .../net/ethernet/mellanox/mlx5/core/en_main.c |  81 +-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |  49 +-
 .../net/ethernet/meta/fbnic/fbnic_ethtool.c   |  12 +
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c  |  35 +-
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.h  |   8 +
 drivers/net/netkit.c                          |   2 +-
 include/linux/netdevice.h                     |   2 +
 include/net/netdev_queues.h                   |   2 +
 include/net/netdev_rx_queue.h                 |   5 +
 include/net/netmem.h                          |  22 +-
 include/net/page_pool/memory_provider.h       |   3 +
 include/net/page_pool/types.h                 |  32 +-
 include/net/xdp.h                             | 114 ++-
 include/net/xdp_sock.h                        |   8 +
 include/net/xsk_buff_pool.h                   |   3 +
 include/net/xsk_mp.h                          |  32 +
 include/uapi/linux/if_xdp.h                   |  21 +-
 include/uapi/linux/netdev.h                   |   1 +
 net/core/dev.c                                |  42 +-
 net/core/filter.c                             |  50 +-
 net/core/netdev_rx_queue.c                    |  91 +-
 net/core/page_pool.c                          |  69 +-
 net/core/xdp.c                                |  41 +-
 net/ethtool/rings.c                           |   5 +-
 net/xdp/Kconfig                               |   1 +
 net/xdp/Makefile                              |   2 +-
 net/xdp/xdp_umem.c                            |   5 +
 net/xdp/xsk.c                                 |  90 +-
 net/xdp/xsk_buff_pool.c                       |  38 +-
 net/xdp/xsk_mp.c                              | 934 ++++++++++++++++++
 net/xdp/xsk_mp.h                              |  21 +
 tools/include/uapi/linux/if_xdp.h             |  21 +-
 tools/include/uapi/linux/netdev.h             |   1 +
 tools/testing/selftests/drivers/net/xsk.py    |  51 +-
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 660 ++++++++++++-
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  11 +
 .../selftests/net/lib/xsk/xsk_xdp_progs.bpf.c |  40 +-
 .../selftests/net/lib/xsk/xskxceiver.c        |  68 +-
 44 files changed, 2776 insertions(+), 119 deletions(-)
 create mode 100644 include/net/xsk_mp.h
 create mode 100644 net/xdp/xsk_mp.c
 create mode 100644 net/xdp/xsk_mp.h


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.53.1

