Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691806;
	b=gZHCyuKrlih7hbmflwK3LYgOtUJoA0ckYg4poGQZ6FleFOUw4uFGxQlPps4qxpEGy5Qd
	 RL1ZskF1nplPv8ejytXeSZHlaArZWPspILnHej2YPzcqDvBg/WW4F0l6IfBbK9vY7HiV6
	 xzJrus29z+3VWvgXdkvcI2tzsNGat3OZnG4rW4dbqsZ9cwcLJzRfbjCyqk4fyeLVHuW1A
	 GPR4T+EBZxXjM95KWcMXSuXrjWaKcFprZTCeiJ/emKGzjhKc8WxNEalEGPzW8NYD0fyrl
	 YrdTa0oLrKjmzyw+/rxncZ8IAVDqWMlVtkNcHk2C2kAGzJA8+47EuM7zqRyJC0bdbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0TNZWy+ilgorp3N4AMJ6E2w2a96XPE0Tn43xoCbYxHQ=;
	b=qX7C31Mo5U888Cd1VsFmYN+G7BVn2mJZK6tcnqV8BnY8pwlg84Cq2ZY6miOeRP15BXka
	 nMQlEQSZXb3PZj6bUvagm6Wu/uD5nQSw1eX7dawcBuXjjdX7OUpwM0V4cR3yYcR0MASqH
	 HVkepdS41J5rY/X9JLPZNHn2exT+lmd9Wc5Z2sPb0bfK9Q9hmD8I5Z/eHR9dGn38IySjY
	 5gRVjL+gJDavWxno6aWLSr2kAU7Fm2PbrmiOQHGBvSBY61CiAZOU+aNtPQ++yB4TZevWV
	 HHjN3Lju7JEg+AEYzKX93EUB8ZherWTstgf6cE72JQPd4HObxGd26KauS7d+6fFOPmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCHNmbXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D23606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 01:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCHNmbXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382CC1F00A06;
	Tue,  8 Dec 2026 01:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691806;
	bh=0TNZWy+ilgorp3N4AMJ6E2w2a96XPE0Tn43xoCbYxHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCHNmbXVr4bXXWUYjXkpiZlkkCzeT07RYZXjbG9KaF34CNQGugBo5V1iPlZeZyfKE
	 /v0ThM8e6kAm0qDkpTgmzCUdPLRRGoabVlBjavpuDPvKXMsMOSc98J6KkbwYnycOQt
	 8s05oPrfUG+Wc49dsW2Kv8DvmL9cblyav1u/1dUuYCITTQ+QeLJkQQOu1sx2yO2Iib
	 emr3kADreakUx3AgDo3oPSbBT7bSMNQcGiv8pAfeGYfUz1n//c5SpN7uF4X6D0bIAv
	 sLh4kGh0YsMdgXF5p7h1c3zfTGvYaikAXalr5BSf1YULzqMqceA4QX7DwqCjmGVvtM
	 qUWqHr96dDinQ==
Message-ID: <sashiko-outbox-255507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiyue Qiu" <zhiyueqiu@microsoft.com>
Cc: =?utf-8?b?bGludXgtcmRtYUB2Z2VyLmtlcm5lbC5vcmc=?= <linux-rdma@vger.kernel.org>
In-Reply-To: <DS4PR21MB5909177EA9D30209A0043DA3BE562@DS4PR21MB5909.namprd21.prod.outlook.com>
References: <DS4PR21MB5909177EA9D30209A0043DA3BE562@DS4PR21MB5909.namprd21.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:03:25 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> Enable MANA RDMA on CDX by depending on the shared GDMA core and matching
> the CDX auxiliary devices.
>=20
> On arm64, ioremap() maps the CDX doorbell pages in BAR0 as Device-nGnRE,
> but pgprot_writecombine() maps them as Normal-NC in userspace. Using
> pgprot_device() to match the kernel mapping fixes the observed CDX
> lockup. PCI write-combining is unchanged.
>=20
> mana_ib_query_device() reads the vendor ID through to_pci_dev(), but the
> GDMA device on CDX is not a pci_dev. Both MANA transport ID tables match
> only Microsoft's vendor ID (0x1414). Report PCI_VENDOR_ID_MICROSOFT
> directly so userspace gets the same ID on either bus without a PCI cast.
>=20
> The CDX bus does not attach DMA parameters to its devices, so
> ib_register_device() warns and user memory registration falls back to
> 64 KiB DMA segments. Allocate DMA parameters when the driver binds and
> free them on unbind, and set the 32-bit DMA mask and segment limits in
> probe, before GDMA sets up interrupts or queues.
>=20
> Co-developed-by: Konstantin Taranov <kotaranov@microsoft.com>
> Signed-off-by: Konstantin Taranov <kotaranov@microsoft.com>
> Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DS4PR21MB5909177EA9=
D30209A0043DA3BE562@DS4PR21MB5909.namprd21.prod.outlook.com?part=3D1
