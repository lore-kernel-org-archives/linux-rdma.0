Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681808;
	b=kqt2JhNJ4SalhZIwHuv3oh1MvLHuUAWVaOxkCb66oRqwXTo0D86BvVOuG2ro0l6CVzlo
	 RD4wi+tNVJraN5roofbL6iWfEoPt9humSxtuCgunuKUPefEtqO0CJpjJOVz1OQSRwboTv
	 ztrcxKNb3Dap/rBjAgDnpVvbzlj7Sg9G8t/6BLvCumtJZRddaihVaYBoQMy6Yju6b7qiq
	 AUtnl5m687iVwqBbByQp26Rxw/vxuTpfuNP+ntngxT140NIpeCKgbcn2lhfzkV3Umjwzs
	 8Y5v3jVjF0p2FGChr/7vb0+NR31B7PPYSYjbDO8RDn1OoFAtl4xOKszVxL3SxaA21QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=II13uCzPrLilICC6J4f+P0Wcpv1+2n91jklKhusCUQo=;
	b=CmA/rTH5t04jQerPTuV1V8GJyPZgKhJ+ePgZK5v7Fv6skXJ8KNL3da/FRg7cAnbM4VF7
	 sP77PsmmNUohGLgS4MoNrDjp4BL3SxWjxHXybEw0Y0ZqaxwY/Ys6tEnvOlGb5PPIn4Hbs
	 chOd2nUv5EytQnnQ0nCh3SWLt1LR4fGr3I+FLjwNBzKW8npMO9DEMbv2i+2hiqf9ziQ2e
	 go0J+o9STNk4HQpVRDb5SM4NRqz+T6X2iR3ENyPJdwLFusgcH3FKW3LlLvL9Ce0PyHXdT
	 T2QPquPmtsr1vW+bwOj+G4HxD6u3I6fNrsqYAo7F74p8bV7ZvNGu71KL1yLcHXUlNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cG2ZacFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84427606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 01:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cG2ZacFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083E31F000DA;
	Thu, 31 Dec 2026 01:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798681808;
	bh=II13uCzPrLilICC6J4f+P0Wcpv1+2n91jklKhusCUQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cG2ZacFbBHuRj1DWk11QS8iDFt0g+9bR3DWbA8Qjb1+tmduIm65nyzwa3M9uXeW9D
	 n/Hxl6yBczjHm8yzOEZzfJf+5+gkV2Kfp+ni8kuRhp8pPZuI6q/EEmAkOoDD4cO/4s
	 lcZ7a+K5s7vWuuLTeHTS+SGbVkEZzYkFaQntj0n3T8NXPqNCnhYLNGqJiq5/QIb/MG
	 aH6BlEADWxgdkG1KHkK+MJEG1R/7Lvi/dd3E/qxtwtKnOVRw2zCSqVc9sHt24Ctrx7
	 GoI7GGSFt2fUoj1qS7Uao+5UF1skyGdiCe73NFcgTg9QVaHIawgTT3fJSSw3kNnJjS
	 JUNfKv0W59X+g==
Message-ID: <sashiko-outbox-293476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/cma: Filter CM devices by network
 namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261231014012.37086-1-evanfengff@gmail.com>
References: <20261231014012.37086-1-evanfengff@gmail.com>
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
Date: Thu, 31 Dec 2026 01:50:07 +0000

> From: Yifan Feng <yifan.feng@bytedance.com>
>=20
> In exclusive RDMA netns mode, loopback and native IB address
> resolution can attach a CM ID to a device in another namespace.
> A wildcard listener can also create child IDs on inaccessible
> devices. This can make loopback address resolution fail in userspace even
> when a device exists in the caller's namespace.
>=20
> Skip inaccessible devices in all three paths.
>=20
> Fixes: 41c6140189af ("RDMA: Check net namespace access for uverbs, umad, =
cma and nldev")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231014012.3708=
6-1-evanfengff@gmail.com?part=3D1
