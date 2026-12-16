Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434891;
	b=QND253cQhrYTx/F22XJd8kEAgNc41SeKxNhTOTMul3SUC3ETWw7MDYVsxnNRLGt3Aurw
	 ENFIgiA3anpqf2KZINbabcWm8blLqRUPFKebIxF3uZYr/xlBGgt05vP6AKVLSlNn8YiBe
	 FRKAA1I6US3YiOvf9FWf5QwGeDvaAmLcwzmCrN+H1O1DCV8ES8xD9bHFgXitfzjdhcaHJ
	 uv9SKekP+WqA3RsAjWTPwFH8sJVGrG+EfB1+AZ/BJvsn1KZ2PB07FR0445lhPp/Ohrdjc
	 J0mcP3FOFSTfL4RpPwu93awAF6O9BVMXTgVGgjTeZYNgap+zcnoavSYXRLvdnR1hPdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2QdImg0N2r75TqjsrDi4jqJ+6j60Dk+SMNdkMzex06A=;
	b=GFaQ4sXMjl1/Na0yj2OJh6mxpKKLK881yq84XekSKDDF6K9Q6Uyx2kT9POrH+JYazHlu
	 PAjCGqe1Dfl+0H0ulpfUBmQaUVQdxX1gAjzgY1jtF3ACGSXxcsvm9bbvSjXEhusUB8ant
	 gAASwyJZRzKZY+p6fvO48K4xfmSmHZUGmVMj5SiG3lGg7+jDd9MIN33F1VK5Po0934N3O
	 tU7VAxoegyU4s6y0fyEtyJxu1ZxyXndEvLZm2fx6auMAkMBaPrWu82WLEhit3y2+wX/lw
	 746UaEOez4JtSsmX5UKALBaE2Klvj42OsgXgrolSCKNo5SH06rIdmCzCAmIJQOLNSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsKbCwbq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD860606A31D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsKbCwbq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9D41F01562;
	Wed, 16 Dec 2026 15:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434891;
	bh=2QdImg0N2r75TqjsrDi4jqJ+6j60Dk+SMNdkMzex06A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EsKbCwbqtKHvIrP65SBwYWQbkspJGKMOTDr5FeLiTs/K0f2j8PV85Hz7T7GHkwgak
	 WMROCk04p4wBW9RAAmCseNoMK6dx6HmiFJ+eNxZlbJhmsAeHReNl2WcKUXMgQsbEov
	 rLAmTyJshcD2COPgTUWNHGeogK7EpyCtKxc9bel5o6hQQ/OFvhl7sobU0QW9o4BA44
	 001fIjLS6Y3OTZ6EkysxroV2aCP2b2zW0md/iFPgpm4TBlxmTD5Nj80ue4vKM+oXV/
	 LKibRxVW6gOOwFx+Io/0hGwNdYPOnQKI9wCuEdgWSd6XN3Yq8Y7R+a21y74HRcrGsu
	 CLT04viM60ZkA==
Message-ID: <sashiko-outbox-273322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: annotate data-races around dev->flags
Reply-To: sashiko-reviews@lists.linux.dev
To: Eren <manbing3@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215152734.1478335-1-manbing3@gmail.com>
References: <20261215152734.1478335-1-manbing3@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:28:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: commit message misstates dev->flags locking and cites
  __dev_set_allmulti()
--

commit 5d80d874ccf37f04d8359c21d5ad32d6e72f1e76
Author: Eren <manbing3@gmail.com>

net: annotate data-races around dev->flags

This commit annotates writes to dev->flags in netif_set_up() and
__dev_change_flags() with WRITE_ONCE() and reads in netif_is_bond_master()
with READ_ONCE() to address a KCSAN data-race report.

> All writers of dev->flags are serialized by RTNL, but some readers do
> not hold it. For example, the RoCE GID code reads dev->flags through
> netif_is_bond_master() from a workqueue under rcu_read_lock() only.
>
> __dev_set_promiscuity() and __dev_set_allmulti() already update
> dev->flags with WRITE_ONCE(). Do the same for the remaining plain
> stores in netif_set_up() and __dev_change_flags(), and use READ_ONCE()
> in netif_is_bond_master().

[Severity: Low]
Is the commit message accurate about dev->flags locking?  For ops-locked
devices where netdev_need_ops_lock(dev) is true, netdev_work_proc() acquires
only dev->lock via netdev_lock_ops_compat(dev) and runs netif_rx_mode_run()
-> __dev_set_promiscuity(), writing dev->flags without holding RTNL.

Also, __dev_set_allmulti() no longer exists; the function is
netif_set_allmulti().  And netif_set_up() and __dev_change_flags() are not
the only remaining plain stores to dev->flags on registered devices, since
other runtime stores remain elsewhere (for example in bond_main.c).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215152734.1478=
335-1-manbing3@gmail.com?part=3D1
