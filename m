Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654861;
	b=FYpCqPJx2ujpxigMYoWPWF1NKLi8vhx5s9bLQWnuLDlKGFaLc0IOvRpYkxovht2x6TA8
	 OcrOoNWO/OSASqp4JCyji6PC7reZKF7O3tHLdqIGk2N5QbzsyTPba4r77eIZzgG4j8g86
	 4p2BVwov8xmPodhgZs8F/1oM3rekTK0kJ9vIDgtQbwrQDavvbVe5Ze3mPkd1Cl9Em63S1
	 a6hX/3D1nmqpN3IpwnH32SqW9GasQlfTyIzfp8QRiZvoNmoo26UXLEKZCF8/Uc/T1tB/1
	 Am6/W6Zo6ueH10XGtbSM5MHOclNSsqzbRPnUffuvIoiQe3pLQD8cWUxneprz/iZkE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654861;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m1Z7FKfTUOJe3M8dK6KN8FxPE0J0/JcmtmL8kHEtrn0=;
	b=FDrtr+J0btD/ulk8GJLLkhNALB71T95wdWP5nDx5NoiC5ooCrnyfbXyrdKbKu+6DrkIn
	 5PA2oa6oCYEbl5GbHAtEz6ZFud4KzkYObOWkjR+54xImGAp3jykkRiGBSXWZll6a9A9+9
	 wP5IqdaoZmMIe+kSKdGDFnWgis+DJcqaJp1o5zBumhpLDQ3zM3TJFje/X3AT3rbaUjjwx
	 9SeMMzVlcxF6ncFAKpLPzv4f7Zco3aDkaoXe2lfub7uFzMcfRD7dZj2MIBzwtTgdIKMOg
	 WthkCRlJvPv8Fmtihhz15jHgg0+EqWATFTbYzV8vPHwfTQL8VC7ujl7IWys+Yp6TGow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtLtdtVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B03606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 18:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtLtdtVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D2121F000C2;
	Wed, 30 Dec 2026 18:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654861;
	bh=m1Z7FKfTUOJe3M8dK6KN8FxPE0J0/JcmtmL8kHEtrn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TtLtdtVwqKn2ClA86jD7+bANexOSxDwQs7RG0PSEayUU6Q8E80T4oJt8Qbk8ivXLI
	 azSvLqos8wA5rXAkdVKV4wpIIYZW0qr9nosf1+eDMGNRYObCRXGCcjiQlSL5l5yqfQ
	 UU0lY4X4LpKHOCIjOwSJLxkg70oqT0G7+mlpof1JROhgOsh0WmcD/8h4bz3nCW8bKF
	 SvCVN1xNAoo8ZaIr+2kyBe+aN4Xj1WSz6MOgUuyi8fd0ws2GzDIrhSXsEVJ9SHLg5k
	 xwYWP1jlAekmk38zyMGLoHCh3Nq0ceQimJ+3stEhuL5dn0G/p230lB8PcyzIIdYMHA
	 5l9Ue0WR3OBkQ==
Message-ID: <sashiko-outbox-293183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 0/3] ice/i40e/idpf: Set DMA max segment size and
 segment boundary
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230180619.3046891-1-jmoroni@google.com>
References: <20261230180619.3046891-1-jmoroni@google.com>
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
Date: Wed, 30 Dec 2026 18:21:00 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230180619.3046=
891-1-jmoroni@google.com
