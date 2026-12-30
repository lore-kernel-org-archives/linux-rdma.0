Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663333;
	b=QRf49b+fY+hGXMBVH3qhPOSxnR4XJtWNxi1NMTf6cqDYOOyLTcFxWq6WEBcV1b5HOpVU
	 KUFaWM9pbFCRDjxw7eFnMZofu+McfaSXJwL8ERy11RXwtglJSfkjiO4K8LU0pXVw+0nrZ
	 G42+Kx3PCmnZX1k8KSA8p84Q0JDImgiDKnUys1r6dZJ+70pUazPQX6WW2WNiY1IevgRhn
	 02RhH1/yasLKBrWXAPZ78iMsd4V9SA442PAIPnNFtbSFFsTyRDpj99ilwfJOJGwR4pw3a
	 zprPqkcva3Gd0RxKccX2T8vdIVip5bdI7sj1Tanszz9IkXoIt0cR806jtikbfpNG61g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5LRpCff2x5awfG4y0TgHLnECVmf83XH6b9odlh3VV0s=;
	b=VbjQxmi68s6amaP8/6OBSBjZHFjZKyQWmaMt7WF0NH6FlgHmRMyrNI/tIL0s4b/ZJizY
	 dVHKQJNzj7SjV7Z3Ycdj9jqtmOOwf8iThwFyPwW0s4Dq/w6JgFejbA4diOdvF85rjvo9K
	 4DVxXZHhjnb9YI9dGok6hTD7rIEnS+kcTJBWiNm1eIaPF2VKLI1u1l/2csx9rRWhUoF/0
	 iTfdf1LjUtSS+EelYtfes7wwnj+7J8dpzOPYhwy+58iOC3d1UGWUSdpzX8Zo5I5CHxMsu
	 rpf+iFfnzLus+P3YFW8vy0o9QuOK6lhHyyi/hU6rYeI1Ga4fEJZGF9QwU8oo7OItX4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+CCVTSZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FCB606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 20:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+CCVTSZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF601F000DA;
	Wed, 30 Dec 2026 20:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663333;
	bh=5LRpCff2x5awfG4y0TgHLnECVmf83XH6b9odlh3VV0s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h+CCVTSZUIcXvXG9fRveHwGUkk9xe19Aqg5QP1PXQhTLRtRFDHYgNKIws8sFykxik
	 xZdQ5uIAUdLesSyRxNTvQURPqkICdH/tYw5nFrbgW/qrvvQYsfwPWLoOriyeL2XOOM
	 taK2TfkXDn1M7dkSUN5fGwpZ6BnqjZ33biq38jpid+IprvgGqJ4T91a8bkboeu1qCu
	 RKOqcw/kzezyqBLWJN6ZPWleybzEp/5NpidbhfobdZp5y0kKKFXZTjhKoFgeJuZMLz
	 s8chGo5Bj7YhsrD0FOTqKe+z0XxQXP8P6W12O2Z9ukyelPzaRhb4CLyhQMM8NlxWEG
	 Y2UjksynBWx1w==
Message-ID: <sashiko-outbox-293302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v5] RDMA/rxe: fix stack out-of-bounds read in
 rxe_mcast_add/del
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Lin" <1328216639@qq.com>, linux-rdma@vger.kernel.org
In-Reply-To: <tencent_96471A26CC5FBA6D4169633C4BB2C9629406@qq.com>
References: <tencent_96471A26CC5FBA6D4169633C4BB2C9629406@qq.com>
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
Date: Wed, 30 Dec 2026 20:42:12 +0000

> rxe_mcast_add() and rxe_mcast_del() build a multicast address in a
> 6-byte stack buffer, ll_addr[ETH_ALEN], and pass it to dev_mc_add() or
> dev_mc_del().
>=20
> Those functions read ndev->addr_len bytes from the supplied buffer. When
> an rxe device is bound to a net_device whose hardware address is longer
> than ETH_ALEN (for example ip6tnl0, with addr_len =3D=3D 16), they read p=
ast
> the end of ll_addr. dev_mc_add() also copies the extra stack bytes into
> the device's multicast list, which is visible in /proc/net/dev_mcast.
>=20
> Size ll_addr to MAX_ADDR_LEN, the upper bound for addr_len, and
> zero-initialize it. This keeps the read within initialized memory without
> restricting which net_devices can be used with rxe.
>=20
> Note that this patch only addresses the runtime stack out-of-bounds
> read; it does not provide full RXE support for ip6tnl0 or other
> non-Ethernet devices.
>=20
> This issue was found via manual code inspection assisted by AI/LLM
> analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
> attaching a multicast group on an rxe device bound to ip6tnl0 and
> observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.
>=20
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Cc: stable@vger.kernel.org
> Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Haoxiang Lin <1328216639@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_96471A26CC5=
FBA6D4169633C4BB2C9629406@qq.com?part=3D1
