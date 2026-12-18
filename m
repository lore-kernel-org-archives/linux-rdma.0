Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576834;
	b=V5Zb0EmwFqL82rUtTdZmmdZjMc1XCV+S5vPe2YHyeupePUbBrRS0WX/WHswQIMpqt7Nw
	 cPuGWPO1Dfq/4F0MUY+yH+KxcesUiSIjuqzmERh1jUTlOXEYMc6EjMTv4m+XAF+A1l+iM
	 uej+nwc47w8Ww4DRW1/RJ19f4nltDWMi4V4QeMloCxBEX25OQQygk0RRrTSy6QHHVRggz
	 Y3uFv80s0AUkyX+oKyXCUMGciy+6u5wllpWaF+zyqKTetbfpyapDDewjTjAJzdNFnb1Pe
	 H2I0pFzDd5NqDy7UfgLCVwABPWgml5lV/TU+s/dE70/Y0npSX0QqmOUUTx+Pu8DaOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yqydL0iQIbVmh4SilmRXP38bbkNvPkmuEiu2v6gjNl4=;
	b=n9OMFJJxVJQ+zVj9x2nTSgB6ugPjWjiw9ujZ+xUic2a8pN3rpEX80/KlGyQbez9NQNet
	 fPA4mXu9/qzqn5K5V6QK5XzOkPcU7LEYhYdamHPNkd+A/9Meye6MwLih/3wIpY5RLHjXT
	 +vg7eGzwV9yCJ67A0Z9bSivATUiRXSZ7iee+YSx3uWs7KxwjB3AdOqNiZoOO6LHxQwhoH
	 nvjRAJZRYiwUoS0Dy1QGirxO2ueWeyHjPc79ThHAI8dObdM52PNgwt4lFlrAI4uM1MyrO
	 339CdFouiA8oNi8TLdwMIFbHXKxAg9USOIwyQESDzWqIIXTwto0PzCxgLoWA+O0yOng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kttjVlml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1F0606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 06:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kttjVlml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61391F000D9;
	Fri, 18 Dec 2026 06:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576833;
	bh=yqydL0iQIbVmh4SilmRXP38bbkNvPkmuEiu2v6gjNl4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kttjVlmlqcIRta9ue/vI3V+J4XkgKVCLohmDbtudFXQfd+tNA/CMa4rTLQ5fCQ4oA
	 mNIoq7LKTvKCMA9xJjgTV+6kDw0zJ8uSQ6wwdsFibY0Xg3RkI18pXUngSsBf7NoXxX
	 TRTUlaK0Yx+0PSTTQesMIfq5c2cxPanfxHNOQn1mAtqXjYP/lBAczlaOlQg5gVMR/f
	 w7kUb4OEuVVm10zBFZdrVkLERugg0zA/ygoYrgLG6g6nFpSY3rsRAnmYLp/XEsP2vj
	 ED6bz2OcU6A29G5xi46f5NoIBbK+4yW0DDuh9up+upqI3fBwGHgbGTfVm8+Ns2lwjd
	 4oi57NqKNXTBQ==
Message-ID: <sashiko-outbox-276856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/hfi1: Guard SDMA sequence trace events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Torra Sowmya" <sowmyatorra@gmail.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261218064908.5448-1-sowmyatorra@gmail.com>
References: <20261218064908.5448-1-sowmyatorra@gmail.com>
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
Date: Fri, 18 Dec 2026 06:53:53 +0000

> Commit 7724105686e7 ("IB/hfi1: add driver files") added the SDMA
> sequence trace events without the CONFIG_HFI1_DEBUG_SDMA_ORDER guard
> used by their callers. This leaves the events defined when the option
> is disabled.
>=20
> Guard the event class and its two instances with the same option.
>=20
> With the tested x86-64 configuration and
> CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
> 2425 bytes in trace.o: 1449 bytes in text and 976 bytes in data.
>=20
> Fixes: 7724105686e7 ("IB/hfi1: add driver files")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218064908.5448=
-1-sowmyatorra@gmail.com?part=3D1
