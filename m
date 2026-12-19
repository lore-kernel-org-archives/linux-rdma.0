Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707399;
	b=EzK+5ygbY2rigyTIGqzmW/zK+iRKcwf3G6fGMvPmg0+Y4debiUJLXW1p8d92bDdz4l7c
	 p/KbaBQ+du+4+a7bg7XLaVUzdnymk95/ynnK4BOJbu6Ux4Sv0/tM9VK9J9oa0w8+pcRhn
	 Afx4e/6Ly2778IIE/e+rocVDbe/92sWOgG3ZnmLEGfWNHeu4y1BMUpqaCfKEKhUMLU4uj
	 Nh1vBhbkJjICN6UWNeK0qhXFrPvADejW+I4Z6Io9gKpLYwfLhfuDDw1ZC+T4fwFUCDiGt
	 VhrRKH80CNndgPUAD8u1G3sRJpq/v2QUQ1XZLry+fdqU+sBqIkK9lDRARRQUfevppIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HcXJk5w0IM2Wx/TyEt56Zy8+Zn2gk9vvEkiGD4jbdEw=;
	b=lR1nMa7v4uzh+085+Se33HxaA+ZPi/5FBxCcVAu6bb6TIvxe27kflpCqSfXbnpA/ctYN
	 SQvFoFeJcxOTlv5TAPC06lv9HUruRLXcU5QVXZBkIM3zdOFnw4U3UNBCbX7JPv8i1LiZa
	 PYJfwmQckQWAzJcbvFnH2j4WWJM/E7FFSN0h8aZKlvpO37fiUdpvxNhalzadqaELbwIKQ
	 WbUSIvzp1WnbNZBBjBP8PB1FoyAzfSo/zidvHi39+YyJ90B6MlEgC99V6rGJ/Zt73ZzHL
	 x/DEZOjiSQTFuZSt69sTn4LmrLmqWS4i0RkuzAR4SlRfrlAEPvQrzR4FoJi0rznV99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMMGzv87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D4F606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 19:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMMGzv87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D1F1F000D9;
	Sat, 19 Dec 2026 19:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707399;
	bh=HcXJk5w0IM2Wx/TyEt56Zy8+Zn2gk9vvEkiGD4jbdEw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IMMGzv87V3ttIGGgH3latOdUSH7VW3TF4c/NPojplGqercNQgQ8VNwQcTjgR9LAFP
	 HxOoRYhvbIfNHETzTMQI9IPZw5y//DYyTs6Kp1vDny9otCYKwMBk4TKNTt2Wt26dxl
	 QMtVKG1bLieWbl7ktXSL3MqwHp2ZjgY3jgv9I8mw/UkP1znQbx6g3mMCAoBdGuoqFQ
	 YlClai3TmYO1Bn7wo0UnVc3CNSQDfidxxRxsotUfjNF25F2b7SaHR4Yz8vh+DI6Hgj
	 emNkjk1xgv/9Qn75wizWXzcZLimxYNcQkgbAp1I4/ne0PeCAVYHK5Pldvsegr3JZcM
	 RAIDOYnYe5mYg==
Message-ID: <sashiko-outbox-279778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] RDMA/rxe: Return -EFAULT for an invalid MR lookup
 in copy_data()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>, linux-rdma@vger.kernel.org
In-Reply-To: <20261219190033.1659786-3-vangelis@tasoulas.net>
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-3-vangelis@tasoulas.net>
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
Date: Sat, 19 Dec 2026 19:09:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/rxe: missing Fixes trailer for commit c1a411268a4b
--

commit 4f784d88b787a2594a974f67d7dcb09ae617e2ce
Author: Vangelis Tasoulas <vangelis@tasoulas.net>

> RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
>
> An lkey that does not reference a memory region valid for the
> operation is a Local Protection Error (IBTA spec 11.6.2), and
> must be completed with IB_WC_LOC_PROT_ERR. rxe_requester()
> already handles this by expecting finish_packet() to return
> -EFAULT, but copy_data() returns -EINVAL for an invalid MR
> lookup. This sets the WQE error status to IB_WC_LOC_QP_OP_ERR
> instead of the expected IB_WC_LOC_PROT_ERR.
>
> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

[Severity: Low]
This fixes a regression introduced when rxe_requester() started mapping
only -EFAULT from finish_packet() to IB_WC_LOC_PROT_ERR without updating
copy_data().  Should this include:

  Fixes: c1a411268a4b ("RDMA/rxe: Move local ops to subroutine")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219190033.1659=
786-1-vangelis@tasoulas.net?part=3D2
