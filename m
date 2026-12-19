Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672116;
	b=RfRp1f+j3Xxbm6nBvRdIsmwxRZWDgCEFIsKzMfCKkJkjhQb5kDkUj+Sxfg+v878Y1ipL
	 N2qRvw8p/RlhHsggxysXuyNmIzzi3yXLulrnqwKvwjw8PadkhfZNE1haq7QO57S4ZIeZc
	 C0vMFBbggcQ/rzAYkK6WHyxENx1iN2FNvQmZeYKRsI0ShUiRFGJoI1WQ177HcRgGyDqwU
	 K4QAE/3G5CCHpq1pcWJLX71yS1T0bcuggBFq5RxmhMVcnkQFdv6w9iNr0cEM3aAc4Joeh
	 MwZEgzVEgPIav2nF/+pI/FGKOmKjRGhn89gtp50xN/jnCuoIioJX2vJh1bftWSousog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CIySk6BGe16cjB3j7ckL8KRjEWc6caKms6WDnzUN6Lo=;
	b=V2M7QJdGfG2NLAbW1/z22VeNErPFoHX8uzqVPjghlRGkTgoSqbVA+LAWJZxwkRjTEhW0
	 j6uFeJ2rD8Ga1DSBydNVrJbD/IWxH39yAQ7+y8YG3hat198iojJ6SnOQXvORpdtNOgi2h
	 n//IRRL8mC+5qlOiQmHMODJ/tHlmGUagJreiPZ0junk/xccdEMZSgggATlBHrLBpGLpvL
	 kKlQW894XUgP25OPnlHnc+Vj8rt0E1J0+mwxS09AoyQI/vTjAySMJcdWEXW/BS0qB1IVV
	 +Njgw/KsLINCJNKM4ms1HhiLJLYKofnBHZXEJTBt7xSDwhVcm80x+enTcXYSsROyl4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D3LXgohB;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292B6606A336
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 09:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292B6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D3LXgohB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=CIySk6BGe16cjB3j7ckL8KRjEWc6caKms6WDnzUN6Lo=;
	b=D3LXgohB3tCCk/AcU0DCLIg9lWnSBaI3bTscKDtSDVAGuRg/LwTUc24DsrwSJX
	chOvFzRTx+8NotbplACkJCOKDfEIh5SH7qAAISDIpoa4UGaD/nGkmcI6bgvoOmZ8
	tQVi3oOSUV4MbR3wuiogcQt6DMMBL/dp1ItCBu5dETKmo=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3f7+hTCZray8ZPg--.4032S2;
	Sat, 19 Dec 2026 17:21:37 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Subject:
 Re: [PATCH rdma-rc 1/1] RDMA/rxe: fix per-netns UDP socket lifetime races
In-Reply-To: <sashiko-outbox-278956@kernel.org>
References: <20261218032927.18-1-shxzhaosr@163.com>
 <20261218032927.18-2-shxzhaosr@163.com> <sashiko-outbox-278956@kernel.org>
Date: Sat, 19 Dec 2026 17:21:37 +0800
Message-ID: <179767209793.17.13516065509988317459@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3f7+hTCZray8ZPg--.4032S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF45Gr17Ww4DXr1rXr15CFg_yoW8KrWxpF
	Wrt3WDtF4Dury093WDWFW3X348XryrGFWUJryrKayUuFs8urWSvFWfKw4Uua4Yyr48G3yD
	Xr4Fqwn7uF48JFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zE75rcUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QKf3WsmTKLzgwAA3+

Thanks for the review. All three findings are valid. v2 is being sent as
a new thread ([PATCH rdma-rc v2]) and addresses them as follows.

> [Medium] RDMA/rxe: struct net UAF and netns mismatch in
>   rxe_net_add()/rxe_ns_attach()

Fixed. rxe_net_add() now reads dev_net(ndev) and calls rxe_ns_attach()
under rtnl_lock(), with a temporary maybe_get_net() reference held while
the device is being created.  The reference is dropped after rxe_add()
and the post-registration namespace check; keeping it for the device
lifetime is not an option because it would prevent cleanup_net() from
running while an rxe device is attached.  The post-registration check
compares rxe->ns_net through rxe_ns_has_moved(), which takes
rxe_ns_mutex, because rxe_ns_detach() on the dellink path does not hold
RTNL.

rxe_add() cannot be called with RTNL held: it reaches ib_get_eth_speed(),
which takes RTNL itself (lockdep reports a recursive rtnl_mutex
acquisition in local testing).  Instead, after rxe_add() returns, v2
takes RTNL, rechecks dev_net(ndev) against rxe->ns_net, and if ndev moved
before rxe became visible to the NETDEV_UNREGISTER notifier, detaches and
attaches the socket membership to the new namespace.  A move after
registration is handled by rxe_notify() -> rxe_net_del() as before.

> [Medium] RDMA/rxe: global rxe_ns_mutex stalls cleanup_net() and RTNL
>   during teardown

Fixed for the slow part.  rxe_ns_release_socks() is split into
rxe_ns_unpublish() (atomic clear of the socket pointers under
rxe_ns_mutex) and rxe_ns_finish_release() (synchronize_rcu() and
udp_tunnel_sock_release() after the mutex is dropped).

> [Medium] RDMA/rxe: O(N) synchronize_rcu() on teardown and unnecessary
>   wait without sk6

Fixed.  Only rxe_sk6 has lockless readers (rxe_find_route6() under
rcu_read_lock()); rxe_sk4 has no lockless readers, so
rxe_ns_finish_release() calls synchronize_rcu() only when sk6 is present.

Testing: v2 was built with W=1 against v7.4-rc4 (KASAN=y,
PROVE_LOCKING=y, DEBUG_KMEMLEAK=y, DEBUG_LIST=y, PROVE_RCU=y,
DEBUG_ATOMIC_SLEEP=y) and tested under QEMU/KVM: t01 add/delete race,
t02 multi-device stress, t03 shared/exclusive netns teardown, and t04
error paths all pass; no KASAN/BUG/lockdep/refcount splats.

Thanks,
Shirong

