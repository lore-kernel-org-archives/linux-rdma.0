Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974426;
	b=Yyr8th9rjjhX+XHppXetlJRkfK3+BLnAOGmRBh0FAVlP4wa/swddFj8Ik37YLasYEMmb
	 JXR7YHoXxpRPd2RZe4fnEjvVHv6zCXiO22FUFGAofW/0UOFncToydWOEUYwjSPeRiNEpN
	 PiDb3fRpWuohnlQdYVtF9rOuANvhmntvWnFhOQjyqzf6c+kQMIEbVstYxpd7rzIMsA/uh
	 hhnH+sGkK/gOU7qT60Mrywg/8CRAmhALBG1cw37L2uOtIXltK1ApFpLmMmtAaMHr4lGsz
	 uacYNBrsWZMcPlYrMWAmKoPDAa6MQT1bea+VDwUFjBTuqAbbduFM/i9edJeNT/u/bfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7ra37PWboDNjpwPJZp91Nf1D2nwbUmOxPTKhuF59m8E=;
	b=1q7pX5F6n4P1ZqySDkMEfjYukzFsBBAZROpr2HCuW4CcUP1S9xIaqcGG93PYvqFjhKhc
	 BlHpYoRx1vwwiiskBMr62YMMTLvfsdB/cEGz/Nxl6EPMT0y3fzcSW8a2Q2JjPt6OCjBlh
	 TaNkr6gOswZgZwJDVfFjnZogzpZWMuoGvUuEpN8zBPNzMPAqcpHP4f6xmIUUNJKQpvaWT
	 Rr7vOH2xdY1KoeGBInc3E3FAAo5y5xEOJFZHSRiED+23Wuxv5Pq5OPmCwOe/93aqx8ILB
	 YWqVZbQqaRcpPQHOqPU5waxnQjuHmcXdQTY9R1sSKs+GQg7zS22sNcZHWgJpSEiCWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXerQSdp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBBC606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 07:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXerQSdp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013621F00A07;
	Fri, 11 Dec 2026 07:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974426;
	bh=7ra37PWboDNjpwPJZp91Nf1D2nwbUmOxPTKhuF59m8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RXerQSdpd5n40mTqPuwXtFoUBH/+Tce3S+zSaa/sjXC1FBxrjIl8dcdYl/kCjyoIk
	 INbnDKN6CPdSO0JAxFEngfJHFfCC9hrXHvm2G+W8V/3uqbri5SVTq4T8gVceI73J1Y
	 Un8rdw7G39YGfEgp42ju2QMsARws0DmviFGHRvvrCt92DHQ/u+rWd9eW5RDmx0ayoF
	 6MZR+8AXNkKmFEg3X6Ih13euKlGlOmWbF9Ct7+HwPfy0kGpT41Ey8t6xjpWPcoNElM
	 n3oVRm3XmdaavONzy5lhUV1X5AR8TF7UVsacPrWczVSAEybzUN3nya5CaeL42Dqk2p
	 3LCNTi7rJJ/CA==
Message-ID: <sashiko-outbox-262796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 0/3] flower offload: refuse a tunnel key
 wider than the VNI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211072315.1733689-1-acassen@corp.free.fr>
References: <20261211072315.1733689-1-acassen@corp.free.fr>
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
Date: Fri, 11 Dec 2026 07:33:44 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072315.1733=
689-1-acassen@corp.free.fr
