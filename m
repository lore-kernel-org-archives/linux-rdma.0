Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727762;
	b=pzZ2zNUigw7D+8Y+e5fYZJBJB8XNY+WEdUy+E/ZAl2dn6RENCTQsMyINNJfiCloyA0qK
	 8OW05GBQVks4d2jjX1QBZA1lSFz2vu0twWFNsqF9TBfcbUPKnFbx+K02ZsdzQR/3MmHA/
	 qyhsooE/M0zYyvCkHRc6QwmIgxg4vwgelMU+2wMVq2DrcmqaIR1GF/1kS9M4xUswVCrH/
	 5kMHa7u6C3K5yluPxPnYljSRdT4oYDYCtAsm3W+alb7+a8pb/zr/Ro4zFLX61IdxCox5T
	 CggMjtbiqvyFHYP8Cj8+GGtIiTHqhvUaKtpCWYaJbH3q7ynunTBvvx88nvGiR/Axmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z+816wiVUUX5t1orpbUVQqZSAlB7v6Hdt6WXNOoXTIM=;
	b=COTxUQoLi7D4vv+fKQzeYR+7BDB9djizjPNNQhEBq0rGl+3RtsxAO/YTPAUkUZeYemqw
	 tTXJUN05yp6xRPaKArfYQ86MDpBjr/qFeDhoqkXWCwZn2g6IQVcVyQgsd/tVim8PJjHZ2
	 6FPWDAIw8cCvFabygC+oYYFi3v85+7sHN0Cb4TG4fgWDaBXusmVXhEYfFJYjjnTQyU3I2
	 1uqu/ewrdpPCLmhkzC0gbjBSAjb4BduLMKMxDprlH/dP7lJgDtT66wNlnA1eHJmmG8iiv
	 HcDmb42JRBJAqvnshMEwWyTfl6AK7+HHiHrY7sylow0Qec1sA51XDh1f0UcZCmbDMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoO3NgTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BACE606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 11:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoO3NgTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F6D1F0092B;
	Tue,  8 Dec 2026 11:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727761;
	bh=Z+816wiVUUX5t1orpbUVQqZSAlB7v6Hdt6WXNOoXTIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QoO3NgTMzwfoytdtN3NycXQdedhbIWm8ihbSdQ3XydYGXFYvpKzoA+ujIdeoISub/
	 AHYi1kr0VAzlrtYY7LamNO9DlAIgJOoRhzFIXVR0sibwBH4FPEhXS1TKaRfF7/W+dm
	 Hmcapxiuo+mvVSXHHvvvkOq/eCjjxfNx839KUoStX7Zc37tvInKBUP14SCBCFEfgz0
	 Kh69YIQFb4dH1s9+wx1k2xI2CI5Fu2Om3iK5ZWhCNUMnzdeEiSkKWE5HHyEHsgimP0
	 ECHhWJ5J33FUt/liwVgktbTafA35sh86bZ1E89PDPGFTFw7h5Mt17YU1T/W27vXjCv
	 0ywgWXrzCoztA==
Message-ID: <sashiko-outbox-256247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/ipoib: Check that a new child's parent is
 an IPoIB device
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <CAJ3pJaXDzGoEMJ_0YTjzo42Ka3vMrjU4Bzavcg8no4=HUi-FhQ@mail.gmail.com>
References: <CAJ3pJaXDzGoEMJ_0YTjzo42Ka3vMrjU4Bzavcg8no4=HUi-FhQ@mail.gmail.com>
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
Date: Tue, 08 Dec 2026 11:02:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/ipoib: broken Signed-off-by trailers and duplicated commit
  message
--

commit fe8d7b3e14e85dc45d1e4edd8521880d554d2594
Author: =EB=B0=95=EC=83=81=ED=98=84 <z2ad0nam@gmail.com>

