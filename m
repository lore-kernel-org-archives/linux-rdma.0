Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458109;
	b=2gGS21UDkGuICArUcZeeknXzme/F2PsqHF/HKJNKRVNdvtqqNsc2Qs6tzoPW4rQbuTaN
	 0yMyqqY6Y7p3JuWZBULRx0cmCg0bqDmJQ3f55kei/LZwta6AXg0oe0vYhmnGwvJ47xRgX
	 ND1Mvpee9l1tL5RfUqQgU7RdHghgh1RfZhUW2B83Oj8R+IeZc2H6PY3Nl8c59pP6brJJa
	 EjTlAmSbqycCJOFUoGWCRiGwum3MSCjAhmwM1O9vhZ74e9EiAW0XyjG1RQPpTyzqjr+tE
	 Wz4vpDus8Xmr4fNL8uowq9GfFb6oVZRZkMpD15mJR+DiUn4cY1RZoGhGddw0eNB8gUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=etyJQkUvC/ey3sw+DTv99GfK+cWwgn+lrsH6+AWK8hc=;
	b=WNHeycyH+ukpj/4OX9Ap+n5/aCORVPiheXis3HGusFD1RQ0jUEGXm+SVOGCxQkRI7Tz1
	 DOhpy51apNTq7dR3v+32P9zuSGfk5SfNDFb8jQt+5si8z6V18hlZCMlbp6Q2baDYH5/9C
	 VNhEi+m1HS/8EyayQ2rKt73vOec9G2QSXB8XpyPAb74gp48EGfLkcumhN5rxqHttpCQ/E
	 NIZyBYUBBZM5gEWanqzDjLzssP+j2yUQHi/CNPklNrOAWO/4U8BugUfEil7ATxtWz3e1j
	 8K+jhYajAEQ61i8ItyEpc1e0ow79PefP8SJfN823Ti+cTx3OJ/XXCuy0RdAPo9oon9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ar0HmNRH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12C7606A686
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 11:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ar0HmNRH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C80E1F000D9;
	Mon, 28 Dec 2026 11:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458109;
	bh=etyJQkUvC/ey3sw+DTv99GfK+cWwgn+lrsH6+AWK8hc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ar0HmNRH7ItcN2IqXL7Eo+R9LUPs2kL5EJAINBKlbWMoO+7Yrbe9UaK3DjGoxNaDs
	 thshc3bKRHgjmufqWUxIq32VAcQ/CB0+IsR54NKUB7WVPjFyTtqRAXQS5g4JZPSCv2
	 HxpM6dhUMBoBNqQ6Bd0uUSETz7oCVjZENSnCga16qiiBfbciCmSEt6FM5ug9Fnfd6j
	 j8OfnjL8ObNCXaLLhluSi9LqTXBhvcbIri+xdch+nbQjfZ4LHCHzn2C3/yVvhrn1uU
	 JrUiz0PuHc0DX4uHgVw0Gorrc625qt+K/iI8vijzEaq1Ot1UC1m+n0NKWQHo0sdbPi
	 6I02MpBVJLVoA==
Message-ID: <sashiko-outbox-290325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] IB/mad: Stop the CQ work before destroying the MAD
 QPs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228113132.253552-1-omermetekaya0@gmail.com>
References: <20261228113132.253552-1-omermetekaya0@gmail.com>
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
Date: Mon, 28 Dec 2026 11:41:49 +0000

> The completion handlers return early once the port is off
> ib_mad_port_list, but nothing waits for a handler that has already passed
> that check. ib_mad_port_close() can then destroy the QP, and the handler
> uses it in ib_post_recv().
>=20
> This was safe while completions ran on port_priv->wq, as destroying that
> workqueue flushed them. They now run on ib_comp_unbound_wq.
>=20
> Disable the CQ work after taking the port off the list. This waits for a
> running handler and keeps new ones from starting. Do the same when opening
> the port fails.
>=20
> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
> Reported-by: syzbot+dc85416c4f95590b306a@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Ddc85416c4f95590b306a
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228113132.2535=
52-1-omermetekaya0@gmail.com?part=3D1
