Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564580;
	b=PnuhYhQ5kqfhy8ptkhinsITI2B6j2MuvKQm0OCOxIODHnB7JUFKQmTmnUFyYKiRhxRKa
	 tRyqdQDx1BKjlc1fUI1BVI5hin6GHDwnobT0SdXc6c21WAwynUpZEC5H6rUfLqK9I5/YP
	 l5JovZpMhBWQYtLqIKloVduw3oJpxcy0PgYV6woz/rD+3HjrF1NuGLV3outYZNVutlQm2
	 4Vc3YSBGygxrNqHKv5W4NVANA5jhvKMrFGkaxhbfW/Spz/6JIk0teVvqCCcjALXfZNYTd
	 7jkWKjVvYU0f8nO2YhVpbWDqW1OVy2ghLZbYZL6kgbr0Ptrvjv4GlTg27NFBYg6BJfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564580;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yfJsC7rJZ2U/sDxNpLYTkRLv3qM071K6ICvO0QAFscU=;
	b=PuppS17rDpMNKnPme46QQPEVNbz9C3pTfmJ1JBTVd6Ii3dbrzO0KkEcQMsUlvnrrNpDV
	 55gC3l/poABbk8eSwUz8NUEpoRR0okdZ8D3k9rrAjqtFcJ0Zd1aqY7guzkA0BBWqg3Onn
	 LbkYyA6ldZKzJOKnc1cnGMuHwe0eEuv9tqcLhsE2ynede9U6BxvTwe+5ls3IXvfUcdrjm
	 pl5XVzZDCxt8dZ0GIQqRAOx04iU12vcmd0+G1M59DrrJ9uIVJR8GyA1lcs9hocoMnmIWK
	 n2JQl6g5DYFSgqwq4FInMQm0NmIZ4J/ZgJQquLoQoiX01JwgjKt3REkaB6vo3DrtWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DJp+VpXM;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF29606A31D;
	Fri, 18 Dec 2026 03:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DJp+VpXM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yf
	JsC7rJZ2U/sDxNpLYTkRLv3qM071K6ICvO0QAFscU=; b=DJp+VpXMDrOj3SbS6+
	Y5nO9GtHvBDIcBeC5c6YQy++rs3KbF4emGzigf1+8RLqYzKsywvqshcqOvYvnTXS
	4eGrn6d6hYg8hmWRp9b1ctbVFSIl/rYGGRKV/dRWnJ8eXQmhIoJy/Zzi1DZacHS2
	H/2tuVwZZICuebHcHZCpW7YlI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgCX13CXqCRr6IG8LA--.31398S2;
	Fri, 18 Dec 2026 11:29:28 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH rdma-rc 0/1] RDMA/rxe: fix per-netns UDP socket lifetime races
Date: Fri, 18 Dec 2026 11:29:26 +0800
Message-ID: <20261218032927.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PCgvCgCX13CXqCRr6IG8LA--.31398S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr43Kr4DAF1xJrWxKrWfXwb_yoW5Arykpr
	Z3tF9Iyrn8JF4IvFsxZr4UAryrAFZ7Ja43KF97K34fuan8uF4aqF97KF1UuFyDCrWkWayI
	vFWUur1qkF15ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR2hFnUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hg0cmskqJi+-gAA3P

Hi,

The per-network-namespace RoCEv2 UDP socket shared by all rxe devices in
a namespace can be freed while another "rdma link add" is taking a
reference to it.  KASAN reports a slab-use-after-free in rxe_net_init()
when "rdma link delete" races with "rdma link add"; the socket is freed
by the RCU callback queued from inet_release() in rxe_net_del().

The code used sk->sk_refcnt as a device counter: rxe_ns_pernet_sk4/6()
dropped rcu_read_lock() before returning the socket, rxe_net_ipv{4,6}_init()
then called sock_hold() outside RCU, and rxe_sock_put() decided whether to
release the socket from an unsynchronized refcount_read(&sk->sk_refcnt)
check.  Besides the KASAN UAF, the same race can leak an unhashed socket
or leave the new device without a receive socket.  Transient sk_refcnt
holders (sock_diag, BPF UDP iterators) and dellink racing
NETDEV_UNREGISTER for the same device also unbalance the count.

This patch tracks the attached rxe devices explicitly instead of using
sk_refcnt as a device counter.  The first device attached to a namespace
creates the UDP sockets; the last detach removes them after
synchronize_rcu().  Detach is idempotent and is also called from
rxe_dealloc() and the namespace exit path.  rxe_find_route6() uses the
IPv6 socket only inside an RCU read-side section.

The bug was introduced by 13f2a53c2a71 ("RDMA/rxe: Add net namespace
support for IPv4/IPv6 sockets").  An earlier follow-up addressed route
lookup versus dellink ordering; this patch addresses the remaining
socket reference/lifetime handling.

Testing (v7.4-rc4, QEMU, KASAN_INLINE + RDMA_RXE + DUMMY + IPv6):
- Unpatched baseline with the original test-only msleep in
  rxe_net_ipv4_init(): KASAN slab-use-after-free in rxe_net_init() during
  concurrent rdma link add/delete; the error-path test t04 C also fails
  its teardown invariant.
- Patched kernel with PROVE_LOCKING, PROVE_RCU, DEBUG_ATOMIC_SLEEP,
  DEBUG_LIST and DEBUG_KMEMLEAK enabled: t01, t02 and t04 pass without
  lockdep/RCU/KASAN/refcount reports and with kmemleak clean.
- t03 netns teardown with rping traffic passes on the KASAN build; under
  the full lockdep config the shared mode completed with 0 failures.
- ipv6.disable=1: t01 and t03 pass; t01 also passed 20 iterations without
  any debug delay.
- CONFIG_RDMA_RXE=m: module build, insmod, device create/delete and rmmod
  completed without warnings.

Thanks,
Shirong Zhao

Shirong Zhao (1):
  RDMA/rxe: fix per-netns UDP socket lifetime races

 drivers/infiniband/sw/rxe/rxe.c       |   7 +-
 drivers/infiniband/sw/rxe/rxe_net.c   | 146 +++++-----------------
 drivers/infiniband/sw/rxe/rxe_net.h   |   2 +-
 drivers/infiniband/sw/rxe/rxe_ns.c    | 174 +++++++++++++++++++-------
 drivers/infiniband/sw/rxe/rxe_ns.h    |  15 +--
 drivers/infiniband/sw/rxe/rxe_verbs.h |   4 +
 6 files changed, 162 insertions(+), 186 deletions(-)

