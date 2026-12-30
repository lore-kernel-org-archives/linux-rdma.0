Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613917;
	b=KzV8d/JGh6Ne/4HIrKFGBsIgBB3vdd4yFep8iv8yyAHWIkTpErqdZZE2IuMOqEYRCCrx
	 alrgETWOPMN/vf2QYJgrThiYZ7jJeD36JMxJN+Ces1/ab36irR7B69zA+j8wOvu7r98Rn
	 dHiRqfBrcW14DtFy44IxJJZrPk60LPyJtjoiYuMYqNtqmK1+USJ0HsxM6KgVfu3ZAmjqc
	 oN2Mx6r92lcMo+BCElO1NJ0BGbQfmY3jSgztgMHJ1uGmGmxyR4jwQ3o6FhmztxB9lVDh7
	 AGlCOgn1UfwA/Fn6iM4Ivu3+lOJREk4Fhlu5eA6+W8j3gWn7/cpMLC190AFcXbaEL7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613917;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Date:X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k/Wvtbws5MXTwvZ+VfsVrM6aJGI0rOqv+rpDxOsXJuU=;
	b=y0NT9Q1z74idsR5lL/75SHDu+l/oljoS5LWkEY4jDHg0BZBJCOnnlNIyuKqmovTpEtsV
	 OunE2aTk4swrxNbrZhvwUujJx6odaopQNgvQixAimjGc347szsl6Jm+RXE5thrLgCSMgM
	 dOquUfGyDy59uFCd8P2t22kiO4JqDA4STYn+Ye0jt3YyoqCX9zJ2po3jD/0JAOxEAwlj+
	 /QX4QTl3wYyZpwgtGwqL7XMBLb/AC7VFJwV9qWDyfuOkiQel7vLGX4j61of9ihA4TJ7ln
	 BJyOBRbN3nn3Uahogee8rxuJPx9naRd6aWQ2V9G/tIKNb4N0kHGhjnhm4t30PSdg9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MwYWUl87;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D34D606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 06:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D34D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MwYWUl87
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798613906; bh=k/Wvtbws5MXTwvZ+VfsVrM6aJGI0rOqv+rpDxOsXJuU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=MwYWUl87Ed7l4fd7xy4x7V/o9yY2s8MbVyZ7f2UROoDFEbjTx0PY/UkfLCx7y+7Bt
	 6DU4gpqZiGHszQPd/szoJOMlRriacYjLwv8AivsaTjxKBklNH6pt0EiEOGENSpPbOL
	 TRgkhRjjx7U/0FofkVnlEGbIH969FYdsWiOsm5Es=
