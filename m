Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116645;
	b=5plUgR/iiM+E3pmMteqTG9S4bHLk1pE7IGI63FPOSfy1LPY63s24WamJLHTwI6RkljYe
	 jk/RBnXVmb/Aj9D6X4yjG1u+FQVU9AsMaHKc2uszIYQTxbbANX4nOlP0jfOm3G+ybgV17
	 kE8gWE15Qu1wyaPJBXYTearZ267mfmLFxgmjX/WmEArJUt/TN9/T+it6GHzKCy6n1y+gf
	 ZX1A8ppSFZHz6FGWliGxaw1RyUq1hYektOy+JNxwE+JAY5uTlFPWepY2xYvwQ/Jpj3chJ
	 fM0JQrbYr21zOq0xidCaBvp8PMwZ89QFYdpTJEvfIdLLnA8q8wSZZOwoqbiH365MDMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bWv4+xqvoGFyIi5NGsn0rcRGYhDjQBxys1JhbdUiEuo=;
	b=tD7WUDjuuMVSa4XmN4DqlaLApo1TL4E5InpJTypfWovheA79BLrBKMsIR4ezuPehM/Nz
	 ygSApJZJJ0+Gz2+bXP94uxwgiGtmqeIIuSe6MzVNRs6+oRo9LFC3+vaAeZ++Zowyolxyn
	 r6q5o/egtfSLRp1u1tTzuaMfmrHD+UN/DwKPSxwt2af38G2sia0SIsn01CnY93prHMLXY
	 t+N3baC9YNBGqolDG13jRLrFCCKNxk9YpmnBHBCuU6GGnb5g9TaIYHW0/tIevM4b7wPWe
	 QM+xQwSSLRAmaZIQCHEjjVcc17dEXXcYsOq2iagjh8JDiN1P5tDW3CuTE05Wlk0zyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7sknuxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E91606A31A;
	Sat, 12 Dec 2026 23:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7sknuxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779EE1F00936;
	Sat, 12 Dec 2026 23:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116644;
	bh=bWv4+xqvoGFyIi5NGsn0rcRGYhDjQBxys1JhbdUiEuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7sknuxBgH2agb8fGYCGHLVlXA5VsHRdyDbGMEMfyiAHe1AaMleGDqxtsJ5/I3o34
	 c0S8XmR7Pzu8vDZXw9h5hPOL9kjLiQh+IPVYmRoG5w6Uw9kAVZQIG6Nu193ReccAFq
	 f7+05dlrAw3cVPR+ALWZ2k7rOLqKWz1DGJNWSMricJY6o2l6N5ncbmabCmwTRerlgP
	 pFzBlXEU8PVM1BMRkTdBOJRcc2d8Ai/74AMzAKUsSGrtMnXeAooVbmACV7s72ON9OL
	 P2A25ccsXU2XNm9YTFvg68MVNME0MroLaDSxizOfJGgDoEEMDMpXzWRq8ausrRkxNn
	 +AEp14IX0OFoA==
Message-ID: <sashiko-outbox-266117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: bound the wire-controlled producer cursor
 to the RMB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bryam Vargas" <hexlabsecurity@proton.me>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me>
References: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me>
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
Date: Sat, 12 Dec 2026 23:04:04 +0000

> From: Bryam Vargas <hexlabsecurity@proton.me>
>=20
> smcr_cdc_msg_to_host() and smcd_cdc_msg_to_host() import the peer's
> producer cursor from the wire into conn->local_rx_ctrl.prod without
> bounding it to the RMB. smc_cdc_handle_urg_data_arrival() then uses its
> count as a raw index into the RMB, so a producer cursor past
> rmb_desc->len makes the receive tasklet read past the RMB, and
> recv(MSG_OOB) hands that byte to the application.
>=20
> Bound the producer cursor count to rmb_desc->len when it comes off the
> wire, for SMC-R and SMC-D. Leave the consumer cursor alone: it indexes
> the peer's RMB, which can be larger than ours, so clamping it to our
> RMB would under-credit peer_rmbe_space and could stall sending to that
> peer. Conforming peers are unaffected.
>=20
> Fixes: de8474eb9d50 ("net/smc: urgent data support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-disp-a5=
2c9954-v1-1-b71830deda05@proton.me?part=3D1
