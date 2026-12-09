Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831920;
	b=B/W0V8gV3VUHToMpWjk7c7x4vAxI1fyXRpcoXbvIjpSKrguZY/+hs4+v8S1wGbuGtFfJ
	 5HHhWVrhUsshBRFpkqwgTVByGqT8Y0e9coNOZiY1K7l0msd0wAOdX1sORfPQBhRoJLkR3
	 R3BwEhv4Nedn2tNqEVz8UDXLC9KJmM4OIkYSUa1SxauMRQ2Pkh3vQg2LsnqBFrp5fSKSq
	 7wFvzYG7VZK2XtGlWZXQWQ8hXZvAEXGLWyxbD4zMfOYD3vXAoY4ZCxTP6JEKd4SY7op2F
	 oFfOpuCqNJyUxZHi8JKu1ij1/YeJDYSlHVprGLfuCvdlIV40V/t/65uUh1i9l+i+18w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+ArxJa1PYHa0G7iWXScMkEA/59UJvQHxUB+IAiyI/pc=;
	b=DfcT3gWI5xW7ao7Z33qBALbLdzQXFsENWhsePCcorCe5LYfVTNS7ZPw+vNWBuYlUfY8Y
	 tGf6xmFvKSz8vj1+TuDLOxLGuCVSTHXAx6H9tyQxraLfBMM7KXvKglGwUCM6mZLnpX2Qj
	 jERrYbMCbipxgpIF+d2e5fo+OV25/SFr6ojKAIvtDS3PnhC1IxQYiBUZzkJS7qWq7b12w
	 /bu20DAnXDuLb0Xt/od0jEu9dwadcbAbDvy1FFA+ZqDV5t8KSqQ0DqvoCLuoh/s1Hap9r
	 Q3ndIU/+DouJ0yVmgmE/VlGlaFQ3A8twGrH1TgDySBgqbQzmKjR/0JVQwvFIfsGgj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AF+RIryT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258C5606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 15:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AF+RIryT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA6C1F0092B;
	Wed,  9 Dec 2026 15:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831919;
	bh=+ArxJa1PYHa0G7iWXScMkEA/59UJvQHxUB+IAiyI/pc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AF+RIryTbyY5fJizx+9/bn5FBrIXDaB5MDTZKGNppTmmyGqFtyMfTUnBRPX7uBKom
	 L/mWu5DGjGrFNfqJXObrA40l94wIKtsdpb3GmJ7OPatxWgVq0ExwSQK09YR3V9U1XE
	 lICeLG/Mjek/juKbtq7Q7wsti87GG9z8KK89qc32i75q442vnI+64qi2CJd7306tO2
	 nipnEh0TGho9JDimbP3+G2hG1Hy9yvZYGl46mjzr67iwEOagUWHRk2x3PSFrrkgdd5
	 mn/HLMLs55Ii5EgkJst+Pz9Isqz7sYBOdDJ/bc+Fv+Kd9fDBjybHJlfVAK9fGfNxps
	 pH82mngbP0/Fw==
Message-ID: <sashiko-outbox-259114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 0/3] flower offload: refuse a tunnel key wider
 than the VNI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209154644.254476-1-acassen@corp.free.fr>
References: <20261209154644.254476-1-acassen@corp.free.fr>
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
Date: Wed, 09 Dec 2026 15:58:36 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154644.2544=
76-1-acassen@corp.free.fr
