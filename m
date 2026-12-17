Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513455;
	b=caaH3CG1as7793I4v6Kq8tVTsHIdYnJNDGO6Wt61aI1jdmwTn2cL9c8ZPEsg0RGGG1g9
	 R3fJ7fMWFZ+XJ0m3gEHpPl2a8I8HcFyLSH1DGLXfNgeTlmNWsJFPKdTNteONX8bu33Nb3
	 Ti0xOqegzpUV/kkl4iH011tMkJCwW/EFz6qnZu6kTIWsIjFFnSkklg5EKJIVpoptM1RZu
	 UVE1ZS/S0YKYqICBWrRI0fXt17oYBQ3dW9lDDFrNmLH+K7OnrEjDbbSQmZrWB9DafJ4MJ
	 0g1+G8uW0sxaj5Rl9r6X2VJqCxdbhI2J6yVgQXwpEROi9AnsEHW1b0VblA2WACyQcpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zQVvSvaVhzmfnQY3BodN+PZHvB5j6ZxhB6GulbZIMDM=;
	b=GsgF12nrN5anR2SLPAgXn0si29ptC/xMCqEXmAPr48ugUWFfA88pZgHDT0mByThoTmja
	 /DVxPI3aFft/VQzFcjMdAcw/eZoTrpbF+l7r8yVj7YCBXko55NYAvvpnzGJJNr4HmXCPK
	 OcFTapfOGNNY1jy0vu0Xke5fYji8mMLZD7IrWu9LEmFgLaCnlwYUVUQD5m17j0k5VHoQF
	 hY+09Lj7R1vWMizChDcdGoGtL/STqbz55c+MrcC63tMkVkSyGvAyvCHHmDeAV82lbE77Z
	 Z4bXbtuCEU/r/fpVZXlsmkmgK/Gv2n+/zUSXSjWwNwXptwRibBiNoyk2MhuicdSINjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+bVCReP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA943606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 13:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+bVCReP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850CC1F00936;
	Thu, 17 Dec 2026 13:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513455;
	bh=zQVvSvaVhzmfnQY3BodN+PZHvB5j6ZxhB6GulbZIMDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q+bVCRePGJoGr2TPS02sROys0g3tIA7QRKPdXFypw1HblgOzmsuGFEDFCzQ86VTzi
	 0ILTsRRZELNSMzMz6Po3MAK4xN8Q+wd8EZHfdO6LLvrBX8OPrxF5I3kVCFmBmI6k62
	 YefVdEHYAbMrvuGkPBSocNsXG/FUb1CgrB1Mli0XtPLvvFN5Dz42Yds1NM48F9u07o
	 zyVnLOWEdIhqhaR31+qKQz5fxEjb12yGrH6qq5JcB11rwlO51qRLXAWxfgeZfDWF0C
	 4VT1d5NqgU7VrNv0J5JCGecIxrST4ZVfb+RFu3aamS8twVVzBlCht2Oa/aJXU9Eo2n
	 3mPH0wyuzgkqg==
Message-ID: <sashiko-outbox-275319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/irdma: Fix ABBA deadlock between qos_mutex and
 ws_mutex on TC change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217130429.2741904-1-sashal@kernel.org>
References: <20261217130429.2741904-1-sashal@kernel.org>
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
Date: Thu, 17 Dec 2026 13:17:35 +0000

> On E810 (GEN_2), a DCB traffic class change can deadlock against a QP
> being destroyed, or against a RoCE QP whose address vector is being
> set, when both involve the same user priority.
>=20
> After the TC change, irdma_sc_suspend_resume_qps() walks the QP list of
> each user priority with that priority's qos_mutex held and calls
> irdma_ws_add() for every QP, which takes dev->ws_mutex.
> irdma_ws_remove(), called from irdma_free_qp_rsrc() and from
> irdma_modify_qp_roce(), takes ws_mutex and then the same qos_mutex in
> irdma_tc_in_use(). A destroy that takes ws_mutex while the resume walk
> holds qos_mutex blocks on qos_mutex, and the walk's next irdma_ws_add()
> blocks on ws_mutex. The QP destroy hangs, and so does the TC change
> event, which ice delivers with RTNL held, plus its tc_mutex when the
> change comes through dcbnl, so network configuration on the host stops
> as well.
> [ ... ]
>=20
> Found with slockdep.
>=20
> Fixes: 3ae331c75128 ("RDMA/irdma: Add QoS definitions")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130429.2741=
904-1-sashal@kernel.org?part=3D1
