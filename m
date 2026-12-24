Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137805;
	b=NafnXZ9XwguScQ+fQvigmcpYRS+6J9NMAsw4UpAOL8LNsJ5R2sy2rHjVWuSdo1+6u1DS
	 bkmJ67GGQajb0yj8HwHUlZ/O5Z5f39CkssdWRlYIM5Qz31dtg3/90hqezo09yQ+ywk2cM
	 i5WPLlfAMsIE2uN0vbwwkWCUANBrP+/wnguXi2CcC9KBoNki6up0GqWEkaS+SEJzjKWlx
	 alB+t2LRXbEygv7iKe5fL73DTuYmEnan1hxc0k8N50zLbwBXEa/2Pc/bEDVexLmB0DiZg
	 qJ41ZNrq2ynUHO3Ok/fHfIGgjGLVLvkH0JCCrWchJzvno/7SwfBw1UldNlBWzxPGigA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5mmgFr5wmTPP55o4u5W9p+A6e7cmHujLY38psJq/FFw=;
	b=zpdYxqlJg7fjt9JPGO9ct2tSH4kzI+8kh/01xLipaK+JV45+3Ob7T2JXqbUnNe0xyM9C
	 ueD3ti/7tcFAlheKIkkCKWBbzWMKVlrtDR9kZSOrH5I2XMgXfgEb/vaUemBUS0fUODdss
	 M2OCmBEjonrPXq5oLiw0EwUrZigcm4PIyJ+rzJEOIyBjU9ps09uqNPjeWXCb85W+/dOZj
	 cJFZ4cODL+DMKAqeEi9iDArZ1fZCAx2iLDHLjKDYyzme9VoaBQCUsvSw+vRyNvGwL9J1s
	 aLqywhHMxFJYHk/NpCIIzcoyRu7/3KSvWAltDWDGt4Kpv2O6DPPMSZbDc5cY+DkfNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YO3tn/1H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAF1606A684
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO3tn/1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28691F000DA;
	Thu, 24 Dec 2026 18:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798137805;
	bh=5mmgFr5wmTPP55o4u5W9p+A6e7cmHujLY38psJq/FFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YO3tn/1HVnc9w6kwsR2F3nd9GDxhu6mF7SYiSdFLhvfiGybvN4Gun7TSVPw3B+jVf
	 FUsXYKyutnDCWqx2rwv9fG0tZTjyVEXgGfXtoEAWMQ+x2B9OlWfKhwnxrTZgdgUdOg
	 ijWt1J7oK4G0acm1kXvyc7rRyP0rSasVPw/l5iNXPhOfNIRJ1QmPKD+SDy6I+KDq+1
	 8HfxgvZEMg+WyDem6DQ1Mw6AiyH+pE9X3pZw/Cezi/+ttxOfl/eiiTBefmncUbvkKu
	 S07JKhOR+ISqNpP7AXgXzS3XtUMOTesc0QX85tWdZt9LicDK7CmNTFU/HQygbSo61K
	 IWQJXJLxkcWiA==
Message-ID: <sashiko-outbox-287602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] RDMA/rxe: Fix send-queue completion error
 statuses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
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
Date: Thu, 24 Dec 2026 18:43:25 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("RDMA/rxe: Respect WC statuses when flushing SEND WQEs"): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_..."): 4
  potential issues (2 High, 1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-rxe-sen=
d-queue-errors-v2-0-1f7e227d54ba@tasoulas.net
