Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158011;
	b=vMj9HecCxh1SdHn7Jqs0gxrLfULtld9mdZcmmot9ev1gvcDphiLqRsIUBtNPru+MBzOn
	 86FF4j30awfAUm4vmoi2eebpUOal1ce784a77hMDJPx9Rh7Sz7u0Mi8yjU3qknnmMvKu3
	 5Ko3KJgD/DpMj7R/ISmxS2xcCbSMlNjl2w35+9RxL2vDHMyxrPGk927N99cjNSYG6ScKb
	 cNYWMW27rkMDt2vDTocg8zVpQCOMLxMA09gvlXpFrRuk/dnEsdFg4IDHHVYBytHKOH3VW
	 bwgA91ZRWguWY4nq/3kDNSZ/2vg3MpTXvrPYaDrxt8KNOWjWY0wMmojvkwNtUYgiIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fLA50COVteT+OA/EXWtZF0+UWzl9PvaXqE+baSwKfu4=;
	b=m5oF28S1DIBIWdJP3z4z/9LNFHKE5oBDCjHxTb1gDgXIycJi5L/ciedJHq22NfvBSUr3
	 SEK1Pw+ssXELWqBkDkhy7agejrNMpNaSyBj+2xTSaYjra0NybjX2yY41o3DOr01MQNrMq
	 4F0SGpyCNErGKDTYU+Gu3pCbG+mfU9CEQY6P8hpfNLrVZhfKh/Tb2q98+SL1ZeoNi6CaQ
	 H5UpAbEJpuUVxQwpVGcPlWPftjjK0NW8F+3ce3GKifxNrHxadKz4wG7sVoFn6IEsaIKTG
	 wWR0wF1fwvOdlx0ZiKHA+BSDugMy5IYoyhlH0bGxMcDmbNuvaVWLrxaklRKUBIo+Ajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nehbmFeD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8579606A327
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 20:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nehbmFeD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042651F00893;
	Tue,  1 Dec 2026 20:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158011;
	bh=fLA50COVteT+OA/EXWtZF0+UWzl9PvaXqE+baSwKfu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nehbmFeDXPJuksYUV1+2+H/dgIA6J9wNqdYVug1/ey4783RXOjunh425Ve3A7Ix9m
	 7sSVXaqXR8WyO8nY+HAsfHns2AjSz1yJRRGLJuMqJ1wVnSsv02Cn56sjxnINRr+n2e
	 uWCjH73+Mx4Tw9fl79Ypu9mSc6PjYKYF30sqKRZBQ7kwQSgjv1vD0Ar53hwDGayokJ
	 ZpH7dodE737CVJnHyZslDzQwZl9L+/fXnQOrF3iwEvM41jq1NH4dQ0A9xilLbdot0H
	 w2/t7vLwuwnpnn2FHRM8Ravw4ee4KpNJkMIyQZA8mFoE/2NzFNEqFDfasxBHFMvhs/
	 kmB+Fz2OFViuQ==
Message-ID: <sashiko-outbox-244243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/mana_ib: support enhanced connection
 establishment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Snehal Sanghvi" <snsanghvi@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261201203432.136760-1-snsanghvi@linux.microsoft.com>
References: <20261201203432.136760-1-snsanghvi@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:46:50 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Snehal Sanghvi <snsanghvi@microsoft.com>
>=20
> Expose ECE when the firmware supports it. Return the firmware ECE offer
> for RC and UC QPs, and use the RNIC set-state V4 layout for every modify
> so that user ECE options reach the firmware and its current options are
> returned; 0 means no update, and option bits are interpreted by the
> firmware. Without firmware support, requests keep their legacy layout.
>=20
> Preserve legacy validation and output clearing for inputs shorter than
> the original ECE request, including short zero-filled provider buffers.
>=20
> Reviewed-by: Konstantin Taranov <kotaranov@microsoft.com>
> Signed-off-by: Snehal Sanghvi <snsanghvi@microsoft.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201203432.1367=
60-1-snsanghvi@linux.microsoft.com?part=3D1
