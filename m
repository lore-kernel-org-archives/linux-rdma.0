Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576547;
	b=ljJi8raua4ZQgiiIoNQfinRM3B0leqOOTbp8Nuvnml33Ua0ZHL0BxhksOX4RzOZDP0me
	 AfXZ3zXb0EuWONrXZW7B3SpFz/ULlVzpFWcPNVRZh2+imoyLJeR8segK5KHpM8Cqh14ds
	 uj8jmW4XULXdqkKmO+k8g+DXJS53cWW1ts33M3ye6466gLQKYfAq5Nm9ACDp0YV99EijS
	 PshjKHY7wfgsCi6Lm1qQVk+M2ML2qv2MCEvjIWOn3NklK5nwHzFgP8Bn8kyLqbxetev7H
	 Q5YkbOtFAdLGIiZwuXBGEta7SMFHijzOAZ9Oh1KL0Do0C9LBmlhFkpMCzAAKtDolY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DjFaX4kJD7jZ3brDzkTJdyWPJsjLeZEJl8YtcbVNRig=;
	b=2rZsNSE1ypl821zPYmz/E7e4XQ+y7Btloi6QOPPO3hdbqXkYrkrdffD6C7dPnjD+611p
	 Or5cqiAV46E9T2J+3W3FxpmpXKdRbapE2x4Cs6hJLoGYm87LVAcAR6ynAwex+zdC3Xzqc
	 lU8u50QNeZNFpCfk5lDzo50a1nz8IsauwSXPDw7GITArStT9fXL7IT2K65kO6Q+dN5MDj
	 um25zPVAwgVOX5c+tkmJKI95PE23lOoYUx8xxeCXOa7unrv0tmxjvV0MX86+D75ChrYpv
	 nmemJRc1tZm5JyOkZj5B4BVVTQt4Ia3/dXoXeOy/Nrt19/vV416JUEmScKUMSMpHS9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X4L7TL/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC9F606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 06:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4L7TL/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732A21F000DA;
	Fri, 18 Dec 2026 06:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576546;
	bh=DjFaX4kJD7jZ3brDzkTJdyWPJsjLeZEJl8YtcbVNRig=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X4L7TL/YZXx+2GSWGT0makxZ+HuzujY1ZLKEN2sjSVWB97++ZqCCbYTbD8ZaKoafX
	 bUgvk3HtZOg3cnWA1/2mx867kLXUCbuUxjLVpGkVhIL9sv3vGsyD3xBt4ALyN3JT3c
	 25UFZbDASdDpxSranmttKsTMs3lwcPBxtXYQWSkpqRTRGzZZZz+NRdRw3l0RIc/QFX
	 XNno0EmXZm7bJoKr2AT/te1e6kzk2+9Xv0zgBTg64VWSlW9NKcAqbmHRKZBQScRRgd
	 0q/SOLGYy3kzaH67siSIBR2MJ5TvTt9Jju0GOa4DloBZ4EC+jvUwYjE3XvGOnVMrBM
	 RbxQbAwa02aKA==
Message-ID: <sashiko-outbox-276854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/hfi1: Remove unused trace events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Torra Sowmya" <sowmyatorra@gmail.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261218063927.5062-1-sowmyatorra@gmail.com>
References: <20261218063927.5062-1-sowmyatorra@gmail.com>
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
Date: Fri, 18 Dec 2026 06:49:06 +0000

> Commit 4bd00b55c978 ("IB/hfi1: Add AIP tx traces") introduced
> hfi1_txq_xmit_stopped, which has no callers.
>=20
> Commit 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
> removed the caller of hfi1_mmu_invalidate, leaving that event unused.
>=20
> Remove both unused events.
>=20
> With the tested x86-64 configuration and
> CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
> 2522 bytes in trace.o: 1386 bytes in text and 1136 bytes in data.
>=20
> Fixes: 4bd00b55c978 ("IB/hfi1: Add AIP tx traces")
> Fixes: 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218063927.5062=
-1-sowmyatorra@gmail.com?part=3D1