Received: from martis.localdomain ([110.178.14.218])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E8318872; Wed, 30 Dec 2026 14:58:03 +0800
X-QQ-mid: xmsmtpt1798613898tysekfnyo
Message-ID: <tencent_38F3EF6FC516A5B43B7E31196971C4A31305@qq.com>
X-QQ-XMAILINFO: OCFp/INjZHGKnyqDB4VkEp8P9VYQKFWexCylA+Go281EYLIl2Ppbz9OqTv41N1
	 DDMnf10MceWy7c3gd3qpAvSovhSXQp2QeHqONZvatId2BPkqdIEXoq3nkPRRXJHIohqjZBd2AdWq
	 0EM7BOVZXN5BBJu650KzDWJQaRxepNqN6yBjYAidWdWIlCCqqZoKZ7UDQSJ01V/aHZwrz2GpYVxP
	 uHUH3DPiObO01NZ+F0ULPKqJC0d93PT7AmGsCqj4L94xY0SGj4CpQvczcbkl8e3qJyVEkPSvi1G3
	 avg3sgWkAXy5cTHpFcbUgxk0x7711JE4EPtdef4kHExyY6vbLB1IapagMbndhJit/cfX2/iYXl7z
	 BcqEtaxvsy//fLgwB6y8p+qUxSMh+qJ0im1YOSvJybS9Go6HcabNJHVPbS6YjvSGmL3PeuO0zkMj
	 FNErCx41oNLejuME9RkiDD0Jsq0e4BjqI/Ot/b56MB4kxZ+/PEaJN+mJhjoTYzeP0m/O3uYRS7HJ
	 18i++wsKWxjAWp6Gx3g8XxDA+5AuegSfQPoylnuZjaB5jNETspPUdhJOhB95L3YfwUE/qW7z62Cn
	 CuWI8G/c/wEeLsVSlJB4e/4OBEqSwAklBRaH+UKULNJj7fW7dms+2gTzvrQv8Vb4/A+yCFXWrgSV
	 BXOBfvEAiUTKSxz9nEyXBzK6tPCaGwkdcKUI2/YWkk98t2x28wKctc2xo+e+ywHQsUfeeWP1syqH
	 zU1QSS9z5fSGvsT+sthX2TOgxZ+rqPQl/mAgZ+mdFhDmHeoSQqg1Dw/Tei2+NqwpBnja4BsX1na+
	 /Od7AfGU+FXqrKhxBDBTw4GVJ5uotis1uO7Ih517Xb9xn2nRuPzoX88433m1Gexpey3jCGNsEPS4
	 XdezGjJXe8/c/q/hYCUQ/PMFoY6UXDzm+1INCEKIgnstuxlEPMSs72q6hR6egxHMPHGkzcxjWVlU
	 yoabtVcICNWOw5jo49uCYsONwbTGUXxnziBlLSkjB9LkC/1byo9RbJgS3R4jdvNJhgmFXdNhF82C
	 MUpWR4ZGqTwJxPQ+0xkcyN8nC1XUUGWCCXipjybd7CIK6pElqDwZleL83wK7CFd18lWsGgJg==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Haoxiang Lin <1328216639@qq.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>, linux-rdma@vger.kernel.org, Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Shirong Qu <qc_n3ep@outlook.com>
Subject: Re: [PATCH rdma-rc v3] RDMA/rxe: check ndev->addr_len before dev_mc_add/del
In-Reply-To: <0fbb86c1-d4fc-4cee-beae-0b6072b79831@linux.dev>
References: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com> <0fbb86c1-d4fc-4cee-beae-0b6072b79831@linux.dev>
Date: Wed, 30 Dec 2026 01:58:20 -0500
X-OQ-MSGID: <179861390018.43783.5162950509367495770@qq.com>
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

Hi Yanjun,

Thanks for the review.

To clarify, this patch is not trying to add or promote RXE support over
non-Ethernet devices. The motivation is purely defensive: rxe_newlink()
currently only rejects VLAN devices (is_vlan_dev(ndev)) and does not
check ndev->type or ndev->addr_len, so binding RXE to a non-Ethernet
device with addr_len > ETH_ALEN succeeds today and triggers a kernel
stack out-of-bounds read in rxe_mcast_add()/rxe_mcast_del().

Concrete example we tested in a VM:

1. Device name and type:
   ip6tnl0, an IPv6 tunnel device (type ARPHRD_TUNNEL6, addr_len == 16).

2. Binding steps:
   modprobe ip6_tunnel rdma_rxe
   rdma link add rxe0 type rxe netdev ip6tnl0
   After that, calling ATTACH_MCAST via uverbs reaches rxe_mcast_add()
   -> dev_mc_add(ndev, ll_addr), which reads 16 bytes from the 6-byte
   stack buffer ll_addr[ETH_ALEN] and exposes the 10 extra stack bytes
   in /proc/net/dev_mcast.

3. Use case:
   There is no intended production use case for RXE over ip6tnl0.
   Because rxe_newlink() allows binding to any non-VLAN net_device (and
   rxe_init_device_param() even clamps addr_len with min_t(..., ETH_ALEN)),
   a privileged user or misconfiguration can create this link today, and
   tun/tap devices can also change link type via TUNSETLINK.

Would you and the other RDMA maintainers prefer rejecting non-Ethernet
devices (or ndev->addr_len != ETH_ALEN) up front in rxe_newlink()
instead of returning -EOPNOTSUPP in rxe_mcast_add()/rxe_mcast_del()? If
so, I am happy to update the patch in v4.

Best regards,
Haoxiang Lin