> RDMA/ipoib: Check that a new child's parent is an IPoIB device
>
> Hi Jason, Leon,
>
> The patch is attached as a plain git format-patch file, because I am
> sending from Gmail web, which turns tabs into spaces and would break it
> inline. It applies with git am on mainline 36727e33dc6a and on rdma
> for-rc; the changelog is copied below for quoting.
>
> ipoib_new_child_link() only checks that the IFLA_LINK device has type
> ARPHRD_INFINIBAND before it treats the device's private data as struct
> ipoib_dev_priv. The type alone does not identify an IPoIB device: a TUN
> device can be given any link type with TUNSETLINK, and a bonding master
> takes the type of its slaves.
>
> An unprivileged user can create a TUN device in a new user and network
> namespace, set its type to ARPHRD_INFINIBAND and request an "ipoib" link
> on top of it; rtnetlink loads ib_ipoib on demand for that. ipoib_priv()
> then returns a pointer read from the TUN device's private data, and the
> ca and port fields behind it are passed to ipoib_intf_init(). On
> mainline at commit 36727e33dc6a ("myri10ge: fix arm64 build error"),
> with KASAN and run as uid 1000, this ends in a general protection fault
> in rdma_init_netdev():
>
>   Oops: general protection fault, probably for non-canonical address
>   0xdffffc0000000019: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x00000000000000c8-0x00000000000000cf]
>   CPU: 1 UID: 1000 PID: 105 Comm: python3 Not tainted
>   RIP: 0010:rdma_init_netdev+0xa2/0x140
>   Call Trace:
>    ipoib_intf_init+0xa8/0xe70
>    ipoib_new_child_link+0x265/0x4f0
>    rtnl_newlink+0x1194/0x1f30
>    rtnetlink_rcv_msg+0x732/0x9e0
>    netlink_rcv_skb+0x11d/0x350
>    netlink_unicast+0x68f/0x940
>    netlink_sendmsg+0x815/0xf50
>    __sys_sendto+0x33a/0x390
>
> Also require the parent to use the IPoIB rtnl_link_ops. ipoib_add_port()
> sets them on every IPoIB parent before registering it, and child
> interfaces have them as well, so the IPOIB_FLAG_SUBINTERFACE check that
> follows still sees child devices. With this change the request above
> fails with -ENODEV.
>
> The problem was found, and this patch and its description were written,
> with the help of an AI coding assistant (Claude, claude-opus-5-5). It
> was tested in QEMU (x86_64, KASAN, CONFIG_INFINIBAND_IPOIB=3Dy, no
> InfiniBand hardware) with a reproducer that runs as an unprivileged
> user: without the patch it triggers the Oops above, with the patch the
> request fails with -ENODEV and RTNL stays usable. Creating a child on a
> real IPoIB parent was not tested.
>
> Fixes: 9baa0b036410 ("IB/ipoib: Add rtnl_link_ops support")
> Cc: stable@vger.kernel.org
> Signed-off-by: TODO-OWNER: review the patch, then replace this line
> with your own Signed-off-by
>
> The reproducer is a short Python script. I have not posted it here; I
> can send it to the maintainers privately on request.
>
> Refusing ARPHRD_INFINIBAND in TUNSETLINK, as was done for the IEEE
> 802.15.4, 6LoWPAN and MCTP types, would also stop this particular
> reproducer. I went with the IPoIB side because the parent check also
> covers devices that get the type some other way, such as a bonding
> master.
>
> Thanks,
>
> Sanghyun Park
>
> ipoib_new_child_link() only checks that the IFLA_LINK device has type
> ARPHRD_INFINIBAND before it treats the device's private data as struct
> ipoib_dev_priv. The type alone does not identify an IPoIB device: a TUN
> device can be given any link type with TUNSETLINK, and a bonding master
> takes the type of its slaves.
>
> An unprivileged user can create a TUN device in a new user and network
> namespace, set its type to ARPHRD_INFINIBAND and request an "ipoib" link
> on top of it; rtnetlink loads ib_ipoib on demand for that. ipoib_priv()
> then returns a pointer read from the TUN device's private data, and the
> ca and port fields behind it are passed to ipoib_intf_init(). On
> mainline at commit 36727e33dc6a ("myri10ge: fix arm64 build error"),
> with KASAN and run as uid 1000, this ends in a general protection fault
> in rdma_init_netdev():
>
>   Oops: general protection fault, probably for non-canonical address
>   0xdffffc0000000019: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x00000000000000c8-0x00000000000000cf]
>   CPU: 1 UID: 1000 PID: 105 Comm: python3 Not tainted
>   RIP: 0010:rdma_init_netdev+0xa2/0x140
>   Call Trace:
>    ipoib_intf_init+0xa8/0xe70
>    ipoib_new_child_link+0x265/0x4f0
>    rtnl_newlink+0x1194/0x1f30
>    rtnetlink_rcv_msg+0x732/0x9e0
>    netlink_rcv_skb+0x11d/0x350
>    netlink_unicast+0x68f/0x940
>    netlink_sendmsg+0x815/0xf50
>    __sys_sendto+0x33a/0x390
>
> Also require the parent to use the IPoIB rtnl_link_ops. ipoib_add_port()
> sets them on every IPoIB parent before registering it, and child
> interfaces have them as well, so the IPOIB_FLAG_SUBINTERFACE check that
> follows still sees child devices. With this change the request above
> fails with -ENODEV.
>
> The problem was found, and this patch and its description were written,
> with the help of an AI coding assistant (Claude, claude-opus-5-5). It
> was tested in QEMU (x86_64, KASAN, CONFIG_INFINIBAND_IPOIB=3Dy, no
> InfiniBand hardware) with a reproducer that runs as an unprivileged
> user: without the patch it triggers the Oops above, with the patch the
> request fails with -ENODEV and RTNL stays usable. Creating a child on a
> real IPoIB parent was not tested.
>
> Fixes: 9baa0b036410 ("IB/ipoib: Add rtnl_link_ops support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park , z2ad0nam@gmail.com

[Severity: High]
Both Signed-off-by trailers are malformed, so the commit lacks a valid
Developer Certificate of Origin sign-off and cannot be merged as-is.

The commit message includes email cover-letter text followed by a second
copy of the changelog and trailer block.  The first block contains an
unreplaced placeholder line, and the second uses a comma instead of angle
brackets around the email address.

Dropping the cover-letter text and duplicate changelog, and using a single
valid sign-off would fix this:

  Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJ3pJaXDzGoEMJ_0YT=
jzo42Ka3vMrjU4Bzavcg8no4=3DHUi-FhQ@mail.gmail.com?part=3D1
