Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428143;
	b=O9pqJO4omokruCy9tlNzzluyt+tsUbsvCIrgguDPRSA20v58GGhxm9268Li2xSDXKKRM
	 9NiRXfzvESbD04go4Yk8dmSofx4Ytertazut6G8WosF7mpJ8fphOUQ7S370xZErDH+/bx
	 6aq7Qa5sFuoy73GZzGAAuIayQ3w+e8uAsjRlZegS5Y5lKPVeA+pbLRvnviUmeEJy9BAWl
	 eW5Uy0BUQJp09k/3TXPmk+3iUKL4qJtYlRtoWyms2GkTHIQpFDXYfIurZXMt5FNAtf8H7
	 okL3nM31CNbKj1eEkcwXuoSbaCczn7MbOuS6bZme+e4HjD8l0Np5PLEFjp46VOMWe0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=b+iis9LqcACN7u+3Cj6HGSMmgOxQaNxxyG/2PA34ovM=;
	b=T4NBck/e6/dBpYJJb5bHJbRjKOKgoKUIXeybgnscosK0naIIWT8LIIgoP4+JC/b8CuiP
	 M45H90ReUNIzQxdBqSgXdJDZw2/AB/RF1q4l/PorSa1l+UJ19fZfi34vTtYV4xUalMke0
	 SApxt9ZnIvpySTBkgkbWPVLorIhk/ox2F7inp/AuJKLDDUyy9NLto1PeBPTdvpoNHRbIg
	 BqkvDn87OZvWWF7egoSZW01WunR/hoNBzAtWsg2UBdL8y0I5CiK3/Jflp54GtDPEHfIOG
	 INUcSDu7bu3Lg0pVmo+fJFKqeJYFVDgFQO8tXRDOaNfptht1DSK68xxsaX2/o1OlmUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EANiJaK2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BACF606A336
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 23:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EANiJaK2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3760B1F0093B;
	Fri,  4 Dec 2026 23:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428143;
	bh=b+iis9LqcACN7u+3Cj6HGSMmgOxQaNxxyG/2PA34ovM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EANiJaK2Wysprb7vq1quE26E7UkvruIUAduVgmmBdAkhw9jTE6nSOV0mGogQ6DqJD
	 Hwod4/i2hdb/H74ah6yYfChoQxokgBnXi+11fPVVpPtmx9DVnRb/NbUx+pZcLPE5wz
	 Gw4WGM4chR0C+wOVXbnp4dCh6uwDJRtYw3X7Bd9GdGpv6if88cCkjm/GhKV7c5nFU7
	 TOSlKGOSTOBXRDaxsKQPb5aDGIZEseZbU50R+yBETjP0T0dhtQk4w31cDefMMbl4hW
	 oA+iH7eBMuBeTox22MFi9VyFeF4dvCnaGJbitHJhkBGLI237HgXWmHaw/WChYk+/+g
	 QGQ7hIuOTF4bw==
Message-ID: <sashiko-outbox-250818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] Spread rdma_cm connections across ECMP paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tim Menninger" <tmenninger@everpuredata.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261203234720.2428689-1-tmenninger@everpuredata.com>
References: <20261203234720.2428689-1-tmenninger@everpuredata.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 23:49:02 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("ipv6: Use the selected nexthop for source address se..."): 1
  potential issue (1 Medium)
- Patch 2 ("selftests: fib_nexthops: Check the IPv6 multipath so..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203234720.2428=
689-1-tmenninger@everpuredata.com
