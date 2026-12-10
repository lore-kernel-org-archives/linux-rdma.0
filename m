Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942913;
	b=jg6l5iUSop2m2pke89MMDRYSP+mEBgKiSzV3v63L/QzgyvatruTsdI693Y+mucSwSSd+
	 /PPMHBxBhHmtjOwCdwiUw79r6KyQqC0UzADb2ut7eU5Eb0AQYZCwfAZQqUqf8w29XXdJ1
	 9jNShtNkv39CnL7BJ/zvLEY4W+1eCuYyHkqSTPZfbaW9EP5latKnGyk9jb9PrYIxp4Azg
	 UF7ManGIiH6JI/Jbs59JZq5W3DdewzBDEZqKIvuTS4E706CuBxSdnkbSJkzDN3RBgWMbw
	 irr+SrKuFWEBlvi7K0NdHJLEqUMqjzeorQRzhnFUGRlT6l3YwZtkOAQwReipM0RwIeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r5WqdHeoIphR7IlDNhcAoxwCHxPBOnknLZOk5x2KyR4=;
	b=WnEIt3COqK683F49e778ueSxq+H47dNDLjO3nv4iSWFyYSaVd6vTzRWagnlu+9MScY86
	 P0PjzeK011dRz97zp/gu33Zs4ScYhsm2gycCmO4Iabh7tdEiXG/G3JbtC+SPhY+zmcjLV
	 Lfcw0DqjhGN//tlIkk3H7M9/vVj5DbzFopIWFDf1aMXfu+uuLVOwQGQv9ZlD0EP1bTZGZ
	 32tCNKfWPGFXgRALJxHCyegu8nfmSS8jsTuVyc63RVHC8hVYdZsTkI6vNBwLvP/JoO3ij
	 vbNe3xhCAnBTXMEaJKLCtQlGVTiCMDpQS1GCi3t2WPzCjjLnEGia1uRDQIU2wuT1fBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKFrLx0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67F2606A327;
	Thu, 10 Dec 2026 22:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKFrLx0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658E71F0092B;
	Thu, 10 Dec 2026 22:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942912;
	bh=r5WqdHeoIphR7IlDNhcAoxwCHxPBOnknLZOk5x2KyR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GKFrLx0QyaT6xYsX81oy8H77CmTnF1Dfqv00jcCdC2r+4ohvdFtgHcnfxf2iYfFDk
	 LN9hgu1RCjIk83MUMA8CpND0y68oRo3R4Vnysa/XER0dRsCfsLiM3kspnmLIhTaUVW
	 cGOWJtqEu8qga+xtAs+F6VPwnmkJWJfc8fV5U9e6s8ypMttgzjGTQv4tLGSSlF4+R/
	 F1k08i1Id4cQ+EEG0kzCPZ20XeHwzTVwQbU8fy8waxfMo/hsr9laXXFiw5maeFiR3D
	 TtWOaz1UJ0tP0ui3U/OozNinkRAok+XU+ZXDTWK1z81qU91AwmeLfMGVhWFPwoKOCc
	 PABnW9C0PpeTw==
Message-ID: <sashiko-outbox-262166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] net: don't linger when no task waits for the close
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, virtualization@lists.linux.dev, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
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
Date: Thu, 10 Dec 2026 22:48:32 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("net/iucv: don't linger when no task waits for the close"): 1
  potential issue (1 High)
- Patch 6 ("selftests: net: test who waits for a close with SO_L..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 5 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-net-l=
inger-v1-0-d45eef1440b2@kernel.org
