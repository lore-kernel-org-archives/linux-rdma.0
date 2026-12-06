Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541174;
	b=pePYJLV7M15TVpQxPkowCYWZar8D9buu+f6CXvjKDwYKX0Xn5ApJSCch/FXO1lM/OZEL
	 9t+uD6WlM+9m8wO5F0EbAwWrCOT1ee7HDcI07t4PxZEfezfLpOXfq0wrRfpXFn0y+7cL2
	 WqptmJyokwftp8hX//iApAMt7FSzY1nHxr/KI1OFfnu1Fxgog/AhhjnBfd381UP+LzD0h
	 ssl0dGhJDvZkMJQFnws+2DmT+F+XUizAen3MGM/PCZNGj4lJZFp28HBPIqwlCotJtbMOP
	 NoeQ368w4dYLWLIsNsL0/r0TY+okcq494Y9z2mzGcmWTwcazal3eexC3vqFuTk6Jy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KsvRH/2ZteNb/QUgHQRnFkommJOugI7pwScRFDXcwKM=;
	b=CdqZii/P93ImwLDtg0NFnZdUm0e25gZ/u4Cx3/CouX+uOMG8gukvZ7mu50T6+PrCLZKB
	 vFtP0M2hnZTj93mD7E5d69cFsXkOn6P9qIwf5EDvWlwkob7JpirFexyKSobPf4HfIH0gO
	 ATG5XrHvUaCQ7++B2mblVoJaScHFaAtoTebzlX1XeHKoZ1V6zhu2A8Z4JWqMI8yT2fwGr
	 CrWzojBlmeZ+KJHzyA56078TCbcVsl6uxcS+bwozy3mkKXv2/yR3+KNiXH9MspmhZ9RbB
	 0t1lbeNTiczFZONCYPmV54hcChfJMsymTToaSs2Iyu0GIJ1Hu4slkM0zBwywg7HJLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYlQ8Oxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2578606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 07:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYlQ8Oxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314B71F0092B;
	Sun,  6 Dec 2026 07:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541174;
	bh=KsvRH/2ZteNb/QUgHQRnFkommJOugI7pwScRFDXcwKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SYlQ8OxdseDOeZk1TGqbnk5ZJQ5qyUD7edZd0PNfEbQ0hkV7Twx5jiJyCEUzl8HdY
	 GUx/Em5pxk8qgAMv6DcD+HqhoL50gOaBkzkVNz+PHWP3fVUd5DY3XO4bevpYBQRw10
	 WK539VFZrJAkIBCTXOX6L5YG7MInNNf7h7yduHJHAbNGlTY5QdOyMgQvI9XlF4Nq6t
	 PvV/GQomVqtlGiHoqIFZcanTA+4k/pFHONVH+zB2f2N+YNErp6rRzBHhGUlXFOL+qA
	 FT3XtVTLHzApPyyEEH/eXq5R9nrYSQJjp8In3ONd3+naBE25ti13m076EOxrsQ7ddx
	 6Jatzbb1d5bxQ==
Message-ID: <sashiko-outbox-252237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] RDMA/iwpm: fix the port-mapper request lifetime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Wade" <danjwade95@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261206065723.147-1-danjwade95@gmail.com>
References: <20261206065723.147-1-danjwade95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 07:12:53 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("RDMA/iwpm: keep the port-mapper request data inside..."): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206065723.147-=
1-danjwade95@gmail.com
